APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/framework.jar/0001-Introduce-PlayIntegrityHooks.patch"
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

if ! compgen -G "$APKTOOL_DIR/system/framework/framework.jar/smali*/io/mesalabs/unica/KeyboxImitationHooks.smali" > /dev/null; then
    PIF_SMALI="$(find "$APKTOOL_DIR/system/framework/framework.jar" -maxdepth 5 -path "*/io/mesalabs/unica/PlayIntegrityHooks.smali" -printf "%P\n" | head -n 1)"
    SMALI_PATCH "system" "system/framework/framework.jar" \
        "${PIF_SMALI:-smali_classes7/io/mesalabs/unica/PlayIntegrityHooks.smali}" "return" \
        'shouldBlockKeyAttestation()Z' 'true'
fi
