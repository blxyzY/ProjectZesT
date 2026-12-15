#!/usr/bin/env bash
#
# Single-APK/JAR full decode + patch + rebuild tool for ProjectZesT / UN1CA
# Decodes any single stock APK/JAR, applies all matching patches & mods in exact
# make_rom.sh order, and rebuilds/signs only that APK/JAR.
#

set -e

source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1
source "$SRC_DIR/scripts/utils/module_utils.sh" || exit 1

SINGLE_APK_TMP_CLEANUPS=()

if ! declare -F REGISTER_TMP_CLEANUP >/dev/null 2>&1; then
    REGISTER_TMP_CLEANUP()
    {
        if [ -n "${1:-}" ]; then
            SINGLE_APK_TMP_CLEANUPS+=("$1")
        fi
    }
fi

_CLEANUP_REGISTERED_TMP()
{
    local p
    for p in "${SINGLE_APK_TMP_CLEANUPS[@]}"; do
        if [ -e "$p" ]; then
            rm -rf "$p"
        fi
    done
}
trap _CLEANUP_REGISTERED_TMP EXIT

PRINT_USAGE()
{
    cat << 'EOF'
Usage:
  source ./buildenv.sh <target>
  ./scripts/build_single_apk.sh <apk_or_jar_name | <partition> <relative_path>> [--out <dir>] [--keep-decoded]

Examples:
  ./scripts/build_single_apk.sh SecSettings
  ./scripts/build_single_apk.sh AODService_v80 --out ~/Downloads/ZestFixedBugs
  ./scripts/build_single_apk.sh DressRoom --out ~/Downloads/ZestFixedBugs
  ./scripts/build_single_apk.sh services --out ~/Downloads/ZestFixedBugs
  ./scripts/build_single_apk.sh system system/priv-app/SecSettings/SecSettings.apk
EOF
}

if [ "$#" -lt 1 ]; then
    PRINT_USAGE
    exit 0
fi

if [ -z "${SOURCE_FIRMWARE:-}" ] || [ -z "${FW_DIR:-}" ] || [ -z "${WORK_DIR:-}" ]; then
    LOGE "Build environment not initialized. Run: source ./buildenv.sh <target>"
    exit 1
fi

TARGET_PARTITION=""
TARGET_FILE=""
OUT_COPY_DIR=""
KEEP_DECODED=false
POS_ARGS=()

while [ "$#" -gt 0 ]; do
    case "$1" in
        -h|--help)
            PRINT_USAGE
            exit 0
            ;;
        --out)
            if [ "$#" -lt 2 ]; then
                LOGE "Option --out requires a directory argument."
                exit 1
            fi
            OUT_COPY_DIR="$2"
            shift 2
            ;;
        --out=*)
            OUT_COPY_DIR="${1#--out=}"
            shift
            ;;
        --keep-decoded)
            KEEP_DECODED=true
            shift
            ;;
        -*)
            LOGE "Unknown option: $1"
            exit 1
            ;;
        *)
            POS_ARGS+=("$1")
            shift
            ;;
    esac
done

if [ -n "$OUT_COPY_DIR" ]; then
    OUT_COPY_DIR="${OUT_COPY_DIR/#\~/$HOME}"
fi

_AUTO_DETECT_TARGET()
{
    local query="$1"
    local fw_model
    fw_model="$(cut -d "/" -f 1 <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 <<< "$SOURCE_FIRMWARE")"
    local base="$FW_DIR/$fw_model"

    if [ ! -d "$base" ]; then
        LOGE "FW_DIR not found ($base). Run extract_fw.sh first."
        exit 1
    fi

    local matches=()
    mapfile -t matches < <(
        find "$base" -type f \( -name "$query" -o -name "${query}.apk" -o -name "${query}.jar" \) \
            | sort
    )

    if [ "${#matches[@]}" -eq 0 ]; then
        mapfile -t matches < <(
            find "$base" -type f \( -iname "$query" -o -iname "${query}.apk" -o -iname "${query}.jar" \) \
                | sort
        )
    fi

    if [ "${#matches[@]}" -eq 0 ]; then
        LOGE "APK/JAR '$query' not found in $base"
        exit 1
    fi

    if [ "${#matches[@]}" -gt 1 ]; then
        LOGE "Multiple matches found for '$query'. Specify <partition> <relative_path>:"
        local m
        for m in "${matches[@]}"; do
            LOGE "  - ${m#"$base"/}"
        done
        exit 1
    fi

    local rel="${matches[0]#"$base"/}"
    case "$rel" in
        system/system/system_ext/*)
            TARGET_PARTITION="system_ext"
            TARGET_FILE="${rel#system/system/system_ext/}"
            ;;
        system/system/*)
            TARGET_PARTITION="system"
            TARGET_FILE="system/${rel#system/system/}"
            ;;
        *)
            TARGET_PARTITION="${rel%%/*}"
            TARGET_FILE="${rel#*/}"
            ;;
    esac
}

if [ "${#POS_ARGS[@]}" -eq 1 ]; then
    case "${POS_ARGS[0]}" in
        SDHMS)
            _AUTO_DETECT_TARGET "SamsungDeviceHealthManagerService.apk"
            ;;
        TouchWizHome)
            _AUTO_DETECT_TARGET "TouchWizHome_2017.apk"
            ;;
        *)
            _AUTO_DETECT_TARGET "${POS_ARGS[0]}"
            ;;
    esac
elif [ "${#POS_ARGS[@]}" -eq 2 ]; then
    TARGET_PARTITION="${POS_ARGS[0]}"
    TARGET_FILE="${POS_ARGS[1]}"
else
    PRINT_USAGE
    exit 1
fi

while [[ "${TARGET_FILE:0:1}" == "/" ]]; do
    TARGET_FILE="${TARGET_FILE:1}"
done

_NORM_REL()
{
    local p="$1"
    local f="$2"
    while [[ "${f:0:1}" == "/" ]]; do
        f="${f:1}"
    done
    if [ "$p" = "system" ] || [ "$p" = "system_ext" ]; then
        f="${f#"$p"/}"
    fi
    echo "$p/$f"
}

TARGET_NORM="$(_NORM_REL "$TARGET_PARTITION" "$TARGET_FILE")"
TARGET_BASENAME="$(basename "$TARGET_FILE")"
TARGET_STEM="${TARGET_BASENAME%.*}"

_RESOLVE_WORK_FILE()
{
    local p="$1"
    local f="$2"
    if [ "$p" = "system" ]; then
        echo "$WORK_DIR/system/system/${f#system/}"
    elif [ "$p" = "system_ext" ] && [ "${TARGET_HAS_SYSTEM_EXT:-false}" != "true" ]; then
        echo "$WORK_DIR/system/system/system_ext/${f#system_ext/}"
    else
        echo "$WORK_DIR/$p/$f"
    fi
}

_RESOLVE_FW_FILE()
{
    local p="$1"
    local f="$2"
    local fw_model
    fw_model="$(cut -d "/" -f 1 <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 <<< "$SOURCE_FIRMWARE")"
    local base="$FW_DIR/$fw_model"
    if [ "$p" = "system" ]; then
        echo "$base/system/system/${f#system/}"
    elif [ "$p" = "system_ext" ] && [ -f "$base/system/system/system_ext/${f#system_ext/}" ]; then
        echo "$base/system/system/system_ext/${f#system_ext/}"
    elif [ -f "$base/$p/$f" ]; then
        echo "$base/$p/$f"
    else
        echo ""
    fi
}

WORK_TARGET_FILE="$(_RESOLVE_WORK_FILE "$TARGET_PARTITION" "$TARGET_FILE")"
FW_TARGET_FILE="$(_RESOLVE_FW_FILE "$TARGET_PARTITION" "$TARGET_FILE")"

if [ -z "$FW_TARGET_FILE" ] || [ ! -f "$FW_TARGET_FILE" ]; then
    LOGE "Stock source file not found in FW_DIR for $TARGET_PARTITION/$TARGET_FILE"
    exit 1
fi

# Auto-initialize minimal WORK_DIR from FW_DIR if make_rom.sh hasn't been run yet
if [ ! -f "$WORK_DIR/system/system/framework/framework-res.apk" ] || \
   [ ! -d "$WORK_DIR/system/system/etc/selinux" ] || \
   [ ! -d "$WORK_DIR/system/system/etc/init" ]; then
    LOG "- Initializing minimal WORK_DIR from FW_DIR"
    mkdir -p "$WORK_DIR/system/system/framework" \
             "$WORK_DIR/system/system/etc/init" \
             "$WORK_DIR/system/system/etc/sysconfig"
    FW_MODEL="$(cut -d "/" -f 1 <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 <<< "$SOURCE_FIRMWARE")"
    FW_BASE="$FW_DIR/$FW_MODEL"
    [ -f "$FW_BASE/system/system/framework/framework-res.apk" ] && \
        cp -a "$FW_BASE/system/system/framework/framework-res.apk" "$WORK_DIR/system/system/framework/"
    [ -f "$FW_BASE/system/system/build.prop" ] && \
        cp -a "$FW_BASE/system/system/build.prop" "$WORK_DIR/system/system/"
    [ -f "$FW_BASE/system/system/etc/floating_feature.xml" ] && \
        cp -a "$FW_BASE/system/system/etc/floating_feature.xml" "$WORK_DIR/system/system/etc/"
    [ -d "$FW_BASE/system/system/etc/selinux" ] && \
        cp -a "$FW_BASE/system/system/etc/selinux" "$WORK_DIR/system/system/etc/"
    [ -d "$FW_BASE/system/system/etc/sysconfig" ] && \
        cp -a "$FW_BASE/system/system/etc/sysconfig" "$WORK_DIR/system/system/etc/"
fi

LOG_STEP_IN true "Single-APK Build: $TARGET_NORM"

ORIG_APKTOOL_DIR="$APKTOOL_DIR"
export APKTOOL_DIR="$OUT_DIR/single_apk_work"
rm -rf "$APKTOOL_DIR"
mkdir -p "$APKTOOL_DIR"

LOG "- Restoring clean stock $TARGET_BASENAME from FW_DIR"
mkdir -p "$(dirname "$WORK_TARGET_FILE")"
cp -a "$FW_TARGET_FILE" "$WORK_TARGET_FILE"

LOG "- Decoding $TARGET_BASENAME"
"$SRC_DIR/scripts/apktool.sh" d "$TARGET_PARTITION" "$TARGET_FILE"

eval "$(declare -f APPLY_PATCH | sed '1s/APPLY_PATCH/_REAL_APPLY_PATCH/')"
eval "$(declare -f DECODE_APK | sed '1s/DECODE_APK/_REAL_DECODE_APK/')"
eval "$(declare -f SMALI_PATCH | sed '1s/SMALI_PATCH/_REAL_SMALI_PATCH/')"
eval "$(declare -f ADD_TO_WORK_DIR | sed '1s/ADD_TO_WORK_DIR/_REAL_ADD_TO_WORK_DIR/')"
eval "$(declare -f DOWNLOAD_FILE | sed '1s/DOWNLOAD_FILE/_REAL_DOWNLOAD_FILE/')"
eval "$(declare -f EVAL | sed '1s/EVAL/_REAL_EVAL/')"
eval "$(declare -f ABORT | sed '1s/ABORT/_REAL_ABORT/')"

_IS_TARGET()
{
    local norm
    norm="$(_NORM_REL "$1" "$2")"
    [ "$norm" = "$TARGET_NORM" ]
}

_ARGS_REF_OTHER_APK()
{
    local a
    for a in "$@"; do
        if [[ "$a" == *"$APKTOOL_DIR/"* ]] && [[ "$a" != *"$TARGET_BASENAME"* ]]; then
            return 0
        fi
    done
    return 1
}

_ARGS_REF_TARGET_APK()
{
    local a
    for a in "$@"; do
        if [[ "$a" == *"$APKTOOL_DIR/"* ]] && [[ "$a" == *"$TARGET_BASENAME"* ]]; then
            return 0
        fi
    done
    return 1
}

_MARK_NON_TARGET() { touch "$APKTOOL_DIR/.last_non_target"; }
_CLEAR_NON_TARGET() { rm -f "$APKTOOL_DIR/.last_non_target"; }

_RUN_CUSTOMIZE_SCRIPT()
{
    local script_path="$1"
    local before_hash after_hash
    before_hash="$(sha256sum "$WORK_TARGET_FILE" 2>/dev/null | awk '{print $1}')"

    (
        set +e
        _CLEAR_NON_TARGET

        DECODE_APK()
        {
            if _IS_TARGET "$1" "$2"; then
                _CLEAR_NON_TARGET
                _REAL_DECODE_APK "$@" || exit 1
            else
                _MARK_NON_TARGET
                return 0
            fi
        }

        APPLY_PATCH()
        {
            if _IS_TARGET "$1" "$2"; then
                _CLEAR_NON_TARGET
                _REAL_APPLY_PATCH "$@" || exit 1
                echo "patch" >> "$APKTOOL_DIR/.applied_ops"
            else
                _MARK_NON_TARGET
                return 0
            fi
        }

        SMALI_PATCH()
        {
            if _IS_TARGET "$1" "$2"; then
                _CLEAR_NON_TARGET
                _REAL_SMALI_PATCH "$@" || exit 1
                echo "smali_patch" >> "$APKTOOL_DIR/.applied_ops"
            else
                _MARK_NON_TARGET
                return 0
            fi
        }

        ADD_TO_WORK_DIR()
        {
            if [ "$#" -ge 3 ] && _IS_TARGET "$2" "$3"; then
                _CLEAR_NON_TARGET
                _REAL_ADD_TO_WORK_DIR "$@" || exit 1
                _REAL_DECODE_APK "$2" "$3" || exit 1
                echo "replace" >> "$APKTOOL_DIR/.applied_ops"
            fi
            return 0
        }

        ABORT()
        {
            if [ -f "$APKTOOL_DIR/.last_non_target" ]; then
                return 0
            fi
            if [[ "$*" == *"Codec2"* ]]; then
                return 0
            fi
            _REAL_ABORT "$@"
            exit 1
        }

        DELETE_FROM_WORK_DIR() { return 0; }
        SET_PROP() { return 0; }
        SET_PROP_IF_DIFF() { return 0; }
        SET_FLOATING_FEATURE_CONFIG() { return 0; }
        SET_METADATA() { return 0; }
        DOWNLOAD_FILE() { return 0; }
        HEX_PATCH() { return 0; }

        EVAL()
        {
            local cmd="$1"
            if [[ "$cmd" == *"$APKTOOL_DIR/"* ]] && [[ "$cmd" != *"$TARGET_BASENAME"* ]]; then
                _MARK_NON_TARGET
                return 0
            fi
            if [[ "$cmd" == *"$WORK_DIR/"* ]] && [[ "$cmd" != *"$TARGET_BASENAME"* ]]; then
                return 0
            fi
            if [[ "$cmd" == *"unpack_bootimg"* || "$cmd" == *"boot.img"* || "$cmd" == *"/out/kernel"* ]]; then
                return 0
            fi
            if [[ "$cmd" == *"$APKTOOL_DIR/"* ]] && [[ "$cmd" == *"$TARGET_BASENAME"* ]]; then
                _CLEAR_NON_TARGET
            fi
            _REAL_EVAL "$cmd" || exit 1
        }

        find()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            if _ARGS_REF_TARGET_APK "$@"; then
                _CLEAR_NON_TARGET
            fi
            command find "$@"
        }

        grep()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 1
            fi
            if _ARGS_REF_TARGET_APK "$@"; then
                _CLEAR_NON_TARGET
            fi
            command grep "$@"
        }

        awk()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            command awk "$@"
        }

        sed()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            command sed "$@"
        }

        python3()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            if _ARGS_REF_TARGET_APK "$@"; then
                _CLEAR_NON_TARGET
            fi
            command python3 "$@"
        }

        python()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            if _ARGS_REF_TARGET_APK "$@"; then
                _CLEAR_NON_TARGET
            fi
            command python "$@"
        }

        cp()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            command cp "$@"
        }

        mv()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            command mv "$@"
        }

        rm()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            command rm "$@"
        }

        mkdir()
        {
            if _ARGS_REF_OTHER_APK "$@"; then
                _MARK_NON_TARGET
                return 0
            fi
            command mkdir "$@"
        }

        . "$script_path"
        exit 0
    )

    after_hash="$(sha256sum "$WORK_TARGET_FILE" 2>/dev/null | awk '{print $1}')"
    if [ -n "$before_hash" ] && [ -n "$after_hash" ] && [ "$before_hash" != "$after_hash" ]; then
        LOG "- Re-decoding updated $TARGET_BASENAME after module file replacement"
        _REAL_DECODE_APK "$TARGET_PARTITION" "$TARGET_FILE"
        echo "replace" >> "$APKTOOL_DIR/.applied_ops"
    fi
}

_APPLY_SMALI_FOR_TARGET()
{
    local PATCHES_PATH="$1"
    local TARGET="$2"
    local PARTITION
    PARTITION="$(cut -d "/" -f 1 -s <<< "$TARGET")"
    IS_VALID_PARTITION_NAME "$PARTITION" || return 0
    local FILE="$TARGET"
    if [[ "$PARTITION" != "system" ]]; then
        FILE="$(cut -d "/" -f 2- -s <<< "$FILE")"
    fi
    _IS_TARGET "$PARTITION" "$FILE" || return 0

    while IFS= read -r p; do
        [ -n "$p" ] || continue
        _REAL_APPLY_PATCH "$PARTITION" "$FILE" "$p"
        echo "patch" >> "$APKTOOL_DIR/.applied_ops"
    done < <(find "$PATCHES_PATH/$TARGET" -type f -name "*.patch" | sort -n)
}

_PROCESS_MODULE_ROOT()
{
    local ROOT_DIR="$1"
    [ -d "$ROOT_DIR" ] || return 0

    while IFS= read -r MODPATH; do
        [ -d "$MODPATH" ] || continue
        if [ -d "$MODPATH/$TARGET_OS_SINGLE_SYSTEM_IMAGE" ]; then
            MODPATH="$MODPATH/$TARGET_OS_SINGLE_SYSTEM_IMAGE"
        fi
        [ -f "$MODPATH/module.prop" ] || continue
        [ -f "$MODPATH/disable" ] && continue

        local HAS_MATCH=false
        if find "$MODPATH" -maxdepth 2 -type f \( -name "*.sh" -o -name "module.prop" \) \
            -exec grep -qiE "(^|[^[:alnum:]_])${TARGET_STEM}\.(apk|jar)([^[:alnum:]_]|$)" {} + 2>/dev/null; then
            HAS_MATCH=true
        fi
        if [ -d "$MODPATH/smali" ] && find "$MODPATH/smali" -type d -name "$TARGET_BASENAME" 2>/dev/null | grep -q .; then
            HAS_MATCH=true
        fi
        $HAS_MATCH || continue

        local MODNAME
        MODNAME="$(grep "^name=" "$MODPATH/module.prop" | sed "s/name=//")"
        LOG_STEP_IN "- Applying module \"$MODNAME\" to $TARGET_BASENAME"

        if [ -f "$MODPATH/customize.sh" ]; then
            _RUN_CUSTOMIZE_SCRIPT "$MODPATH/customize.sh"
        fi

        if [ -d "$MODPATH/smali" ]; then
            while IFS= read -r f; do
                [ -n "$f" ] || continue
                _APPLY_SMALI_FOR_TARGET "$MODPATH/smali" "$f"
            done < <(find "$MODPATH/smali" -type d -name "$TARGET_BASENAME" | sed "s|$MODPATH/smali/||")
        fi

        LOG_STEP_OUT
    done < <(find "$ROOT_DIR" -mindepth 1 -maxdepth 1 -type d | LC_ALL=C sort)
}

_PROCESS_MODULE_ROOT "$SRC_DIR/platform/$TARGET_PLATFORM/patches"
_PROCESS_MODULE_ROOT "$SRC_DIR/target/$TARGET_CODENAME/patches"
_PROCESS_MODULE_ROOT "$SRC_DIR/unica/patches"
_PROCESS_MODULE_ROOT "$SRC_DIR/unica/mods"

APPLIED_PATCHES=0
APPLIED_SMALI=0
APPLIED_REPLACES=0
if [ -f "$APKTOOL_DIR/.applied_ops" ]; then
    APPLIED_PATCHES="$(grep -c '^patch$' "$APKTOOL_DIR/.applied_ops" || true)"
    APPLIED_SMALI="$(grep -c '^smali_patch$' "$APKTOOL_DIR/.applied_ops" || true)"
    APPLIED_REPLACES="$(grep -c '^replace$' "$APKTOOL_DIR/.applied_ops" || true)"
fi
LOG "- Summary for $TARGET_BASENAME: ${APPLIED_REPLACES} file replacement(s), ${APPLIED_PATCHES} .patch file(s), ${APPLIED_SMALI} SMALI_PATCH op(s) applied"

LOG "- Rebuilding $TARGET_BASENAME"
"$SRC_DIR/scripts/apktool.sh" b "$TARGET_PARTITION" "$TARGET_FILE"

if [ -n "$OUT_COPY_DIR" ]; then
    local_rel="${TARGET_FILE#system/}"
    local_rel="${local_rel#system_ext/}"
    if [ "$TARGET_PARTITION" = "system_ext" ]; then
        dest="$OUT_COPY_DIR/system/system_ext/$local_rel"
    else
        dest="$OUT_COPY_DIR/$TARGET_PARTITION/$local_rel"
    fi
    mkdir -p "$(dirname "$dest")"
    cp -a "$WORK_TARGET_FILE" "$dest"
    LOG "- Copied output to $dest"
fi

if ! $KEEP_DECODED; then
    rm -rf "$APKTOOL_DIR"
fi

export APKTOOL_DIR="$ORIG_APKTOOL_DIR"

LOG_STEP_OUT
LOG "Done! Output ready at: $WORK_TARGET_FILE"
