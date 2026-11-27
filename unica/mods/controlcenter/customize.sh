# Native port: ControlCenter 2.24 (dev.flexy.controlcenter)
# Integration copyright (c) 2026 UN1CA contributors
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck disable=SC2034
SKIPUNZIP=1
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/controlcenter/NativeBridge.smali" > /dev/null; then
    ABORT "Control Center is already in the decoded target. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/0001-Add-native-Control-Center-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/0002-Connect-native-Control-Center-to-SystemUI.patch" || return 1
EVAL "cp -a \"$MODPATH/SystemUI.apk/smali_classes6/dev/flexy/controlcenter/\"*.smali \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes6/dev/flexy/controlcenter/\""
SET_PROP "system" "ro.unica.control_center" "true"
