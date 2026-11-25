SKIPUNZIP=1

# 2026 Audio Pack
LOG_STEP_IN "- Adding 2026 Audio Pack"

DELETE_FROM_WORK_DIR "system" \
    "system/hidden/INTERNAL_SDCARD/Music/Samsung/Over_the_Horizon.mp3"

ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/hidden/INTERNAL_SDCARD/Music/Samsung/Over_the_Horizon.m4a" \
    0 0 644 "u:object_r:system_file:s0"

DELETE_FROM_WORK_DIR "system" "system/media/audio/notifications"
DELETE_FROM_WORK_DIR "system" "system/media/audio/ringtones"

if $TARGET_AUDIO_SUPPORT_ACH_RINGTONE; then
    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/etc/ringtones_count_list.txt" \
        0 0 644 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/media/audio/notifications" \
        0 0 755 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/media/audio/ringtones" \
        0 0 755 "u:object_r:system_file:s0"

    SET_PROP "vendor" "ro.config.ringtone" "ACH_Galaxy_Bells.ogg"
    SET_PROP "vendor" "ro.config.notification_sound" "ACH_Brightline.ogg"
    SET_PROP "vendor" "ro.config.alarm_alert" "ACH_Morning_Xylophone.ogg"
    SET_PROP "vendor" "ro.config.media_sound" "Media_preview_Over_the_horizon.ogg"
    SET_PROP "vendor" "ro.config.ringtone_2" "ACH_Atomic_Bell.ogg"
    SET_PROP "vendor" "ro.config.notification_sound_2" "ACH_Three_Star.ogg"
else
    ADD_TO_WORK_DIR "a56xnaxx" "system" \
        "system/etc/ringtones_count_list.txt" \
        0 0 644 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "a56xnaxx" "system" \
        "system/media/audio/notifications" \
        0 0 755 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "a56xnaxx" "system" \
        "system/media/audio/ringtones" \
        0 0 755 "u:object_r:system_file:s0"

    SET_PROP "vendor" "ro.config.ringtone" "ACH_Galaxy_Bells.ogg"
    SET_PROP "vendor" "ro.config.notification_sound" "ACH_Spaceline.ogg"
    SET_PROP "vendor" "ro.config.alarm_alert" "ACH_Homecoming.ogg"
    SET_PROP "vendor" "ro.config.media_sound" "Media_preview_Over_the_horizon.ogg"
    SET_PROP "vendor" "ro.config.ringtone_2" "ACH_Atomic_Bell.ogg"
    SET_PROP "vendor" "ro.config.notification_sound_2" "ACH_Signal.ogg"
fi

ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/media/audio/ui/Media_preview_Over_the_horizon.ogg" \
    0 0 644 "u:object_r:system_file:s0"

APPLY_PATCH "system" \
    "system/priv-app/SecSoundPicker/SecSoundPicker.apk" \
    "$MODPATH/brandsound/SecSoundPicker.apk/0001-Enable-SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7.patch"

LOG_STEP_OUT

# Adaptive colour tone
LOG_STEP_IN "- Adding Adaptive colour tone feature"

if [ "$SOURCE_PLATFORM_SDK_VERSION" -ge "36" ]; then
    LOG "- Keeping native Android 16 adaptive display implementation"
else
    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/etc/permissions/privapp-permissions-com.samsung.android.sead.xml" \
        0 0 644 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/priv-app/EnvironmentAdaptiveDisplay/EnvironmentAdaptiveDisplay.apk" \
        0 0 644 "u:object_r:system_file:s0"

    APPLY_PATCH "system" \
        "system/priv-app/EnvironmentAdaptiveDisplay/EnvironmentAdaptiveDisplay.apk" \
        "$MODPATH/ead_app/EnvironmentAdaptiveDisplay.apk/0001-Fix-resource-IDs-mismatch.patch"

    if $TARGET_LCD_SUPPORT_MDNIE_HW; then
        APPLY_PATCH "system" \
            "system/framework/services.jar" \
            "$MODPATH/ead/services.jar/0001-Add-Adaptive-color-tone-feature.patch"
    else
        APPLY_PATCH "system" \
            "system/framework/services.jar" \
            "$MODPATH/ead_mdnie/services.jar/0001-Add-Adaptive-color-tone-feature.patch"
    fi

    if $TARGET_COMMON_SUPPORT_DYN_RESOLUTION_CONTROL; then
        if [ "$TARGET_PLATFORM_SDK_VERSION" -ge "36" ]; then
            APPLY_PATCH "system" \
                "system/priv-app/SecSettings/SecSettings.apk" \
                "$MODPATH/ead_resolution/SecSettings.apk/0001-Add-Adaptive-color-tone-feature.patch"
        else
            APPLY_PATCH "system" \
                "system/priv-app/SecSettings/SecSettings.apk" \
                "$MODPATH/ead_resolution_legacy/SecSettings.apk/0001-Add-Adaptive-color-tone-feature.patch"
        fi
    else
        APPLY_PATCH "system" \
            "system/priv-app/SecSettings/SecSettings.apk" \
            "$MODPATH/ead/SecSettings.apk/0001-Add-Adaptive-color-tone-feature.patch"
    fi

    APPLY_PATCH "system" \
        "system/priv-app/SettingsProvider/SettingsProvider.apk" \
        "$MODPATH/ead/SettingsProvider.apk/0001-Add-Adaptive-color-tone-feature.patch"

    APPLY_PATCH "system_ext" \
        "priv-app/SystemUI/SystemUI.apk" \
        "$MODPATH/ead/SystemUI.apk/0001-Add-Adaptive-color-tone-toggle.patch"
fi

LOG_STEP_OUT

# Game Booster
LOG "- Downloading latest Game Booster app"
GAME_TOOLS_APK="$WORK_DIR/system/system/priv-app/GameTools_Dream/GameTools_Dream.apk"
GAME_TOOLS_URL="$(GET_GALAXY_STORE_DOWNLOAD_URL "com.samsung.android.game.gametools")" || true
if [ "$GAME_TOOLS_URL" ]; then
    DOWNLOAD_FILE "$GAME_TOOLS_URL" "$GAME_TOOLS_APK"
elif [ -f "$GAME_TOOLS_APK" ]; then
    LOG "- Galaxy Store download is unavailable; keeping Game Booster from the source firmware"
else
    LOGE "Game Booster is unavailable from both Galaxy Store and source firmware"
    return 1
fi
unset GAME_TOOLS_APK GAME_TOOLS_URL
