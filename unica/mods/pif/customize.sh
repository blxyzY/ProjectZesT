# One UI 8.5+ ships framework classes3.dex near the 65,535 method-reference
# limit. Keep headroom when the old keybox mod is disabled.
if [ "$SOURCE_PLATFORM_SDK_VERSION" -ge 36 ]; then
    DECODE_APK "system" "system/framework/framework.jar"
    if [ -f "$APKTOOL_DIR/system/framework/framework.jar/smali_classes3/android/os/BaseBundle.smali" ]; then
        LOG "- Rebalancing framework multidex for PIF/TEE hooks"
        EVAL "mkdir -p \"$APKTOOL_DIR/system/framework/framework.jar/smali_classes6/android/os\""
        EVAL "mv \"$APKTOOL_DIR/system/framework/framework.jar/smali_classes3/android/os/BaseBundle.smali\" \"$APKTOOL_DIR/system/framework/framework.jar/smali_classes6/android/os/BaseBundle.smali\""
    fi
fi

APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/framework.jar/0001-Introduce-PlayIntegrityHooks.patch"
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/framework.jar/0002-Spoof-PIF-system-properties.patch"
# SDK 37 child startup hook. It only touches the system framework, so it is
# not tied to the target SoC; other source SDKs keep the existing implementation.
if [[ "$SOURCE_PLATFORM_SDK_VERSION" == "37" ]]; then
    DECODE_APK "system" "system/framework/framework.jar"
    if LC_ALL=C patch -p1 -d "$APKTOOL_DIR/system/framework/framework.jar" -N --forward -l --dry-run -s \
            < "$MODPATH/framework.jar/0003-Initialize-native-PIF-in-app-child.patch" &> /dev/null; then
        python3 "$MODPATH/native/build_native.py" --check || {
            ABORT "PIF native payload is stale; run $MODPATH/native/build_native.py" || return 1
        }
        ADD_TO_WORK_DIR "$MODPATH/native/payload" "system" "system/lib64/libunica_pif.so" 0 0 644 "u:object_r:system_lib_file:s0"
        ADD_TO_WORK_DIR "$MODPATH/native/payload" "system" "system/lib/libunica_pif.so" 0 0 644 "u:object_r:system_lib_file:s0"
        APPLY_PATCH "system" "system/framework/framework.jar" \
            "$MODPATH/framework.jar/0003-Initialize-native-PIF-in-app-child.patch"
    else
        LOGW "Skipping native PIF hook: framework.jar does not match on $TARGET_CODENAME"
    fi
fi
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;' \
    'return-object p0' \
    '    invoke-static {p1}, Lio/mesalabs/unica/PlayIntegrityHooks;->setProps(Landroid/content/Context;)V\n\n    return-object p0' \
    > /dev/null
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
    'return-object p0' \
    '    invoke-static {p3}, Lio/mesalabs/unica/PlayIntegrityHooks;->setProps(Landroid/content/Context;)V\n\n    return-object p0' \
    > /dev/null
APPLY_PATCH "system" "system/framework/services.jar" \
    "$MODPATH/services.jar/0001-Introduce-PlayIntegrityHooks.patch"

# The native ROM TEE Simulator backend supplies the compatibility API later in module order.
if ! compgen -G "$APKTOOL_DIR/system/framework/framework.jar/smali_classes*/io/mesalabs/unica/KeyboxImitationHooks.smali" > /dev/null && \
    { [ ! -f "$SRC_DIR/unica/mods/tee-simulator/module.prop" ] || \
      [ -f "$SRC_DIR/unica/mods/tee-simulator/disable" ] || \
      [[ ! "$TARGET_CODENAME" =~ ^(dm1q|dm2q|dm3q|b5q|q5q|x1q|y2q|z3q|a23)$ || "$SOURCE_PLATFORM_SDK_VERSION" != "37" ]]; }; then
    SMALI_PATCH "system" "system/framework/framework.jar" \
        "smali_classes7/io/mesalabs/unica/PlayIntegrityHooks.smali" "return" \
        'shouldBlockKeyAttestation()Z' 'true'
fi
