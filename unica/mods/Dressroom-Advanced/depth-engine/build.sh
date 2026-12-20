#!/usr/bin/env bash
# Copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Build the Dressroom-Advanced depth engine (Depth Anything V2 Small on SM8550 HTP V73).
#   build.sh rom  NEW_STAGING_DIR   -> NEW_STAGING_DIR/system/app/DressroomDepth/{apk,lib/arm64}
#                                      NEW_STAGING_DIR/system/etc/dressroom-depth/<model>.dlc
#   build.sh test NEW_APK           -> standalone APK with libs inside (model pushed separately)
# Exit 3 when the local, non-redistributable inputs (QAIRT runtime, DLC) are missing.
set -euo pipefail
: "${SRC_DIR:?Source buildenv.sh a23 before building}"
MODE=${1:?Usage: build.sh rom|test OUTPUT}
OUTPUT=${2:?Usage: build.sh rom|test OUTPUT}
[[ "$MODE" == rom || "$MODE" == test ]] || { echo "Mode must be rom or test" >&2; exit 2; }
[[ ! -e "$OUTPUT" ]] || { echo "Output exists; choose a new path" >&2; exit 2; }
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SDK=${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}}
if [[ -d "$SDK/build-tools/37.0.0" ]]; then
    TOOLS="$SDK/build-tools/37.0.0"
else
    TOOLS=$(ls -1d "$SDK"/build-tools/* 2>/dev/null | sort -V | tail -n 1 || true)
fi
if [[ -f "$SDK/platforms/android-37.0/android.jar" ]]; then
    PLATFORM="$SDK/platforms/android-37.0/android.jar"
else
    PLATFORM=$(ls -1 "$SDK"/platforms/android-*/android.jar 2>/dev/null | sort -V | tail -n 1 || true)
fi
if [[ -n "${ANDROID_NDK:-}" && -d "$ANDROID_NDK" ]]; then
    NDK="$ANDROID_NDK"
elif [[ -n "${ANDROID_NDK_LATEST_HOME:-}" && -d "$ANDROID_NDK_LATEST_HOME" ]]; then
    NDK="$ANDROID_NDK_LATEST_HOME"
elif [[ -n "${ANDROID_NDK_HOME:-}" && -d "$ANDROID_NDK_HOME" ]]; then
    NDK="$ANDROID_NDK_HOME"
elif [[ -d "$SDK/ndk/28.2.13676358" ]]; then
    NDK="$SDK/ndk/28.2.13676358"
else
    NDK=$(ls -1d "$SDK"/ndk/* 2>/dev/null | sort -V | tail -n 1 || true)
fi
CLANG=$(ls -1 "$NDK"/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android35-clang 2>/dev/null | head -n 1 || true)
if [[ -z "$CLANG" ]]; then
    CLANG=$(ls -1 "$NDK"/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android*-clang 2>/dev/null | sort -V | tail -n 1 || true)
fi

QAIRT=${QAIRT_SDK_ROOT:-$HOME/.local/share/Qualcomm/AIStack/qairt/2.52.0.261104}
DLC=${DRESSROOM_DEPTH_DLC:-$SRC_DIR/prebuilts/samsung/m3qxxx/system/etc/da2s_518_a16w8_sm8550.dlc}

find_snpe_lib() {
    local primary="$1"
    local name="$2"
    if [[ -f "$primary" ]]; then
        printf '%s\n' "$primary"
        return 0
    fi
    local fw_root="${FW_DIR:-$SRC_DIR/out/fw}"
    local found=""
    if [[ -d "$fw_root" ]]; then
        found=$(find "$fw_root" -maxdepth 6 -type f -name "$name" 2>/dev/null | head -n 1 || true)
    fi
    if [[ -n "$found" ]]; then
        printf '%s\n' "$found"
        return 0
    fi
    printf '%s\n' "$primary"
    return 0
}

LIB_SNPE=$(find_snpe_lib "$QAIRT/lib/aarch64-android/libSNPE.so" "libSNPE.so")
LIB_STUB=$(find_snpe_lib "$QAIRT/lib/aarch64-android/libSnpeHtpV73Stub.so" "libSnpeHtpV73Stub.so")
LIB_SKEL=$(find_snpe_lib "$QAIRT/lib/hexagon-v73/unsigned/libSnpeHtpV73Skel.so" "libSnpeHtpV73Skel.so")
LIB_STUB75=$(find_snpe_lib "$QAIRT/lib/aarch64-android/libSnpeHtpV75Stub.so" "libSnpeHtpV75Stub.so")
LIB_SKEL75=$(find_snpe_lib "$QAIRT/lib/hexagon-v75/unsigned/libSnpeHtpV75Skel.so" "libSnpeHtpV75Skel.so")
LIB_CPU=$(find_snpe_lib "$QAIRT/lib/aarch64-android/libSnpeCpu.so" "libSnpeCpu.so")
LIB_GPU=$(find_snpe_lib "$QAIRT/lib/aarch64-android/libSnpeGpu.so" "libSnpeGpu.so")

# Require the DLC model and libSNPE.so (always available from QAIRT SDK or firmware $FW_DIR).
# HTP V73/V75 stubs/skels and CPU/GPU split libs are included whenever present (CPU fallback works on all SoCs).
for f in "$DLC" "$LIB_SNPE"; do
    [[ -n "$f" && -f "$f" ]] || { echo "Depth engine input missing: ${f:-<empty>}" >&2; exit 3; }
done

RUNTIME=("$LIB_SNPE")
for opt in "$LIB_STUB" "$LIB_SKEL" "$LIB_STUB75" "$LIB_SKEL75" "$LIB_CPU" "$LIB_GPU"; do
    [[ -n "$opt" && -f "$opt" ]] && RUNTIME+=("$opt")
done

PREBUILT_APK="$ROOT/prebuilt/DressroomDepth.apk"
PREBUILT_JNI="$ROOT/prebuilt/libdressroomdepth_jni.so"
HAVE_TOOLCHAIN=1
for f in "$CLANG" "$PLATFORM" "$TOOLS/d8" "$TOOLS/aapt2"; do
    [[ -n "$f" && -f "$f" ]] || HAVE_TOOLCHAIN=0
done

# On CI runners (e.g. GitHub Actions where /usr/local/lib/android is purged for disk space),
# fall back to the tiny prebuilt open-source APK + JNI wrapper and pair them with firmware SNPE + DLC.
if [[ "$MODE" == rom && "$HAVE_TOOLCHAIN" == 0 && -f "$PREBUILT_APK" && -f "$PREBUILT_JNI" ]]; then
    APP="$OUTPUT/system/app/DressroomDepth"
    mkdir -p "$APP/lib/arm64" "$OUTPUT/system/etc/dressroom-depth"
    cp "$PREBUILT_APK" "$APP/DressroomDepth.apk"
    cp "$PREBUILT_JNI" "$APP/lib/arm64/libdressroomdepth_jni.so"
    cp "${RUNTIME[@]}" "$APP/lib/arm64/"
    cp "$DLC" "$OUTPUT/system/etc/dressroom-depth/da2s_518_a16w8_sm8550.dlc"
    echo "Depth engine (rom, prebuilt APK/JNI + firmware SNPE) -> $OUTPUT"
    exit 0
fi

for f in "$CLANG" "$PLATFORM" "$TOOLS/d8" "$TOOLS/aapt2"; do
    [[ -n "$f" && -f "$f" ]] || { echo "Depth engine input missing: ${f:-<empty>}" >&2; exit 3; }
done

WORK=$(mktemp -d /tmp/dressroom-depth-build.XXXXXX)
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/classes" "$WORK/dex" "$WORK/lib"
"$CLANG" -O2 -Wall -Werror -fPIC -shared \
    -Wl,-z,max-page-size=16384 -o "$WORK/lib/libdressroomdepth_jni.so" "$ROOT/jni/depth_engine_jni.c" -ldl -llog
cp "${RUNTIME[@]}" "$WORK/lib/"
javac --release 17 -encoding UTF-8 -Xlint:-options -classpath "$PLATFORM" -d "$WORK/classes" \
    "$ROOT"/src/io/mesalabs/dressroom/depth/*.java
jar cf "$WORK/classes.jar" -C "$WORK/classes" .
"$TOOLS/d8" --min-api 34 --lib "$PLATFORM" --output "$WORK/dex" "$WORK/classes.jar"
"$TOOLS/aapt2" compile --dir "$ROOT/res" -o "$WORK/res.zip"
DEBUG_FLAG=(); [[ "$MODE" == test ]] && DEBUG_FLAG=(--debug-mode)
"$TOOLS/aapt2" link --auto-add-overlay "${DEBUG_FLAG[@]}" --manifest "$ROOT/AndroidManifest.xml" -I "$PLATFORM" -R "$WORK/res.zip" -o "$WORK/base.apk"
python3 - "$WORK" "$MODE" <<'PY'
import sys, zipfile
from pathlib import Path
work, mode = Path(sys.argv[1]), sys.argv[2]
with zipfile.ZipFile(work/'base.apk', 'a') as z:
    z.write(work/'dex/classes.dex', 'classes.dex', zipfile.ZIP_DEFLATED)
    if mode == 'test':  # system builds pre-extract libs beside the APK instead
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
    cp "$DLC" "$OUTPUT/system/etc/dressroom-depth/da2s_518_a16w8_sm8550.dlc"
fi
echo "Depth engine ($MODE) -> $OUTPUT"
