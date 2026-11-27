# Native port: flexy iOS 27 Status Icons (dev.flexy.pixelstatusicons)
# Integration copyright (c) 2026 UN1CA contributors
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck disable=SC2034
SKIPUNZIP=1

DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/pixelstatusicons/NativeIconsBridge.smali" > /dev/null; then
    ABORT "iOS 27 Status Icons is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi

LOG "- Adding SFProRounded-Bold.otf asset and iOS status bar vector drawables to SystemUI.apk"
EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/pixelstatusicons\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/assets/pixelstatusicons/SFProRounded-Bold.otf\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/pixelstatusicons/SFProRounded-Bold.otf\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/res/drawable/\"*.xml \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/drawable/\""

APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/0001-Add-native-iOS-27-status-icons-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/0002-Connect-native-iOS-27-status-icons-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/0003-Add-Kotlin-Intrinsics-and-RangesKt-helpers.patch" || return 1
EVAL "cp -a \"$MODPATH/SystemUI.apk/smali_classes6/dev/flexy/pixelstatusicons/\"*.smali \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes6/dev/flexy/pixelstatusicons/\""
# Rebalance smali_classes3 -> smali_classes7 to avoid 65535 DEX ref overflow after SystemUI hooks
if [ -d "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes3/com/android/systemui/statusbar/policy" ]; then
    EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes7/com/android/systemui/statusbar\""
    EVAL "mv \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes3/com/android/systemui/statusbar/policy\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes7/com/android/systemui/statusbar/policy\""
fi
SET_PROP "system" "ro.unica.status_icons" "true"
