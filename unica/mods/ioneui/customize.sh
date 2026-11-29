# Native port: iOneUi 1.0 (io.orvex.oneui) — 100% APK-free via Settings.System
# Integration copyright (c) 2026 UN1CA contributors
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck disable=SC2034
SKIPUNZIP=1

# 1. Patch TouchWizHome_2017.apk (One UI Home launcher animations)
DECODE_APK "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" || return 1
if compgen -G "$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/smali*/io/orvex/oneui/xposed/NativeBridge.smali" > /dev/null; then
    ABORT "iOneUi is already in the decoded TouchWizHome_2017.apk. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/TouchWizHome_2017.apk/0001-Add-native-iOneUi-launcher-engine.patch" || return 1
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/TouchWizHome_2017.apk/0002-Connect-native-iOneUi-to-TouchWizHome.patch" || return 1
EVAL "cp -a \"$MODPATH/TouchWizHome_2017.apk/smali_classes6/io/orvex/oneui/settings/ModulePrefs.smali\" \"$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/smali_classes6/io/orvex/oneui/settings/ModulePrefs.smali\""
EVAL "cp -a \"$MODPATH/TouchWizHome_2017.apk/smali_classes6/io/orvex/oneui/xposed/NativeBridge.smali\" \"$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/smali_classes6/io/orvex/oneui/xposed/NativeBridge.smali\""
EVAL "cp -a \"$MODPATH/TouchWizHome_2017.apk/smali_classes6/io/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks.smali\" \"$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/smali_classes6/io/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks.smali\""

# 2. Patch SystemUI.apk (Keyguard app unlock zoom animation)
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/io/orvex/oneui/xposed/NativeBridge.smali" > /dev/null; then
    ABORT "iOneUi is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/SystemUI.apk/0001-Add-native-iOneUi-systemui-engine.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/SystemUI.apk/0002-Connect-native-iOneUi-to-SystemUI.patch" || return 1
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali/com/android/systemui/application/impl/SystemUIApplicationImpl.smali" "replace" \
    "onCreate()V" \
    "invoke-super {p0}, Landroid/app/Application;->onCreate()V" \
    "invoke-super {p0}, Landroid/app/Application;->onCreate()V\n\n    invoke-static {p0}, Lio/orvex/oneui/xposed/NativeBridge;->initSystemUi(Landroid/app/Application;)V" \
    > /dev/null
