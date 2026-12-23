#!/usr/bin/env bash
# Native port of BlueOutside / Dressroom-Advanced.
# Integration copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later

DRESSROOM_ADVANCED_APPLY_STAGE()
{
    local STAGE="${1:-}"
    local PORT_DIR="$SRC_DIR/unica/mods/Dressroom-Advanced"
    local PARTITION="system" APK_FILE DECODED PREPARED PATCH_FILE
    [[ ! -f "$PORT_DIR/disable" ]] || return 0
    [[ "$TARGET_CODENAME" == "a23" || "$TARGET_CODENAME" == "a23xq" ]] || return 0
    case "$STAGE" in
        dressroom) APK_FILE="system/priv-app/DressRoom/DressRoom.apk" ;;
        aod) APK_FILE="system/priv-app/AODService_v80/AODService_v80.apk" ;;
        systemui) PARTITION="system_ext"; APK_FILE="priv-app/SystemUI/SystemUI.apk" ;;
        wallpaper) APK_FILE="system/priv-app/SpriteWallpaper/SpriteWallpaper.apk" ;;
        *) ABORT "Unknown Dressroom-Advanced stage: $STAGE"; return 1 ;;
    esac
    DECODE_APK "$PARTITION" "$APK_FILE" || return 1
    DECODED="$APKTOOL_DIR/$PARTITION/${APK_FILE//system\//}"
    PREPARED=$(mktemp -d /tmp/dressroom-native-full.XXXXXX) || return 1
    REGISTER_TMP_CLEANUP "$PREPARED"
    LOG "- Dressroom-Advanced by @BlueOutside: full native $STAGE integration"
    python3 "$PORT_DIR/fullport/prepare.py" "$STAGE" "$DECODED" "$PREPARED/patches" --implementation || return 1
    for PATCH_FILE in "$PREPARED/patches/"*.patch; do
        APPLY_PATCH "$PARTITION" "$APK_FILE" "$PATCH_FILE" || return 1
    done
    [[ "$STAGE" != "dressroom" ]] || DRESSROOM_ADVANCED_ADD_DEPTH_ENGINE || return 1
}

# Live effect depth engine: on-device Depth Anything V2 Small INT8 (Apache-2.0) via ONNX Runtime.
DRESSROOM_ADVANCED_ADD_DEPTH_ENGINE()
{
    local PREBUILT="$SRC_DIR/unica/mods/Dressroom-Advanced/depth-prebuilt"
    local APP="system/app/DressroomDepth"
    local ALLOWLIST="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
    local FILE

    if [[ ! -f "$PREBUILT/system/$APP/DressroomDepth.apk" ]]; then
        LOGW "Prebuilt DressroomDepth missing at $PREBUILT; Live effect/Depth will be unavailable"
        return 0
    fi
    LOG "- Dressroom-Advanced: adding prebuilt Live effect & Depth engine (SNPE DLC)"
    ADD_TO_WORK_DIR "$PREBUILT" "system" "$APP/DressroomDepth.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    for FILE in "$PREBUILT/system/$APP/lib/arm64/"*.so; do
        [[ -f "$FILE" ]] || continue
        ADD_TO_WORK_DIR "$PREBUILT" "system" "$APP/lib/arm64/$(basename "$FILE")" 0 0 644 "u:object_r:system_file:s0" || return 1
    done
    if [[ -f "$PREBUILT/system/system/etc/dressroom-depth/da2s_518_a16w8_sm8550.dlc" ]] ||        [[ -f "$PREBUILT/system/system/etc/dressroom-depth/da2s_518_a16w8_sm8550.dlc.00" ]]; then
        ADD_TO_WORK_DIR "$PREBUILT" "system" "system/etc/dressroom-depth/da2s_518_a16w8_sm8550.dlc" 0 0 644 "u:object_r:system_file:s0" || return 1
    fi
    for FILE in "$APP" "$APP/lib" "$APP/lib/arm64" "system/etc/dressroom-depth"; do
        SET_METADATA "system" "$FILE" 0 0 755 "u:object_r:system_file:s0"
    done
    if [[ -f "$ALLOWLIST" ]] && ! grep -q -F 'package="io.mesalabs.dressroom.depth"' "$ALLOWLIST"; then
        EVAL "sed -i 's#^</config>#    <allowed-system-preload package=\"io.mesalabs.dressroom.depth\"/>\n</config>#' \"$ALLOWLIST\"" \
            || { LOGE "Failed to allow the Dressroom depth engine preload"; return 1; }
    fi
}

DRESSROOM_ADVANCED_APPLY_STAGE "${1:-}" || return 1
