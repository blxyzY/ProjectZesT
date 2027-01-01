_LOG() { if $DEBUG; then LOGW "$1"; else ABORT "$1"; fi }

COMPAT_MATRIX_XML="$SRC_DIR/target/$TARGET_CODENAME/vintf/compatibility_matrix.device.xml"
[ -f "$COMPAT_MATRIX_XML" ] || COMPAT_MATRIX_XML="$SRC_DIR/platform/$TARGET_PLATFORM/vintf/compatibility_matrix.device.xml"

if [ -f "$COMPAT_MATRIX_XML" ]; then
    LOG "- Adding /system/system/etc/vintf/compatibility_matrix.device.xml"
    EVAL "cp -a \"$COMPAT_MATRIX_XML\" \"$WORK_DIR/system/system/etc/vintf/compatibility_matrix.device.xml\""
elif [[ "$SOURCE_PLATFORM_SDK_VERSION" == "$TARGET_PLATFORM_SDK_VERSION" ]]; then
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/etc/vintf/compatibility_matrix.device.xml"
else
    _LOG "File not found: $SRC_DIR/target/$TARGET_CODENAME/vintf/compatibility_matrix.device.xml"
fi

MANIFEST_XML="$SRC_DIR/target/$TARGET_CODENAME/vintf/manifest.xml"
[ -f "$MANIFEST_XML" ] || MANIFEST_XML="$SRC_DIR/platform/$TARGET_PLATFORM/vintf/manifest.xml"

if [ -f "$MANIFEST_XML" ]; then
    LOG "- Adding /system/system/etc/vintf/manifest.xml"
    EVAL "cp -a \"$MANIFEST_XML\" \"$WORK_DIR/system/system/etc/vintf/manifest.xml\""
elif [[ "$SOURCE_PLATFORM_SDK_VERSION" == "$TARGET_PLATFORM_SDK_VERSION" ]]; then
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/etc/vintf/manifest.xml"
fi

unset -f _LOG
unset COMPAT_MATRIX_XML MANIFEST_XML
