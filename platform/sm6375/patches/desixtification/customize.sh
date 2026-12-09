# 32-bit runtime compatibility for the SM6225 (Galaxy A23) vendor.
#
# The Android 17 source is 64-bit-only, but the vendor still runs audio,
# codec2, omx, widevine and cas as 32-bit processes. Without
# /system/bin/linker and a 32-bit bionic they die with "exited with status 127"
# and the boot hangs on the boot animation.
#
# The 32-bit bionic and /system/lib set come from prebuilts/ichthys32, which is
# built from the same Android 17 build as the source system. The source's
# 64-bit runtime is kept untouched; only the ARM32 payload is added to it.
#
# Structure follows the exynos990 desixtification module:
#   - SM6225_RUNTIME32_MODE=merged (default): merge lib/ and the ARM32 linker
#     into the source com.android.runtime APEX (and i18n, if the donor has it).
#   - SM6225_RUNTIME32_MODE=standalone: leave every APEX untouched and install
#     the linker and bionic directly into /system (A/B diagnostic variant).
#
# The zzz_ prefix keeps this module late in the platform order.

if [ "$SOURCE_PLATFORM_SDK_VERSION" -lt 36 ]; then
    LOG "- Source is not Android 16+; skipping the 32-bit runtime"
    return 0
fi

SM6225_RUNTIME32_MODE="${SM6225_RUNTIME32_MODE:-merged}"
case "$SM6225_RUNTIME32_MODE" in
    merged|standalone)
        ;;
    *)
        LOGE "Invalid SM6225_RUNTIME32_MODE: $SM6225_RUNTIME32_MODE"
        return 1
        ;;
esac

ICHTHYS32="$SRC_DIR/prebuilts/ichthys32"
RUNTIME_APEX="$WORK_DIR/system/system/apex/com.android.runtime.apex"

# [
# GEN_PAYLOAD_METADATA <payload dir> <fs_config out> <file_contexts out>
# Writes build_fs_image metadata for an extracted APEX payload. Paths are made
# relative to the payload root and the file_contexts paths are regex-escaped.
GEN_PAYLOAD_METADATA()
{
    local PAYLOAD="$1"
    local FS_CONFIG="$2"
    local FILE_CONTEXTS="$3"

    sudo find "$PAYLOAD" -exec stat -c '%n %u %g %a capabilities=0x0' '{}' \; > "$FS_CONFIG" || return 1
    sudo find "$PAYLOAD" -exec sh -c '
        for path do
            label="$(getfattr -n security.selinux --only-values -h --absolute-names "$path")" || exit 1
            printf "%s %s\n" "$path" "$label"
        done
    ' sh '{}' + > "$FILE_CONTEXTS" || return 1

    sed -i "/lost+found/d" "$FS_CONFIG" "$FILE_CONTEXTS"
    sed -i -e "s|$PAYLOAD | |g" -e "s|$PAYLOAD/||g" "$FS_CONFIG"
    sed -i -e "s|$PAYLOAD |/ |g" -e "s|$PAYLOAD||g" "$FILE_CONTEXTS"
    sed -i -e 's|\.|\\.|g' -e 's|+|\\+|g' -e 's|\[|\\[|g' \
        -e 's|\]|\\]|g' -e 's|\*|\\*|g' "$FILE_CONTEXTS"
}

# ADD_PAYLOAD_ENTRY <fs_config> <file_contexts> <rel path> <uid> <gid> <mode> <label>
# Adds metadata for a path that was copied in without an SELinux label.
# Existing entries are kept as they are.
ADD_PAYLOAD_ENTRY()
{
    local FS_CONFIG="$1"
    local FILE_CONTEXTS="$2"
    local REL="$3"
    local ESCAPED

    ESCAPED="$(sed -e 's|\.|\\.|g' -e 's|+|\\+|g' -e 's|\[|\\[|g' \
        -e 's|\]|\\]|g' -e 's|\*|\\*|g' <<< "/$REL")"
    grep -q -F "$REL " "$FS_CONFIG" && grep -q -F "$ESCAPED " "$FILE_CONTEXTS" && return 0
    sed -i "\|^$REL |d" "$FS_CONFIG"
    echo "$REL $4 $5 $6 capabilities=0x0" >> "$FS_CONFIG"
    sed -i "\|^$ESCAPED |d" "$FILE_CONTEXTS"
    echo "$ESCAPED $7" >> "$FILE_CONTEXTS"
}

# MERGE_RUNTIME32_APEX <apex name> <donor dir> <runtime: true|false>
# Starts from the source APEX and adds only the ARM32 payload from the donor.
MERGE_RUNTIME32_APEX()
{
    local APEX_NAME="$1"
    local DONOR="$2"
    local IS_RUNTIME="$3"
    local BASE_APEX="$WORK_DIR/system/system/apex/$APEX_NAME.apex"
    local ROOT="$TMP_DIR/runtime32-${APEX_NAME##*.}"
    local DECODED="$ROOT/base"
    local PAYLOAD="$DECODED/unknown/apex_payload"
    local MOUNT_DIR="$ROOT/mnt"
    local FS_CONFIG="$ROOT/fs_config"
    local FILE_CONTEXTS="$ROOT/file_contexts"
    local SALT CERT_PREFIX BUILT_APEX F REL

    if [ ! -f "$BASE_APEX" ]; then
        LOGE "Source APEX not found: $APEX_NAME"
        return 1
    fi
    if [ ! -d "$DONOR/lib" ]; then
        LOGE "Donor has no ARM32 lib directory for $APEX_NAME"
        return 1
    fi

    if mountpoint -q "$MOUNT_DIR" 2> /dev/null; then
        sudo umount "$MOUNT_DIR" || return 1
    fi
    sudo rm -rf "$ROOT"
    mkdir -p "$ROOT" "$MOUNT_DIR"

    LOG "- Decoding source $APEX_NAME"
    EVAL "apktool d -j \"$(nproc)\" -o \"$DECODED\" -r \"$BASE_APEX\""

    mkdir -p "$PAYLOAD"
    sudo mount -o ro "$DECODED/unknown/apex_payload.img" "$MOUNT_DIR" || return 1
    sudo cp -a -T "$MOUNT_DIR" "$PAYLOAD" || {
        sudo umount "$MOUNT_DIR" || true
        return 1
    }
    sudo umount "$MOUNT_DIR" || return 1
    sudo rm -rf "$PAYLOAD/lost+found"

    # Metadata of the untouched source payload (labels come from its xattrs)
    GEN_PAYLOAD_METADATA "$PAYLOAD" "$FS_CONFIG" "$FILE_CONTEXTS" || return 1
    sudo chown -hR "$(id -u):$(id -g)" "$ROOT"
    rm -f "$DECODED/unknown/apex_payload.img"

    LOG "- Adding the ARM32 payload to $APEX_NAME"
    EVAL "cp -af -T \"$DONOR/lib\" \"$PAYLOAD/lib\""
    if [ "$IS_RUNTIME" = "true" ]; then
        for F in linker crash_dump32; do
            if [ ! -e "$DONOR/bin/$F" ]; then
                LOGE "Donor runtime lacks bin/$F"
                return 1
            fi
        done
        mkdir -p "$PAYLOAD/bin"
        EVAL "cp -af \"$DONOR/bin/linker\" \"$DONOR/bin/crash_dump32\" \"$PAYLOAD/bin/\""
        ln -sfn "linker" "$PAYLOAD/bin/linker_asan"
        # crash_dump32 resolves these inside the runtime APEX namespace; without
        # them 32-bit processes (audio/codec HALs) get no tombstones
        for F in libbase.so liblog.so libprocinfo.so libunwindstack.so libc++.so liblzma.so libz.so; do
            EVAL "cp -af \"$ICHTHYS32/system/lib/$F\" \"$PAYLOAD/lib/$F\""
        done
    fi

    # Register everything that was copied in without a label
    while IFS= read -r F; do
        REL="${F#"$PAYLOAD/"}"
        if [ -d "$F" ] && [ ! -L "$F" ]; then
            ADD_PAYLOAD_ENTRY "$FS_CONFIG" "$FILE_CONTEXTS" "$REL" 0 2000 755 "u:object_r:system_lib_file:s0"
        else
            ADD_PAYLOAD_ENTRY "$FS_CONFIG" "$FILE_CONTEXTS" "$REL" 1000 1000 644 "u:object_r:system_lib_file:s0"
        fi
    done < <(find "$PAYLOAD/lib" -mindepth 0 | sort)
    if [ "$IS_RUNTIME" = "true" ]; then
        ADD_PAYLOAD_ENTRY "$FS_CONFIG" "$FILE_CONTEXTS" "bin/linker" 0 2000 755 "u:object_r:system_linker_exec:s0"
        ADD_PAYLOAD_ENTRY "$FS_CONFIG" "$FILE_CONTEXTS" "bin/linker_asan" 0 2000 755 "u:object_r:system_file:s0"
        ADD_PAYLOAD_ENTRY "$FS_CONFIG" "$FILE_CONTEXTS" "bin/crash_dump32" 0 2000 755 "u:object_r:crash_dump_exec:s0"

        # Android 17 bionic: posix_spawn() with POSIX_SPAWN_CLOEXEC_DEFAULT calls
        # close_range(3, ~0U, CLOSE_RANGE_CLOEXEC) in the child and _exit(127)s when
        # it fails. close_range is 5.9+ (CLOEXEC 5.11+), so on this 4.19 kernel every
        # such spawn dies silently before exec (netd's dnsmasq -> hotspot/tethering
        # never works). Ignore the failure instead, i.e. the child keeps its
        # inherited descriptors as before Android 14.
        LOG "- Ignoring close_range() failures in posix_spawn"
        python3 - "$PAYLOAD/lib64/bionic/libc.so" << 'PYEOF' || { LOGE "Failed to patch posix_spawn in libc.so"; return 1; }
import re, struct, sys
p = sys.argv[1]
d = bytearray(open(p, "rb").read())
# mov w0,#3 ; mov w1,#-1 ; mov w2,#4 ; bl close_range ; cbnz w0, <_exit(127)>
pat = re.compile(rb"\x60\x00\x80\x52\x01\x00\x80\x12\x82\x00\x80\x52(....)(....)", re.S)
hits = [m for m in pat.finditer(d)
        if struct.unpack("<I", m.group(1))[0] >> 26 == 0x25
        and struct.unpack("<I", m.group(2))[0] & 0xff00001f == 0x35000000]
assert len(hits) == 1, "posix_spawn close_range check: %d matches" % len(hits)
off = hits[0].start(2)
d[off:off + 4] = struct.pack("<I", 0xd503201f)  # nop
open(p, "wb").write(d)
PYEOF
    fi

    sort -o "$FS_CONFIG" "$FS_CONFIG"
    sort -o "$FILE_CONTEXTS" "$FILE_CONTEXTS"

    LOG "- Rebuilding merged $APEX_NAME payload"
    "$SRC_DIR/scripts/build_fs_image.sh" ext4 --no-avb \
        -o "$DECODED/unknown/apex_payload.img" -p system \
        "$PAYLOAD" "$FILE_CONTEXTS" "$FS_CONFIG" > /dev/null || return 1
    rm -rf "$PAYLOAD" "$FILE_CONTEXTS" "$FS_CONFIG"

    SALT="$(sha256sum "$DECODED/unknown/apex_manifest.pb" | cut -d ' ' -f 1)"
    EVAL "avbtool add_hashtree_footer --do_not_generate_fec --algorithm SHA256_RSA4096 --hash_algorithm sha256 --key \"$SRC_DIR/security/avb/testkey_rsa4096.pem\" --prop \"apex.key:$APEX_NAME\" --salt \"$SALT\" --image \"$DECODED/unknown/apex_payload.img\""
    EVAL "avbtool extract_public_key --key \"$SRC_DIR/security/avb/testkey_rsa4096.pem\" --output \"$DECODED/unknown/apex_pubkey\""
    mkdir -p "$DECODED/build/apk"
    cp -a "$DECODED/original/META-INF" "$DECODED/build/apk/META-INF"
    EVAL "apktool b -j \"$(nproc)\" \"$DECODED\""
    BUILT_APEX="$DECODED/dist/$APEX_NAME.apex"
    [ -f "$BUILT_APEX" ] || BUILT_APEX="$DECODED/dist/$(basename "$BASE_APEX")"
    if [ ! -f "$BUILT_APEX" ]; then
        LOGE "Rebuilt $APEX_NAME was not produced"
        return 1
    fi
    CERT_PREFIX=aosp
    $ROM_IS_OFFICIAL && CERT_PREFIX=unica
    EVAL "signapk -a 4096 --align-file-size \"$SRC_DIR/security/${CERT_PREFIX}_platform.x509.pem\" \"$SRC_DIR/security/${CERT_PREFIX}_platform.pk8\" \"$BUILT_APEX\" \"$BUILT_APEX.signed\""
    mv -f "$BUILT_APEX.signed" "$BASE_APEX"
    rm -rf "$ROOT"
}

# Standalone variant: no APEX is touched; linker and bionic go straight into /system.
INSTALL_RUNTIME32_STANDALONE()
{
    local DEST BIONIC_LIB

    mkdir -p "$WORK_DIR/system/system/bin" "$WORK_DIR/system/system/lib"
    rm -f "$WORK_DIR/system/system/bin/linker" "$WORK_DIR/system/system/bin/linker_asan"
    EVAL "cp -a \"$ICHTHYS32/runtime/bin/linker\" \"$WORK_DIR/system/system/bin/linker\""
    SET_METADATA "system" "system/bin/linker" 0 2000 755 "u:object_r:system_linker_exec:s0" || return 1
    ln -sfn linker "$WORK_DIR/system/system/bin/linker_asan"
    SET_METADATA "system" "system/bin/linker_asan" 0 2000 755 "u:object_r:system_linker_exec:s0" || return 1

    for BIONIC_LIB in libc.so libdl.so libdl_android.so libm.so; do
        if [ ! -f "$ICHTHYS32/runtime/lib/bionic/$BIONIC_LIB" ]; then
            LOGE "Donor runtime lacks ARM32 bionic $BIONIC_LIB"
            return 1
        fi
        rm -f "$WORK_DIR/system/system/lib/$BIONIC_LIB"
        EVAL "cp -a \"$ICHTHYS32/runtime/lib/bionic/$BIONIC_LIB\" \"$WORK_DIR/system/system/lib/$BIONIC_LIB\""
        SET_METADATA "system" "system/lib/$BIONIC_LIB" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
    done
}
# ]

if [ ! -d "$ICHTHYS32/system/lib" ] || [ ! -d "$ICHTHYS32/runtime/lib/bionic" ] || \
        [ ! -f "$ICHTHYS32/runtime/bin/linker" ]; then
    ABORT "Missing 32-bit prebuilts in ${ICHTHYS32//$SRC_DIR\//}"
fi

if [ -f "$WORK_DIR/system/system/bin/bootstrap/linker" ]; then
    LOG "\033[0;33m! 32-bit runtime already present, skipping\033[0m"
else
    if [ "$SM6225_RUNTIME32_MODE" = "merged" ]; then
        if ! sudo -n -v &> /dev/null && ! sudo -v; then
            ABORT "Root permissions are required to merge the runtime APEX"
        fi
        for TOOL in getfattr python3; do
            command -v "$TOOL" > /dev/null 2>&1 || \
                ABORT "Missing tool '$TOOL' (needed to merge the runtime APEX)"
        done
        unset TOOL

        LOG_STEP_IN "- Adding the ARM32 payload to the source APEXes"
        [ -d "$TMP_DIR" ] && sudo rm -rf "$TMP_DIR"
        MERGE_RUNTIME32_APEX "com.android.runtime" "$ICHTHYS32/runtime" true || \
            ABORT "Failed to merge the 32-bit runtime into com.android.runtime"
        if [ -d "$ICHTHYS32/i18n/lib" ]; then
            MERGE_RUNTIME32_APEX "com.android.i18n" "$ICHTHYS32/i18n" false || \
                ABORT "Failed to merge the 32-bit payload into com.android.i18n"
        else
            LOG "- Donor has no i18n ARM32 payload, keeping the source i18n APEX"
        fi
        LOG_STEP_OUT
    else
        LOG_STEP_IN "- Standalone mode: installing the ARM32 linker and bionic into /system"
        INSTALL_RUNTIME32_STANDALONE || ABORT "Failed to install the standalone 32-bit runtime"
        LOG_STEP_OUT
    fi

    LOG_STEP_IN "- Adding CP2A 32-bit system libraries"
    # Don't clobber any 32-bit blob the source already ships (Samsung-specific ones)
    while IFS= read -r f; do
        REL="${f#"$ICHTHYS32/system/"}"
        if [ ! -e "$WORK_DIR/system/system/$REL" ] && [ ! -L "$WORK_DIR/system/system/$REL" ]; then
            ADD_TO_WORK_DIR "$ICHTHYS32" "system" "system/$REL" 0 0 644 "u:object_r:system_lib_file:s0" > /dev/null
        fi
    done < <(find "$ICHTHYS32/system/lib" -mindepth 1 -maxdepth 1 -type f)

    for SUBDIR in bootstrap drm; do
        if [ -d "$ICHTHYS32/system/lib/$SUBDIR" ]; then
            mkdir -p "$WORK_DIR/system/system/lib/$SUBDIR"
            SET_METADATA "system" "system/lib/$SUBDIR" 0 2000 755 "u:object_r:system_lib_file:s0" || true
            while IFS= read -r sub_f; do
                REL_SUB="${sub_f#"$ICHTHYS32/system/"}"
                if [ ! -e "$WORK_DIR/system/system/$REL_SUB" ] && [ ! -L "$WORK_DIR/system/system/$REL_SUB" ]; then
                    cp -a "$sub_f" "$WORK_DIR/system/system/$REL_SUB" || \
                        ABORT "Failed to copy $REL_SUB"
                    SET_METADATA "system" "system/$REL_SUB" 0 0 644 "u:object_r:system_lib_file:s0" || true
                fi
            done < <(find "$ICHTHYS32/system/lib/$SUBDIR" -type f)
        fi
    done

    mkdir -p "$WORK_DIR/system/system/bin/bootstrap"
    if [ -f "$ICHTHYS32/system/bin/bootstrap/linker" ]; then
        ADD_TO_WORK_DIR "$ICHTHYS32" "system" "system/bin/bootstrap/linker" 0 0 755 "u:object_r:system_linker_exec:s0"
    else
        cp -a "$ICHTHYS32/runtime/bin/linker" "$WORK_DIR/system/system/bin/bootstrap/linker" || \
            ABORT "Failed to install bootstrap/linker"
        SET_METADATA "system" "system/bin/bootstrap/linker" 0 0 755 "u:object_r:system_linker_exec:s0"
    fi
    if [ -f "$ICHTHYS32/system/bin/bootstrap/linker_asan" ]; then
        ADD_TO_WORK_DIR "$ICHTHYS32" "system" "system/bin/bootstrap/linker_asan" 0 0 755 "u:object_r:system_linker_exec:s0"
    else
        # No separate ASan binary: use the ordinary linker as fallback
        ln -sfn linker "$WORK_DIR/system/system/bin/bootstrap/linker_asan"
        SET_METADATA "system" "system/bin/bootstrap/linker_asan" 0 0 755 "u:object_r:system_linker_exec:s0"
    fi

    if [ "$SM6225_RUNTIME32_MODE" = "merged" ]; then
        for DESIX_LINK in linker linker_asan; do
            ln -sfn /apex/com.android.runtime/bin/linker "$WORK_DIR/system/system/bin/$DESIX_LINK"
            SET_METADATA "system" "system/bin/$DESIX_LINK" 0 2000 755 "u:object_r:system_file:s0"
        done
        # Point the loader entries in /system/lib at the runtime APEX if the donor
        # lib set did not already provide them
        for DESIX_LINK in libc.so libdl.so libdl_android.so libm.so; do
            if [ ! -e "$WORK_DIR/system/system/lib/$DESIX_LINK" ] && \
                    [ ! -L "$WORK_DIR/system/system/lib/$DESIX_LINK" ]; then
                ln -sfn "/apex/com.android.runtime/lib/bionic/$DESIX_LINK" \
                    "$WORK_DIR/system/system/lib/$DESIX_LINK"
                SET_METADATA "system" "system/lib/$DESIX_LINK" 0 0 644 "u:object_r:system_lib_file:s0"
            fi
        done
    fi
    LOG_STEP_OUT
fi

LOG_STEP_IN "- Selecting the 64-bit-only zygote"
SET_PROP "vendor" "ro.vendor.product.cpu.abilist" "arm64-v8a"
SET_PROP "vendor" "ro.vendor.product.cpu.abilist32" ""
SET_PROP "vendor" "ro.vendor.product.cpu.abilist64" "arm64-v8a"
SET_PROP "odm" "ro.odm.product.cpu.abilist" "arm64-v8a"
SET_PROP "odm" "ro.odm.product.cpu.abilist32" ""
SET_PROP "odm" "ro.odm.product.cpu.abilist64" "arm64-v8a"
SET_PROP "vendor" "ro.zygote" "zygote64"
SET_PROP "vendor" "dalvik.vm.dex2oat64.enabled" "true"
SET_PROP "system" "persist.sys.disable_rescue" "true"
LOG_STEP_OUT

unset ICHTHYS32 RUNTIME_APEX REL DESIX_LINK SUBDIR SM6225_RUNTIME32_MODE
unset -f GEN_PAYLOAD_METADATA ADD_PAYLOAD_ENTRY MERGE_RUNTIME32_APEX INSTALL_RUNTIME32_STANDALONE
