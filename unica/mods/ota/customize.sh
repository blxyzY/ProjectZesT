# shellcheck disable=SC2034
SKIPUNZIP=1

ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"

LOG "- Setting OTA updater URI property"
SET_PROP "system" "lineage.updater.uri" \
    "https://raw.githubusercontent.com/BlxyzY/static_resources/refs/heads/seventeen/updates/{device}.json"
EVAL "echo \"lineage.updater.uri u:object_r:build_prop:s0 exact string\" >> \"$WORK_DIR/system/system/etc/selinux/plat_property_contexts\""

LOG "- Patching /system/system/etc/security/otacerts.zip"
EVAL "rm -f \"$WORK_DIR/system/system/etc/security/otacerts.zip\""
EVAL "cd \"$SRC_DIR\"; zip -q \"$WORK_DIR/system/system/etc/security/otacerts.zip\" \"./security/aosp_testkey.x509.pem\""
