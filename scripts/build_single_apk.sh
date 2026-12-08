#!/usr/bin/env bash
#
# Single-APK full decode + patch + rebuild tool for ProjectZesT / UN1CA
# Decodes a single stock APK/JAR, applies all matching patches & mods in exact
# make_rom.sh order, and rebuilds/signs only that APK/JAR.
#

set -e

source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1
source "$SRC_DIR/scripts/utils/module_utils.sh" || exit 1

PRINT_USAGE()
{
    cat << 'EOF'
Usage:
  source ./buildenv.sh <target>
  ./scripts/build_single_apk.sh <shorthand | <partition> <relative_path>> [--out <dir>] [--keep-decoded]

Shorthands:
  SecSettings   -> system     system/priv-app/SecSettings/SecSettings.apk
  SystemUI      -> system_ext priv-app/SystemUI/SystemUI.apk
  TouchWizHome  -> system     system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk
  framework     -> system     system/framework/framework.jar
  services      -> system     system/framework/services.jar
  ssrm          -> system     system/framework/ssrm.jar
  knoxsdk       -> system     system/framework/knoxsdk.jar
  SDHMS         -> system     system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk

Examples:
  ./scripts/build_single_apk.sh SecSettings
  ./scripts/build_single_apk.sh SystemUI --out ~/Downloads/ZestFixedBugs
  ./scripts/build_single_apk.sh system system/priv-app/SecSettings/SecSettings.apk
EOF
}

if [ "$#" -lt 1 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    PRINT_USAGE
    exit 0
fi

TARGET_PARTITION=""
TARGET_FILE=""
OUT_COPY_DIR=""
KEEP_DECODED=false

case "$1" in
    SecSettings|SecSettings.apk)
        TARGET_PARTITION="system"
        TARGET_FILE="system/priv-app/SecSettings/SecSettings.apk"
        shift
        ;;
    SystemUI|SystemUI.apk)
        TARGET_PARTITION="system_ext"
        TARGET_FILE="priv-app/SystemUI/SystemUI.apk"
        shift
        ;;
    TouchWizHome|TouchWizHome_2017|TouchWizHome_2017.apk)
        TARGET_PARTITION="system"
        TARGET_FILE="system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk"
        shift
        ;;
    framework|framework.jar)
        TARGET_PARTITION="system"
        TARGET_FILE="system/framework/framework.jar"
        shift
        ;;
    services|services.jar)
        TARGET_PARTITION="system"
        TARGET_FILE="system/framework/services.jar"
        shift
        ;;
    ssrm|ssrm.jar)
        TARGET_PARTITION="system"
        TARGET_FILE="system/framework/ssrm.jar"
        shift
        ;;
    knoxsdk|knoxsdk.jar)
        TARGET_PARTITION="system"
        TARGET_FILE="system/framework/knoxsdk.jar"
        shift
        ;;
    SDHMS|SamsungDeviceHealthManagerService|SamsungDeviceHealthManagerService.apk)
        TARGET_PARTITION="system"
        TARGET_FILE="system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk"
        shift
        ;;
    *)
        if [ "$#" -lt 2 ]; then
            LOGE "Unknown shorthand '$1'. Pass <partition> <relative_path> or see --help."
            exit 1
        fi
        TARGET_PARTITION="$1"
        TARGET_FILE="$2"
        shift 2
        ;;
esac

while [ "$#" -gt 0 ]; do
    case "$1" in
        --out)
            OUT_COPY_DIR="$2"
            shift 2
            ;;
        --keep-decoded)
            KEEP_DECODED=true
            shift
            ;;
        *)
            LOGE "Unknown option: $1"
            exit 1
            ;;
    esac
done

while [[ "${TARGET_FILE:0:1}" == "/" ]]; do
    TARGET_FILE="${TARGET_FILE:1}"
done

# Normalize relative path inside APKTOOL_DIR (same rule as apktool.sh & module_utils.sh)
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

# Resolve actual file path inside WORK_DIR and FW_DIR
_RESOLVE_WORK_FILE()
{
    local p="$1"
    local f="$2"
    if [ "$p" = "system" ]; then
        echo "$WORK_DIR/system/system/${f#system/}"
    elif [ "$p" = "system_ext" ] && [ -d "$WORK_DIR/system/system/system_ext" ]; then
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

if [ ! -d "$WORK_DIR/system/system" ]; then
    LOGE "WORK_DIR is not initialized ($WORK_DIR). Run make_rom.sh once or extract firmware first."
    exit 1
fi

LOG_STEP_IN true "Single-APK Build: $TARGET_NORM"

# Isolate APKTOOL_DIR so no other decoded APKs are touched or interfere
ORIG_APKTOOL_DIR="$APKTOOL_DIR"
export APKTOOL_DIR="$OUT_DIR/single_apk_work"
rm -rf "$APKTOOL_DIR"
mkdir -p "$APKTOOL_DIR"

# Restore clean stock copy of ONLY this APK/JAR into WORK_DIR
LOG "- Restoring clean stock $TARGET_BASENAME from FW_DIR"
mkdir -p "$(dirname "$WORK_TARGET_FILE")"
cp -a "$FW_TARGET_FILE" "$WORK_TARGET_FILE"

# Decode ONLY this APK/JAR
LOG "- Decoding $TARGET_BASENAME"
"$SRC_DIR/scripts/apktool.sh" d "$TARGET_PARTITION" "$TARGET_FILE"

# Save real helpers before overriding with single-APK filtered versions
eval "$(declare -f APPLY_PATCH | sed '1s/APPLY_PATCH/_REAL_APPLY_PATCH/')"
eval "$(declare -f DECODE_APK | sed '1s/DECODE_APK/_REAL_DECODE_APK/')"
eval "$(declare -f SMALI_PATCH | sed '1s/SMALI_PATCH/_REAL_SMALI_PATCH/')"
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

        ABORT()
        {
            if [ -f "$APKTOOL_DIR/.last_non_target" ]; then
                return 0
            fi
            _REAL_ABORT "$@"
            exit 1
        }

        # Skip unrelated file/prop/binary/download mutations during single-APK mode
        ADD_TO_WORK_DIR() { return 0; }
        DELETE_FROM_WORK_DIR() { return 0; }
        SET_PROP() { return 0; }
        SET_PROP_IF_DIFF() { return 0; }
        SET_FLOATING_FEATURE_CONFIG() { return 0; }
        SET_METADATA() { return 0; }
        DOWNLOAD_FILE() { return 0; }
        HEX_PATCH() { return 0; }

        # Guard EVAL so direct cp/mkdir/rm/sed/ln into APKTOOL_DIR or WORK_DIR only runs for our target APK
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
            if [[ "$cmd" == *"$APKTOOL_DIR/"* ]] && [[ "$cmd" == *"$TARGET_BASENAME"* ]]; then
                _CLEAR_NON_TARGET
            fi
            _REAL_EVAL "$cmd" || exit 1
        }

        # Guard direct shell lookups against other (non-decoded) APKs in APKTOOL_DIR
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

        . "$script_path"
        exit 0
    )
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
        if [ -f "$MODPATH/customize.sh" ] && grep -q "$TARGET_BASENAME" "$MODPATH/customize.sh" 2>/dev/null; then
            HAS_MATCH=true
        fi
        if [ -d "$MODPATH/smali" ] && find "$MODPATH/smali" -type d -name "$TARGET_BASENAME" 2>/dev/null | grep -q .; then
            HAS_MATCH=true
        fi
        $HAS_MATCH || continue

        local MODNAME
        MODNAME="$(grep "^name=" "$MODPATH/module.prop" | sed "s/name=//")"
        LOG_STEP_IN "- Applying module \"$MODNAME\" to $TARGET_BASENAME"

        if [ -f "$MODPATH/customize.sh" ] && grep -q "$TARGET_BASENAME" "$MODPATH/customize.sh" 2>/dev/null; then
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

# Run all 4 module roots in exact make_rom.sh order
_PROCESS_MODULE_ROOT "$SRC_DIR/platform/$TARGET_PLATFORM/patches"
_PROCESS_MODULE_ROOT "$SRC_DIR/target/$TARGET_CODENAME/patches"
_PROCESS_MODULE_ROOT "$SRC_DIR/unica/patches"
_PROCESS_MODULE_ROOT "$SRC_DIR/unica/mods"

APPLIED_PATCHES=0
APPLIED_SMALI=0
if [ -f "$APKTOOL_DIR/.applied_ops" ]; then
    APPLIED_PATCHES="$(grep -c '^patch$' "$APKTOOL_DIR/.applied_ops" || true)"
    APPLIED_SMALI="$(grep -c '^smali_patch$' "$APKTOOL_DIR/.applied_ops" || true)"
fi
LOG "- Summary for $TARGET_BASENAME: ${APPLIED_PATCHES} .patch file(s), ${APPLIED_SMALI} SMALI_PATCH op(s) applied"

# Rebuild & sign/zipalign ONLY this APK/JAR
LOG "- Rebuilding $TARGET_BASENAME"
"$SRC_DIR/scripts/apktool.sh" b "$TARGET_PARTITION" "$TARGET_FILE"

if [ -n "$OUT_COPY_DIR" ]; then
    local_rel="${TARGET_FILE#system/}"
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
