if $DEBUG; then
    # Start adbd on boot (DEBUG builds only)
    # https://android.googlesource.com/platform/packages/modules/adb/+/refs/heads/main/docs/dev/how_adbd_starts.md
    SET_PROP_IF_DIFF "product" "persist.sys.usb.config" "$(GET_PROP "product" "persist.sys.usb.config"),adb"
    SET_PROP_IF_DIFF "odm" "persist.sys.usb.config" "$(GET_PROP "odm" "persist.sys.usb.config"),adb"
    SET_PROP_IF_DIFF "odm_dlkm" "persist.sys.usb.config" "$(GET_PROP "odm_dlkm" "persist.sys.usb.config"),adb"
    SET_PROP_IF_DIFF "system_dlkm" "persist.sys.usb.config" "$(GET_PROP "system_dlkm" "persist.sys.usb.config"),adb"
    SET_PROP_IF_DIFF "vendor" "persist.sys.usb.config" "$(GET_PROP "vendor" "persist.sys.usb.config"),adb"
    SET_PROP_IF_DIFF "vendor_dlkm" "persist.sys.usb.config" "$(GET_PROP "vendor_dlkm" "persist.sys.usb.config"),adb"

    # Disable adb authentication
    # https://android.googlesource.com/platform/packages/modules/adb/+/refs/tags/android-15.0.0_r1/daemon/main.cpp#213
    SET_PROP_IF_DIFF "system" "ro.adb.secure" "0"
    SET_PROP_IF_DIFF "vendor" "ro.adb.secure" "0"

    # Enable klogd daemon
    # https://android.googlesource.com/platform/system/logging/+/refs/tags/android-16.0.0_r2/logd/main.cpp#214
    SET_PROP "system" "ro.logd.kernel" "true"

    # Do not filter out Samsung processes in logs
    SET_PROP_IF_DIFF "system" "persist.log.semlevel" "0xFFFFFFFF"

    if [ -f "$WORK_DIR/system/system/etc/init/hw/init.usb.rc" ]; then
        if ! grep -q "persist.vendor.radio.port_index" "$WORK_DIR/system/system/etc/init/hw/init.usb.rc"; then
            {
                echo ""
                echo "on property:persist.vendor.radio.port_index=\"\""
                echo "    setprop sys.usb.config adb"
            } >> "$WORK_DIR/system/system/etc/init/hw/init.usb.rc"
        fi
    fi
else
    # Enforce secure ADB and clean USB config on user builds (passes Play Integrity / Duck Detector)
    SET_PROP_IF_DIFF "system" "ro.adb.secure" "1"
    SET_PROP_IF_DIFF "vendor" "ro.adb.secure" "1"
    for p in product odm odm_dlkm system_dlkm vendor vendor_dlkm; do
        CUR_USB="$(GET_PROP "$p" "persist.sys.usb.config" 2>/dev/null || true)"
        if [[ "$CUR_USB" == *",adb"* ]] || [[ "$CUR_USB" == "adb" ]]; then
            CLEAN_USB="${CUR_USB//,adb/}"
            CLEAN_USB="${CLEAN_USB//adb,/}"
            [ "$CLEAN_USB" = "adb" ] && CLEAN_USB="mtp"
            [ -z "$CLEAN_USB" ] && CLEAN_USB="mtp"
            SET_PROP_IF_DIFF "$p" "persist.sys.usb.config" "$CLEAN_USB"
        fi
    done
    unset CUR_USB CLEAN_USB
fi
