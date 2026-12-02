# ProjectZesT iOS Emoji & SF Pro Font (toggleable via ZesT Exclusive)
# shellcheck disable=SC2034
SKIPUNZIP=1

LOG "- Installing iOS Emoji & SF Pro Font assets and init rc"
ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSColorEmoji.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSFont.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/init/init.zest.fonts.rc" 0 0 644 "u:object_r:system_file:s0"

# Allow init to bind-mount font files onto /system/fonts/*.ttf (system_file:file mounton)
if ! grep -q '(allow init system_file (file (mounton)))' "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
    echo '(allow init system_file (file (mounton)))' >> "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
fi
