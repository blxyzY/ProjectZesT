# ProjectZesT iOS Emoji & SF Pro Font (toggleable via ZesT Exclusive)
# shellcheck disable=SC2034
SKIPUNZIP=1

LOG "- Installing iOS Emoji & SF Pro Font assets and init rc"
ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSColorEmoji.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSFont.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/init/init.zest.fonts.rc" 0 0 644 "u:object_r:system_file:s0"

# Generate static-compatible font_fallback_ios.xml (Android 17 crashes Zygote if a static TTF without fvar
# is bind-mounted onto a font declared with supportedAxes="wght..." in font_fallback.xml)
if [ -f "$WORK_DIR/system/system/etc/font_fallback.xml" ]; then
    python3 - "$WORK_DIR/system/system/etc/font_fallback.xml" "$WORK_DIR/system/system/etc/zest_fonts/font_fallback_ios.xml" << 'PYEOF'
import re, sys, xml.etree.ElementTree as ET
src = open(sys.argv[1], "r", encoding="utf-8").read()
def repl(m):
    fname = m.group(1)
    return f'<font weight="400" style="normal">{fname}</font>\n    <font weight="700" style="normal">{fname}</font>'
out = re.sub(
    r'<font\s+supportedAxes="[^"]+">\s*(Roboto-Regular\.ttf|RobotoFlex-Regular\.ttf|OneUISans-VF\.ttf)\s*(?:<axis[^/]*/>\s*)*</font>',
    repl,
    src,
)
# Also strip <axis .../> inside static sec-no-flip entries for OneUISans-VF.ttf
out = re.sub(
    r'(<font\s+weight="[^"]+"\s+style="[^"]+">)\s*(OneUISans-VF\.ttf)\s*(?:<axis[^/]*/>\s*)+(</font>)',
    r'\1\2\3',
    out,
)
ET.fromstring(out)
open(sys.argv[2], "w", encoding="utf-8").write(out)
PYEOF
    SET_METADATA "system" "system/etc/zest_fonts/font_fallback_ios.xml" 0 0 644 "u:object_r:system_file:s0"
fi

# Allow init to bind-mount font files onto /system/fonts/*.ttf (system_file:file mounton)
if ! grep -q '(allow init system_file (file (mounton)))' "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
    echo '(allow init system_file (file (mounton)))' >> "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
fi
