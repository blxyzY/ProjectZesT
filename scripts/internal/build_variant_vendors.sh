#!/usr/bin/env bash
# Copyright (c) 2026 ProjectZesT
# SPDX-License-Identifier: GPL-3.0-or-later

# Builds patched standalone variant vendor images (e.g. vendor_SM-A235M.img,
# vendor_SM-A235N.img) from stock vendor_*.img files placed in
# out/vendor_variants/ without affecting the main target ROM ZIP.

# [
source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1

INPUT_DIR="$OUT_DIR/vendor_variants"
SPARSE_FLAG=""

while [[ "$#" != 0 ]]; do
    case "$1" in
        --input-dir|-i)
            shift
            INPUT_DIR="$1"
            ;;
        --sparse|-S)
            SPARSE_FLAG="-S"
            ;;
        *)
            LOGE "Unknown option: $1"
            exit 1
            ;;
    esac
    shift
done

GET_IMAGE_FS()
{
    if [[ "$(READ_BYTES_AT "$1" "1080" "2")" == "ef53" ]]; then
        echo "ext4"
    elif [[ "$(READ_BYTES_AT "$1" "1024" "4")" == "f2f52010" ]]; then
        echo "f2fs"
    elif [[ "$(READ_BYTES_AT "$1" "1024" "4")" == "e0f5e1e2" ]]; then
        echo "erofs"
    else
        echo "unknown"
    fi
}

IS_SPARSE_IMAGE()
{
    [[ "$(READ_BYTES_AT "$1" "0" "4")" == "3aff26ed" ]]
}

if [ -z "${TARGET_EXTRA_VENDOR:-}" ]; then
    exit 0
fi

IFS=':' read -r -a EXTRA_VENDOR_ENTRIES <<< "$TARGET_EXTRA_VENDOR"
VARIANT_IMGS=()
for ENTRY in "${EXTRA_VENDOR_ENTRIES[@]}"; do
    [ -z "$ENTRY" ] && continue
    if [ -f "$ENTRY" ]; then
        VARIANT_IMGS+=("$ENTRY")
    elif [ -f "$SRC_DIR/$ENTRY" ]; then
        VARIANT_IMGS+=("$SRC_DIR/$ENTRY")
    elif [ -f "$INPUT_DIR/$ENTRY" ]; then
        VARIANT_IMGS+=("$INPUT_DIR/$ENTRY")
    else
        LOGW "Extra vendor image not found, skipping: $ENTRY (place in ${INPUT_DIR//$SRC_DIR\//}/)"
    fi
done

if [ "${#VARIANT_IMGS[@]}" -eq 0 ]; then
    exit 0
fi

TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"
STOCK_VENDOR="$FW_DIR/$TARGET_FIRMWARE_PATH/vendor"
PATCHED_VENDOR="$WORK_DIR/vendor"

if [ ! -d "$STOCK_VENDOR" ] || [ ! -d "$PATCHED_VENDOR" ]; then
    LOGE "Missing base stock/patched vendor directories ($STOCK_VENDOR / $PATCHED_VENDOR)"
    exit 1
fi

STAGE_ROOT="$OUT_DIR/target/$TARGET_CODENAME/variant_vendors"
MNT_DIR="$STAGE_ROOT/mnt"

CLEANUP_MOUNT()
{
    if mountpoint -q "$MNT_DIR" 2>/dev/null; then
        sudo umount "$MNT_DIR" &>/dev/null || sudo umount -l "$MNT_DIR" &>/dev/null
    fi
}
trap 'CLEANUP_MOUNT' EXIT

LOG_STEP_IN true "Building variant vendor images"

for SRC_IMG in "${VARIANT_IMGS[@]}"; do
    IMG_NAME="$(basename "$SRC_IMG")"
    VARIANT_NAME="${IMG_NAME#vendor_}"
    VARIANT_NAME="${VARIANT_NAME%.img}"
    VARIANT_DIR="$STAGE_ROOT/$VARIANT_NAME"
    RAW_IMG="$VARIANT_DIR/raw_vendor.img"

    LOG_STEP_IN "- Processing $IMG_NAME ($VARIANT_NAME)"

    rm -rf "$VARIANT_DIR"
    mkdir -p "$VARIANT_DIR/vendor" "$MNT_DIR"

    if IS_SPARSE_IMAGE "$SRC_IMG"; then
        LOG "- Converting sparse $IMG_NAME to raw image"
        EVAL "simg2img \"$SRC_IMG\" \"$RAW_IMG\"" || exit 1
    else
        RAW_IMG="$SRC_IMG"
    fi

    IMG_FS="$(GET_IMAGE_FS "$RAW_IMG")"
    if [[ "$IMG_FS" == "unknown" ]]; then
        LOGE "Unsupported or invalid filesystem in $IMG_NAME"
        exit 1
    fi

    LOG "- Unpacking $IMG_NAME ($IMG_FS)"
    CLEANUP_MOUNT
    if [[ "$IMG_FS" == "erofs" ]]; then
        EVAL "sudo env \"PATH=$PATH\" fuse.erofs \"$RAW_IMG\" \"$MNT_DIR\"" || exit 1
    else
        EVAL "sudo mount -o ro \"$RAW_IMG\" \"$MNT_DIR\"" || exit 1
    fi

    EVAL "sudo cp -a -T \"$MNT_DIR\" \"$VARIANT_DIR/vendor\"" || exit 1
    sudo chown -hR "$(whoami):$(whoami)" "$VARIANT_DIR/vendor"
    [ -d "$VARIANT_DIR/vendor/lost+found" ] && rm -rf "$VARIANT_DIR/vendor/lost+found"

    LOG "- Generating fs_config/file_context for $IMG_NAME"
    EVAL "sudo find \"$MNT_DIR\" | sudo xargs -I \"{}\" -P \"$(nproc)\" stat -c \"%n %u %g %a capabilities=0x0\" \"{}\" > \"$VARIANT_DIR/fs_config-vendor\"" || exit 1
    EVAL "sudo find \"$MNT_DIR\" | sudo xargs -I \"{}\" -P \"$(nproc)\" sh -c 'echo \"\$1 \$(getfattr -n security.selinux --only-values -h --absolute-names \"\$1\")\"' \"sh\" \"{}\" > \"$VARIANT_DIR/file_context-vendor\"" || exit 1
    sort -o "$VARIANT_DIR/fs_config-vendor" "$VARIANT_DIR/fs_config-vendor"
    sort -o "$VARIANT_DIR/file_context-vendor" "$VARIANT_DIR/file_context-vendor"
    sed -i "s|$MNT_DIR|/vendor|g" "$VARIANT_DIR/file_context-vendor"
    sed -i -e "s|$MNT_DIR | |g" -e "s|$MNT_DIR|vendor|g" "$VARIANT_DIR/fs_config-vendor"
    sed -i -e "s|\.|\\\.|g" -e "s|\+|\\\+|g" -e "s|\[|\\\[|g" \
        -e "s|\]|\\\]|g" -e "s|\*|\\\*|g" "$VARIANT_DIR/file_context-vendor"

    CLEANUP_MOUNT
    [ "$RAW_IMG" != "$SRC_IMG" ] && rm -f "$RAW_IMG"

    LOG "- Applying vendor patches delta (preserving $VARIANT_NAME firmware & identity)"
    python3 - "$STOCK_VENDOR" "$PATCHED_VENDOR" "$VARIANT_DIR/vendor" \
        "$WORK_DIR/configs/fs_config-vendor" "$WORK_DIR/configs/file_context-vendor" \
        "$VARIANT_DIR/fs_config-vendor" "$VARIANT_DIR/file_context-vendor" <<'PYEOF' || exit 1
import hashlib, os, re, shutil, sys

stock_dir, patched_dir, var_dir, p_fsc, p_fc, v_fsc, v_fc = sys.argv[1:8]

# Files managed by the unified-firmware hack that must NOT overwrite variant stock firmware
SKIP_PREFIXES = (
    "firmware/SM-A235",
)
SKIP_EXACT = {
    "etc/init/init.a23.unify.rc",
    "firmware/ipa_fws.b01",
    "firmware/ipa_fws.elf",
    "firmware/ipa_fws.mdt",
    "firmware/wlanmdsp.mbn",
}
PROP_FILES = {"build.prop", "default.prop"}
CIL_FILES = {"etc/selinux/vendor_sepolicy.cil"}

def is_skipped(rel):
    if rel in SKIP_EXACT:
        return True
    return any(rel.startswith(p) for p in SKIP_PREFIXES)

def file_sig(path):
    if os.path.islink(path):
        return ("L", os.readlink(path))
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return ("F", h.hexdigest())

def walk_rel(root):
    items = {}
    for dp, dns, fns in os.walk(root):
        rel_dp = os.path.relpath(dp, root)
        if rel_dp == ".":
            rel_dp = ""
        for d in dns:
            p = os.path.join(dp, d)
            r = os.path.join(rel_dp, d) if rel_dp else d
            if os.path.islink(p):
                items[r] = "L"
            else:
                items[r] = "D"
        for f in fns:
            p = os.path.join(dp, f)
            r = os.path.join(rel_dp, f) if rel_dp else f
            items[r] = "L" if os.path.islink(p) else "F"
    return items

stock_items = walk_rel(stock_dir)
patched_items = walk_rel(patched_dir)

added_or_mod = set()
deleted = set()

# 1. Deletions: in stock A235F, absent in patched A235F
for rel, kind in sorted(stock_items.items(), key=lambda kv: -kv[0].count("/")):
    if is_skipped(rel):
        continue
    if rel not in patched_items:
        vp = os.path.join(var_dir, rel)
        if os.path.lexists(vp):
            if os.path.isdir(vp) and not os.path.islink(vp):
                shutil.rmtree(vp)
            else:
                os.unlink(vp)
            deleted.add(rel)

# 2. Smart merge for build.prop / default.prop
def parse_props(path):
    props = {}
    if not os.path.isfile(path):
        return props
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            s = line.strip()
            if not s or s.startswith("#") or "=" not in s:
                continue
            k, v = s.split("=", 1)
            props[k.strip()] = v
    return props

for pf in PROP_FILES:
    sp = os.path.join(stock_dir, pf)
    pp = os.path.join(patched_dir, pf)
    vp = os.path.join(var_dir, pf)
    if os.path.isfile(sp) and os.path.isfile(pp) and os.path.isfile(vp):
        s_props = parse_props(sp)
        p_props = parse_props(pp)
        changed = {k: v for k, v in p_props.items() if s_props.get(k) != v}
        removed = {k for k in s_props if k not in p_props}
        if changed or removed:
            with open(vp, "r", encoding="utf-8", errors="replace") as f:
                v_lines = f.readlines()
            out_lines = []
            seen = set()
            for line in v_lines:
                s = line.strip()
                if s and not s.startswith("#") and "=" in s:
                    k = s.split("=", 1)[0].strip()
                    if k in removed:
                        continue
                    if k in changed:
                        out_lines.append(f"{k}={changed[k]}\n")
                        seen.add(k)
                        continue
                out_lines.append(line)
            for k, v in changed.items():
                if k not in seen:
                    out_lines.append(f"{k}={v}\n")
            with open(vp, "w", encoding="utf-8") as f:
                f.writelines(out_lines)

# 3. Smart merge for vendor_sepolicy.cil (append added rules)
for cf in CIL_FILES:
    sp = os.path.join(stock_dir, cf)
    pp = os.path.join(patched_dir, cf)
    vp = os.path.join(var_dir, cf)
    if os.path.isfile(sp) and os.path.isfile(pp) and os.path.isfile(vp):
        with open(sp, "r", encoding="utf-8", errors="replace") as f:
            s_set = set(f.readlines())
        with open(pp, "r", encoding="utf-8", errors="replace") as f:
            p_lines = f.readlines()
        extra = [l for l in p_lines if l not in s_set and "mounton" not in l]
        if extra:
            with open(vp, "r", encoding="utf-8", errors="replace") as f:
                v_set = set(f.readlines())
            to_add = [l for l in extra if l not in v_set]
            if to_add:
                with open(vp, "a", encoding="utf-8") as f:
                    f.writelines(to_add)

# 4. Additions & modifications (excluding skipped, prop, cil)
for rel, kind in sorted(patched_items.items()):
    if is_skipped(rel) or rel in PROP_FILES or rel in CIL_FILES:
        continue
    pp = os.path.join(patched_dir, rel)
    sp = os.path.join(stock_dir, rel)
    vp = os.path.join(var_dir, rel)
    if kind == "D":
        if rel not in stock_items:
            os.makedirs(vp, exist_ok=True)
            added_or_mod.add(rel)
    else:
        need_copy = False
        if rel not in stock_items or stock_items[rel] != kind:
            need_copy = True
        elif file_sig(pp) != file_sig(sp):
            need_copy = True
        if need_copy:
            os.makedirs(os.path.dirname(vp), exist_ok=True)
            if os.path.lexists(vp):
                if os.path.isdir(vp) and not os.path.islink(vp):
                    shutil.rmtree(vp)
                else:
                    os.unlink(vp)
            if os.path.islink(pp):
                os.symlink(os.readlink(pp), vp)
            else:
                shutil.copy2(pp, vp)
            added_or_mod.add(rel)

# 5. Update fs_config-vendor & file_context-vendor
def load_kv(path):
    d = {}
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            s = line.rstrip("\r\n")
            if not s:
                continue
            key = s.split(" ", 1)[0]
            d[key] = s
    return d

def esc_fc(rel):
    p = "/vendor/" + rel
    for ch in (".", "+", "[", "]", "*"):
        p = p.replace(ch, "\\" + ch)
    return p

pfsc = load_kv(p_fsc)
pfc = load_kv(p_fc)
vfsc = load_kv(v_fsc)
vfc = load_kv(v_fc)

for rel in deleted:
    vfsc.pop("vendor/" + rel, None)
    vfc.pop(esc_fc(rel), None)

for rel in added_or_mod:
    k_fsc = "vendor/" + rel
    k_fc = esc_fc(rel)
    if k_fsc in pfsc:
        vfsc[k_fsc] = pfsc[k_fsc]
    if k_fc in pfc:
        vfc[k_fc] = pfc[k_fc]

with open(v_fsc, "w", encoding="utf-8") as f:
    for k in sorted(vfsc.keys()):
        f.write(vfsc[k] + "\n")

with open(v_fc, "w", encoding="utf-8") as f:
    for k in sorted(vfc.keys()):
        f.write(vfc[k] + "\n")

print(f"  Applied delta: +{len(added_or_mod)} added/modified, -{len(deleted)} deleted")
PYEOF

    LOG "- Building $OUT_DIR/$IMG_NAME ($TARGET_OS_FILE_SYSTEM_TYPE)"
    "$SRC_DIR/scripts/build_fs_image.sh" "$TARGET_OS_FILE_SYSTEM_TYPE" \
        -f $SPARSE_FLAG -o "$OUT_DIR/$IMG_NAME" -p vendor \
        "$VARIANT_DIR/vendor" "$VARIANT_DIR/file_context-vendor" "$VARIANT_DIR/fs_config-vendor" || exit 1

    rm -rf "$VARIANT_DIR"
    LOG_STEP_OUT
done

rm -rf "$STAGE_ROOT"
LOG_STEP_OUT
exit 0
# ]
