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

# Set AI Version to 20263
SET_FLOATING_FEATURE_CONFIG \
    "SEC_FLOATING_FEATURE_COMMON_CONFIG_AI_VERSION" \
    "20263"

ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/app/SketchBook/SketchBook.apk" \
    0 0 644 "u:object_r:system_file:s0"
    
    
# Media Context Analyzer
LOG_STEP_IN "- Adding Media Context Analyzer feature"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/Detection.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/human-pet-det_SR-V131.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/human-pet-pose_SR-V200.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/Keyword.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/keyword-classification_SR-V031.tflite" 0 0 644 "u:object_r:system_file:s0"
EVAL "ln -s \"human-pet-pose_SR-V200.tflite\" \"$WORK_DIR/system/system/etc/mediacontextanalyzer/Pose.tflite\""
SET_METADATA "system" "system/etc/mediacontextanalyzer/Pose.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/lib64/libcontextanalyzer_jni.media.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/lib64/libmediacontextanalyzer.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/lib64/libvideo-highlight-arm64-v8a.so" 0 0 644 "u:object_r:system_lib_file:s0"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_CONFIG_MEDIA_CONTEXT_ANALYZER_CORE" "GPU"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_MEDIA_CONTEXT_ANALYZER" "TRUE"
LOG_STEP_OUT

# Audio eraser
# Requires SEC_PRODUCT_FEATURE_MMFW_SUPPORT_MEDIA_CONTEXT_ANALYZER
LOG_STEP_IN "- Adding Audio eraser feature"

ADD_TO_WORK_DIR "m3qxxx" "system" "system/etc/audio_ae_intervals.conf" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/etc/fastScanner.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/etc/mss_v0.23.0_VMWO_2_fp32.sorione" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/etc/public.libraries-audio.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libmediasndk.mediacore.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libmediasndk.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libmultisourceseparator.audio.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libmultisourceseparator.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libsbs.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libtensorflowlite_gpu_delegate.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/libveframework.videoeditor.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"

SET_FLOATING_FEATURE_CONFIG \
    "SEC_FLOATING_FEATURE_AUDIO_CONFIG_MULTISOURCE_SEPARATOR" \
    "{FastScanning_6, SourceSeparator_4, Version_1.3.0}"

LOG_STEP_OUT

# Now brief
# Requires SEC_FLOATING_FEATURE_COMMON_CONFIG_AI_VERSION >= 20251
# or SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_AI_BRIEF_FOR_UT
LOG_STEP_IN "- Adding Now brief feature"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/default-permissions/default-permissions-com.samsung.android.app.moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/permissions/privapp-permissions-com.samsung.android.app.moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/sysconfig/moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "system/priv-app/Moments/Moments.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk" 0 0 644 "u:object_r:system_file:s0"
# Remove split parts, only the joined APK must remain in the image
rm -f "$WORK_DIR/system/system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk."[0-9][0-9]
# HACK [
# Samsung has released an update for the Smart suggestions app in March 2026.
# The versioning of the "basic-global-release" flavor differs from the "full-global-release" one.
# This is done on purpose: Samsung uses a lower version number to avoid installing this variant
# on unsupported devices by triggering the downgrade check in PM. To avoid users updating to the
# "non-AI" app, let's fake the versionCode so that it matches the latest available version.
DECODE_APK "system" "system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk"
LOG "- Patching versionCode in SamsungSmartSuggestions.apk"
EVAL "sed -i \"s/710500000/711100100/g\" \"$APKTOOL_DIR/system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk/apktool.yml\""
# ]
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_PERSONALIZED_DATA_CORE" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NOW_NUDGE_VERSION" "2"
LOG_STEP_OUT

# Pet Detector in Galaxy AI
LOG_STEP_IN "- Adding Pet Detector support in Galaxy AI features"
if [ -d "$WORK_DIR/vendor/etc/petdetector/studio_pd" ]; then
    DELETE_FROM_WORK_DIR "vendor" "etc/petdetector/studio_pd"
fi
ADD_TO_WORK_DIR "gts11xx" "vendor" "etc/petdetector/studio_pd/config_thresholds.json" 0 0 644 "u:object_r:vendor_configs_file:s0"
ADD_TO_WORK_DIR "gts11xx" "vendor" "etc/petdetector/studio_pd/studio_pd_cnn.info" 0 0 644 "u:object_r:vendor_configs_file:s0"
ADD_TO_WORK_DIR "gts11xx" "vendor" "etc/petdetector/studio_pd/studio_pd_cnn.tflite" 0 0 644 "u:object_r:vendor_configs_file:s0"
LOG_STEP_OUT

# Adds galaxyai full
LOG_STEP_IN "- Adding GalaxyAI Full"

DELETE_FROM_WORK_DIR "system" "system/priv-app/PhotoEditor_Full"
ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk" 0 0 644 "u:object_r:system_file:s0"
LOG_STEP_OUT

# Adds OfflineLanguageModel
LOG_STEP_IN "- Adding OfflineLanguageModel"

ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/etc/permissions/privapp_whitelist_com.samsung.android.offline.languagemodel.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/etc/permissions/signature-permissions-com.samsung.android.offline.languagemodel.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/priv-app/OfflineLanguageModel_stub/OfflineLanguageModel_stub.apk" 0 0 644 "u:object_r:system_file:s0"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_OFFLINE_LANGUAGEMODEL" "TRUE"
LOG_STEP_OUT

# Galaxy AI Core, Vision/Photo AI Models, Media Libs & Permissions (m2qxxx)
LOG_STEP_IN "- Adding Galaxy AI Core, Models & Extra Prebuilts (m2qxxx)"

# Apps & Priv-Apps
ADD_TO_WORK_DIR "m3qxxx" "system" "system/priv-app/SamsungAiCore/SamsungAiCore.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/app/VisualCloudCore/VisualCloudCore.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/app/WallpaperMagician/WallpaperMagician.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/BixbyInterpreter/BixbyInterpreter.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/SmartCopywritingGenerator/SmartCopywritingGenerator.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/SmartMeetingAssist/SmartMeetingAssist.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/TouchToSearch/TouchToSearch.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/VisionModel-Stub/VisionModel-Stub.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/WallpaperMagician-Stub/WallpaperMagician-Stub.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/system_ext/overlay/AOD_Wallpaper.apk" 0 0 644 "u:object_r:system_file:s0"

# AI & Vision Models
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/ailasso" 0 0 755 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/objectremoval" 0 0 755 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/shadowremoval" 0 0 755 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/style_transfer" 0 0 755 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/palm_classifier.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/mss_v0.12.2_4ch.sorione" 0 0 644 "u:object_r:system_file:s0"

# Audio & Public Libraries Configs
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/audio_effects.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/audio_effects_common.conf" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-audiomirroring.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-secinput.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-smps.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-snap.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-spenocr.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-spensdk.samsung.txt" 0 0 644 "u:object_r:system_file:s0"

# Permissions, Default-Permissions & Sysconfig
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/default-permissions/default-permissions-com.samsung.android.smartcopywriting.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/sysconfig/preinstalled-packages-com.samsung.android.smartcopywriting.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/com.sec.feature.pocketmode_level33.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp-permissions-com.samsung.android.smartcopywriting.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp-permissions-com.samsung.android.smartmeeting.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp-permissions-com.samsung.android.wallpaper.live.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp-permissions-com.samsung.euicc.mep.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp_whitelist_com.google.android.aicore.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp_whitelist_com.samsung.android.aicore.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp_whitelist_com.samsung.android.app.moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp_whitelist_com.samsung.android.vision.model.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/privapp_whitelist_im.angry.openeuicc.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/signature-permissions-com.samsung.android.app.find.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/signature-permissions-com.samsung.android.smartcopywriting.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/permissions/signature-permissions-com.samsung.android.visual.cloudcore.xml" 0 0 644 "u:object_r:system_file:s0"

# Media & AI Native Libraries
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmediacapture.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmediacapture_jni.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmediacaptureservice.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmediacontextanalyzer.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libphotohdr.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libsimba.media.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libvideo-highlight-arm64-v8a.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libvideoframedec.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "lib64/libdvs.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dvs.info" 0 2000 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dvs_od_cnn.dlc" 0 2000 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dvs_segmenter_cnn.dlc" 0 2000 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dis_refiner_cnn.dlc" 0 2000 644 "u:object_r:vendor_file:s0"

# Unlock Full Galaxy AI floating features (remove A366B mid-range AI restrictions)
SET_PROP "system" "persist.sys.unica.galaxyai" "true"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_DISABLE_NATIVE_AI" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_AWESOME_INTELLIGENCE" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_SUPPORT_AI_AGENT" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_AUDIO_CONFIG_INTERPRETER" "1"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_TIME_WEATHER_WALLPAPER" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_WALLPAPER" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_MIDAS_PRO" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_SUPPORT_BIXBY_TOUCH" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_SMMTOBSERVER" "TRUE"

# Adds SmartManagerCN
LOG_STEP_IN "- Adding SmartManagerCN"

DELETE_FROM_WORK_DIR "system" "system/priv-app/SmartManager_v5"

ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/privapp-permissions-com.samsung.android.applock.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/privapp-permissions-com.samsung.android.sm_cn.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/signature-permissions-com.samsung.android.sm_cn.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/signature-permissions-com.sec.android.app.firewall.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/privapp-permissions-com.sec.android.app.firewall.xml" 0 0 644 "u:object_r:system_file:s0"

ADD_TO_WORK_DIR "m3qxxx" "system" "app/AppLock/AppLock.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "priv-app/Firewall/Firewall.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "priv-app/SmartManagerCN/SmartManagerCN.apk" 0 0 644 "u:object_r:system_file:s0"

SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SMARTMANAGER_CONFIG_PACKAGE_NAME" "com.samsung.android.sm_cn"

LOG_STEP_OUT

# Keep Galaxy AI / Samsung Keyboard Translate backends exempt from Doze/App Standby throttling
cat << 'EOF' > "$WORK_DIR/system/system/etc/sysconfig/zest_galaxyai_powersave.xml"
<?xml version="1.0" encoding="utf-8"?>
<config>
    <allow-in-power-save package="com.samsung.android.offline.languagemodel" />
    <allow-in-power-save-except-idle package="com.samsung.android.offline.languagemodel" />
    <allow-in-power-save package="com.samsung.android.aicore" />
    <allow-in-power-save-except-idle package="com.samsung.android.aicore" />
    <allow-in-power-save package="com.samsung.android.smartcopywriting" />
    <allow-in-power-save-except-idle package="com.samsung.android.smartcopywriting" />
    <allow-in-power-save package="com.samsung.android.intellivoiceservice" />
    <allow-in-power-save-except-idle package="com.samsung.android.intellivoiceservice" />
</config>
EOF
SET_METADATA "system" "system/etc/sysconfig/zest_galaxyai_powersave.xml" 0 0 644 "u:object_r:system_file:s0"

LOG_STEP_OUT

