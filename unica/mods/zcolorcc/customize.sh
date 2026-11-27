# Native port: ColorCC (dev.colorcc)
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck disable=SC2034
SKIPUNZIP=1

DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1

if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/colorcc/NativeBridge.smali" > /dev/null; then
    ABORT "ColorCC is already in the decoded target. Rebuild from a clean target."
    return 1
fi

LOG "- Installing native ColorCC smali classes to SystemUI.apk"
EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes8/dev/colorcc\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/smali_classes8/dev/colorcc/\"*.smali \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes8/dev/colorcc/\""

LOG "- Connecting native ColorCC hooks to SystemUI.apk"
EVAL "python3 \"$MODPATH/patch_systemui.py\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk\""

SET_PROP "system" "ro.unica.colorcc" "true"
