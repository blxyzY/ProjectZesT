# Multiple mods by ZesT (ProjectZesT combined iOS & native mods)
# Includes:
#   1. iOS Emoji & Live Samsung FlipFont (SF Pro / SF Pro Rounded)
#   2. Dynamic Island iIsland 0.3 (native SystemUI & SecSettings port)
#   3. iOS Control Center (native SystemUI port with elastic side-pull & blur throttle)
#   4. iOS 27 Status Bar Icons (native SystemUI port)
#   5. iOS Volume Bar & App Volume Mixer (native SystemUI & SecSettings port)
#   6. iOneUi 1.0 Native Animations (TouchWizHome_2017 & SystemUI)
# shellcheck disable=SC2034
SKIPUNZIP=1

# ==============================================================================
# 1. ProjectZesT iOS Emoji & Live Samsung FlipFont (SF Pro & SF Pro Rounded)
# ==============================================================================
LOG "- Installing iOS Emoji and native Samsung FlipFont APKs (SF Pro / SF Pro Rounded)"
ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSColorEmoji.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSFont.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/init/init.zest.fonts.rc" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/app/SFPro/SFPro.apk" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/sysconfig/preinstalled-packages-com.monotype.android.font.sfpro.xml" 0 0 644 "u:object_r:system_file:s0"

if ! grep -q '(allow init system_file (file (mounton)))' "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
    echo '(allow init system_file (file (mounton)))' >> "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
fi

# ==============================================================================
# 2. iOS Control Center (native SystemUI port)
# ==============================================================================
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/controlcenter/NativeBridge.smali" > /dev/null; then
    ABORT "Control Center is already in the decoded target. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0001-Add-native-Control-Center-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0002-Connect-native-Control-Center-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0003-Connect-Control-Center-2.61-NotifCenter-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0004-Fix-Control-Center-master-toggle-syncSplitState.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0005-Add-Settings-button-and-fix-NotifCenter-gesture-replay.patch" || return 1
SET_PROP "system" "ro.unica.control_center" "true"

# ==============================================================================
# 3. Dynamic Island iIsland 0.3 (0.1.18-preview68 native SystemUI & SecSettings port)
# ==============================================================================
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/dynamicisland/island/NativeBridge.smali" > /dev/null; then
    ABORT "The old APK-based island is already in the decoded target. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/island/SystemUI.apk/0001-Add-native-iIsland-0.3-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/island/SystemUI.apk/0002-Connect-native-Dynamic-Island-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/island/SystemUI.apk/0003-Fix-iIsland-GlobalPrefs-context-fallback.patch" || return 1

DECODE_APK "system" "priv-app/SecSettings/SecSettings.apk" || return 1
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/island/SecSettings.apk/0001-Add-native-iIsland-0.3-settings.patch" || return 1
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/island/SecSettings.apk/0002-Remove-LSPosed-status-and-Restart-SystemUI-from-iIsland-settings.patch" || return 1
SET_PROP "system" "ro.unica.dynamic_island" "true"

# ==============================================================================
# 4. iOS 27 Status Bar Icons (native SystemUI port)
# ==============================================================================
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/pixelstatusicons/NativeIconsBridge.smali" > /dev/null; then
    ABORT "iOS 27 Status Icons is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
LOG "- Adding SFProRounded-Bold.otf asset and iOS status bar vector drawables to SystemUI.apk"
EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/pixelstatusicons\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/assets/pixelstatusicons/SFProRounded-Bold.otf\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/pixelstatusicons/SFProRounded-Bold.otf\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/res/drawable/\"*.xml \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/drawable/\""

APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0001-Add-native-iOS-27-status-icons-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0002-Connect-native-iOS-27-status-icons-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0003-Add-Kotlin-Intrinsics-and-RangesKt-helpers.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0004-Update-native-iOS-27-status-icons-overrides.patch" || return 1

# Improve status bar icons: force iOS SF Pro Rounded font, keep One UI hotspot, use iOS airplane
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes6/dev/flexy/pixelstatusicons/FontFix.smali" "replaceall" \
    'pixelstatusicons/SFProRounded-Mid.otf' \
    'pixelstatusicons/SFProRounded-Bold.otf' > /dev/null
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes6/dev/flexy/pixelstatusicons/IconRemap.smali" "replaceall" \
    '"sec_stat_sys_hotspot"' '"_skip_sec_hotspot"' > /dev/null
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes6/dev/flexy/pixelstatusicons/IconRemap.smali" "replaceall" \
    '"stat_sys_hotspot"' '"_skip_stat_hotspot"' > /dev/null
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0005-Keep-battery-cap-neutral-color.patch" || return 1

if [ -d "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes3/com/android/systemui/statusbar/policy" ]; then
    EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes7/com/android/systemui/statusbar\""
    EVAL "mv \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes3/com/android/systemui/statusbar/policy\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes7/com/android/systemui/statusbar/policy\""
fi
SET_PROP "system" "ro.unica.status_icons" "true"

# ==============================================================================
# 5. iOS Volume Bar & App Volume Mixer (native SystemUI & SecSettings port)
# ==============================================================================
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/com/s23hype/iosvolume/NativeVolumeBridge.smali" > /dev/null; then
    ABORT "iOS Volume Bar is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
LOG "- Applying native iOS Volume Bar & App Volume Mixer port to SystemUI.apk and SecSettings.apk"
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/iosvolume/SystemUI.apk/0001-Add-native-iOS-Volume-Bar-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/iosvolume/SystemUI.apk/0002-Connect-native-iOS-Volume-Bar-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/iosvolume/SystemUI.apk/0003-Fix-iOS-Volume-lag-recovery-and-appVolume-default.patch" || return 1

EVAL "mkdir -p \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/assets/licenses\""
EVAL "cp -a \"$MODPATH/SecSettings.apk/assets/licenses/\"*.txt \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/assets/licenses/\""
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/iosvolume/SecSettings.apk/0001-Add-native-iOS-Volume-Bar-settings.patch" || return 1
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/iosvolume/SecSettings.apk/0002-Enable-appVolume-by-default.patch" || return 1
SET_PROP "system" "ro.unica.ios_volume" "true"

# ==============================================================================
# 6. iOneUi 1.0 Native Animations (TouchWizHome_2017 & SystemUI)
# ==============================================================================
DECODE_APK "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" || return 1
if compgen -G "$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/smali*/io/orvex/oneui/xposed/NativeBridge.smali" > /dev/null; then
    ABORT "iOneUi is already in the decoded TouchWizHome_2017.apk. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/ioneui/TouchWizHome_2017.apk/0001-Add-native-iOneUi-launcher-engine.patch" || return 1
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/ioneui/TouchWizHome_2017.apk/0002-Connect-native-iOneUi-to-TouchWizHome.patch" || return 1
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/ioneui/TouchWizHome_2017.apk/0003-Update-iOneUi-defaults-and-hooks.patch" || return 1

if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/io/orvex/oneui/xposed/NativeBridge.smali" > /dev/null; then
    ABORT "iOneUi is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/ioneui/SystemUI.apk/0001-Add-native-iOneUi-systemui-engine.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/ioneui/SystemUI.apk/0002-Connect-native-iOneUi-to-SystemUI.patch" || return 1
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali/com/android/systemui/application/impl/SystemUIApplicationImpl.smali" "replace" \
    "onCreate()V" \
    "invoke-super {p0}, Landroid/app/Application;->onCreate()V" \
    "invoke-super {p0}, Landroid/app/Application;->onCreate()V\n\n    invoke-static {p0}, Lio/orvex/oneui/xposed/NativeBridge;->initSystemUi(Landroid/app/Application;)V" \
    > /dev/null
