#!/system/bin/sh

LOG_TAG="ZesTBootSound"
CUSTOM_SOUND="/data/misc/bootanim/bootsound.ogg"
TARGET_SOUND="/system/media/audio/ui/PowerOn.ogg"
CUSTOM_PROP="persist.sys.zest.custom_bootsound"

log_msg()
{
    log -t "$LOG_TAG" "$1" 2>/dev/null || true
}

[ "$(getprop "$CUSTOM_PROP" 2>/dev/null)" = "1" ] || exit 0
[ -s "$CUSTOM_SOUND" ] || exit 0
[ -f "$TARGET_SOUND" ] || exit 0

if grep -q " $TARGET_SOUND " /proc/mounts 2>/dev/null; then
    exit 0
fi

chmod 0644 "$CUSTOM_SOUND" 2>/dev/null || true
chcon u:object_r:system_file:s0 "$CUSTOM_SOUND" 2>/dev/null || true

if mount -o bind "$CUSTOM_SOUND" "$TARGET_SOUND" 2>/dev/null; then
    log_msg "bind-mounted custom boot sound onto $TARGET_SOUND"
else
    log_msg "failed to bind-mount $CUSTOM_SOUND onto $TARGET_SOUND"
fi

exit 0
