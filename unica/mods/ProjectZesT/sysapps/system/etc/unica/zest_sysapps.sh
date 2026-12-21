#!/system/bin/sh

LOG_TAG="ZesTSysApps"
SRC_ROOT="/data/misc/bootanim/sysapps"
STAGE_ROOT="/data/misc/zest_sysapps_stage"

log_msg()
{
    log -t "$LOG_TAG" "$1" 2>/dev/null || true
}

has_entries()
{
    DIR="$1"
    [ -d "$DIR" ] || return 1
    for ITEM in "$DIR"/*; do
        [ -d "$ITEM" ] && return 0
    done
    return 1
}

mount_partition()
{
    KIND="$1"
    TARGET="/system/$KIND"
    SRC_DIR="$SRC_ROOT/$KIND"
    STAGE_DIR="$STAGE_ROOT/$KIND"
    WORK_DIR="$STAGE_ROOT/work-$KIND"

    has_entries "$SRC_DIR" || return 0

    rm -rf "$STAGE_DIR" "$WORK_DIR" 2>/dev/null || true
    mkdir -p "$STAGE_DIR" "$WORK_DIR" || return 1

    for APP_DIR in "$SRC_DIR"/*; do
        [ -d "$APP_DIR" ] || continue
        APP_NAME="${APP_DIR##*/}"
        cp -a "$APP_DIR" "$STAGE_DIR/$APP_NAME" || continue
    done

    has_entries "$STAGE_DIR" || return 0

    chown -R 0:0 "$STAGE_DIR" 2>/dev/null || true
    find "$STAGE_DIR" -type d -exec chmod 0755 {} + 2>/dev/null || true
    find "$STAGE_DIR" -type f -exec chmod 0644 {} + 2>/dev/null || true
    chcon -R u:object_r:system_file:s0 "$STAGE_DIR" 2>/dev/null || true
    chcon u:object_r:system_file:s0 "$WORK_DIR" 2>/dev/null || true

    # Primary: overlayfs directly over /system/app or /system/priv-app
    if mount -t overlay overlay \
        -o "lowerdir=$TARGET,upperdir=$STAGE_DIR,workdir=$WORK_DIR" \
        "$TARGET" 2>/dev/null; then
        log_msg "mounted overlayfs for $TARGET"
        return 0
    fi

    # Fallback: tmpfs + per-directory bind mounts (works even without CONFIG_OVERLAY_FS)
    ORIG_MNT="/mnt/zest_orig_$KIND"
    mkdir -p "$ORIG_MNT" 2>/dev/null || return 1
    if ! mount -o bind "$TARGET" "$ORIG_MNT" 2>/dev/null; then
        log_msg "fallback bind of $TARGET failed"
        return 1
    fi
    if ! mount -t tmpfs -o mode=0755 tmpfs "$TARGET" 2>/dev/null; then
        umount "$ORIG_MNT" 2>/dev/null || true
        log_msg "fallback tmpfs on $TARGET failed"
        return 1
    fi
    chcon u:object_r:system_file:s0 "$TARGET" 2>/dev/null || true

    for ORIG_ITEM in "$ORIG_MNT"/*; do
        [ -e "$ORIG_ITEM" ] || continue
        NAME="${ORIG_ITEM##*/}"
        if [ -d "$ORIG_ITEM" ]; then
            mkdir -p "$TARGET/$NAME"
            chmod 0755 "$TARGET/$NAME"
            chcon u:object_r:system_file:s0 "$TARGET/$NAME" 2>/dev/null || true
            mount -o bind "$ORIG_ITEM" "$TARGET/$NAME" 2>/dev/null || true
        elif [ -L "$ORIG_ITEM" ]; then
            cp -a "$ORIG_ITEM" "$TARGET/$NAME" 2>/dev/null || true
        else
            touch "$TARGET/$NAME"
            mount -o bind "$ORIG_ITEM" "$TARGET/$NAME" 2>/dev/null || true
        fi
    done

    for USER_ITEM in "$STAGE_DIR"/*; do
        [ -d "$USER_ITEM" ] || continue
        NAME="${USER_ITEM##*/}"
        mkdir -p "$TARGET/$NAME"
        chmod 0755 "$TARGET/$NAME"
        chcon u:object_r:system_file:s0 "$TARGET/$NAME" 2>/dev/null || true
        mount -o bind "$USER_ITEM" "$TARGET/$NAME" 2>/dev/null || true
    done

    log_msg "mounted tmpfs+bind fallback for $TARGET"
    return 0
}

mount_partition "app"
mount_partition "priv-app"
exit 0
