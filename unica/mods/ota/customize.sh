# shellcheck disable=SC2034
SKIPUNZIP=1

ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"

LOG "- Patching /system/system/etc/security/otacerts.zip"
EVAL "rm -f \"$WORK_DIR/system/system/etc/security/otacerts.zip\""
EVAL "cd \"$SRC_DIR\"; zip -q \"$WORK_DIR/system/system/etc/security/otacerts.zip\" \"./security/aosp_testkey.x509.pem\""

LOG "- Labeling /data/lineageos_updates as system_app_data_file for Updater access"
_OTA_FC="$WORK_DIR/system/system/etc/selinux/plat_file_contexts"
if [ -f "$_OTA_FC" ] && ! grep -q -F "/data/lineageos_updates(/.*)?" "$_OTA_FC"; then
    printf '\n/data/lineageos_updates(/.*)? u:object_r:system_app_data_file:s0\n' >> "$_OTA_FC"
fi
unset _OTA_FC
