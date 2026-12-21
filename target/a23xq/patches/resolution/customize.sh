SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_DYN_RESOLUTION_CONTROL" "FHD,HD"
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
python3 "$SRC_DIR/target/a23/patches/resolution/apply_resolution.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk"
