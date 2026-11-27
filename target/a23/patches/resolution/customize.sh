if $SOURCE_COMMON_SUPPORT_DYN_RESOLUTION_CONTROL; then
    APPLY_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "$MODPATH/patches/0001-Limit-screen-resolution-to-FHD-and-HD.patch"
fi
