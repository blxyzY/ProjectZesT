#!/usr/bin/env bash
# Copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Build the Dressroom-Advanced depth engine (Depth Anything V2 Small INT8 via ONNX Runtime).
#   build.sh rom  NEW_STAGING_DIR   -> NEW_STAGING_DIR/system/app/DressroomDepth/{apk,lib/arm64}
#                                      NEW_STAGING_DIR/system/etc/dressroom-depth/da2s_518_int8.onnx
#   build.sh test NEW_APK           -> standalone APK with libs inside (model pushed separately)
set -euo pipefail
: "${SRC_DIR:?Source buildenv.sh a23 before building}"
MODE=${1:?Usage: build.sh rom|test OUTPUT}
OUTPUT=${2:?Usage: build.sh rom|test OUTPUT}
[[ "$MODE" == rom || "$MODE" == test ]] || { echo "Mode must be rom or test" >&2; exit 2; }
[[ ! -e "$OUTPUT" ]] || { echo "Output exists; choose a new path" >&2; exit 2; }
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SDK=${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/android-sdk}}
[[ -d "$SDK" ]] || SDK="$HOME/Android/Sdk"

TOOLS=$(ls -1d "$SDK"/build-tools/* 2>/dev/null | sort -V | tail -n 1 || true)
PLATFORM=$(ls -1 "$SDK"/platforms/android-*/android.jar 2>/dev/null | sort -V | tail -n 1 || true)

MODEL=${DRESSROOM_DEPTH_MODEL:-$SRC_DIR/prebuilts/samsung/m3qxxx/system/etc/da2s_518_q4f16.onnx}
PREBUILT_APK="$ROOT/prebuilt/DressroomDepth.apk"
PREBUILT_ORT_JAR="$ROOT/prebuilt/onnxruntime-classes.jar"
LIB_ORT="$ROOT/prebuilt/libonnxruntime.so"
LIB_ORT_JNI="$ROOT/prebuilt/libonnxruntime4j_jni.so"

for f in "$MODEL" "$LIB_ORT" "$LIB_ORT_JNI"; do
    [[ -n "$f" && -f "$f" ]] || { echo "Depth engine input missing: ${f:-<empty>}" >&2; exit 3; }
done

HAVE_TOOLCHAIN=1
for f in "$PLATFORM" "$TOOLS/d8" "$TOOLS/aapt2" "$PREBUILT_ORT_JAR"; do
    [[ -n "$f" && -f "$f" ]] || HAVE_TOOLCHAIN=0
done

# On CI runners without Android SDK, install the prebuilt signed APK + ONNX Runtime libs + model.
if [[ "$MODE" == rom && "$HAVE_TOOLCHAIN" == 0 && -f "$PREBUILT_APK" ]]; then
    APP="$OUTPUT/system/app/DressroomDepth"
    mkdir -p "$APP/lib/arm64" "$OUTPUT/system/etc/dressroom-depth"
    cp "$PREBUILT_APK" "$APP/DressroomDepth.apk"
    cp "$LIB_ORT" "$LIB_ORT_JNI" "$APP/lib/arm64/"
    cp "$MODEL" "$OUTPUT/system/etc/dressroom-depth/da2s_518_q4f16.onnx"
    echo "Depth engine (rom, prebuilt APK + ONNX Runtime) -> $OUTPUT"
    exit 0
fi

for f in "$PLATFORM" "$TOOLS/d8" "$TOOLS/aapt2" "$PREBUILT_ORT_JAR"; do
    [[ -n "$f" && -f "$f" ]] || { echo "Depth engine toolchain missing: ${f:-<empty>}" >&2; exit 3; }
done

WORK=$(mktemp -d /tmp/dressroom-depth-build.XXXXXX)
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/classes" "$WORK/dex" "$WORK/lib"
cp "$LIB_ORT" "$LIB_ORT_JNI" "$WORK/lib/"

javac --release 17 -encoding UTF-8 -Xlint:-options \
    -classpath "$PLATFORM:$PREBUILT_ORT_JAR" -d "$WORK/classes" \
    "$ROOT"/src/io/mesalabs/dressroom/depth/*.java
jar cf "$WORK/classes.jar" -C "$WORK/classes" .
"$TOOLS/d8" --min-api 34 --lib "$PLATFORM" --output "$WORK/dex" "$WORK/classes.jar" "$PREBUILT_ORT_JAR"
"$TOOLS/aapt2" compile --dir "$ROOT/res" -o "$WORK/res.zip"
DEBUG_FLAG=(); [[ "$MODE" == test ]] && DEBUG_FLAG=(--debug-mode)
"$TOOLS/aapt2" link --auto-add-overlay "${DEBUG_FLAG[@]}" --manifest "$ROOT/AndroidManifest.xml" \
    -I "$PLATFORM" -R "$WORK/res.zip" -o "$WORK/base.apk"
python3 - "$WORK" "$MODE" <<'PY'
import sys, zipfile
from pathlib import Path
work, mode = Path(sys.argv[1]), sys.argv[2]
with zipfile.ZipFile(work/'base.apk', 'a') as z:
    for dex in sorted((work/'dex').glob('classes*.dex')):
        z.write(dex, dex.name, zipfile.ZIP_DEFLATED)
    if mode == 'test':
        for p in sorted((work/'lib').glob('*.so')):
            z.write(p, 'lib/arm64-v8a/' + p.name, zipfile.ZIP_DEFLATED)
PY
"$TOOLS/zipalign" -P 16 -f 4 "$WORK/base.apk" "$WORK/aligned.apk"
"$TOOLS/apksigner" sign --key "$SRC_DIR/security/aosp_testkey.pk8" \
    --cert "$SRC_DIR/security/aosp_testkey.x509.pem" --out "$WORK/signed.apk" "$WORK/aligned.apk"
"$TOOLS/apksigner" verify "$WORK/signed.apk"
if [[ "$MODE" == test ]]; then
    mkdir -p "$(dirname -- "$OUTPUT")"
    cp "$WORK/signed.apk" "$OUTPUT"
else
    APP="$OUTPUT/system/app/DressroomDepth"
    mkdir -p "$APP/lib/arm64" "$OUTPUT/system/etc/dressroom-depth"
    cp "$WORK/signed.apk" "$APP/DressroomDepth.apk"
    cp "$WORK/lib/"*.so "$APP/lib/arm64/"
    cp "$MODEL" "$OUTPUT/system/etc/dressroom-depth/da2s_518_q4f16.onnx"
fi
echo "Depth engine ($MODE, ONNX Runtime) -> $OUTPUT"
