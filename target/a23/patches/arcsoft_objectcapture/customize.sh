SKIPUNZIP=1

if [ ! -f "$MODPATH/system/system/lib64/libobjectcapture.arcsoft.so" ] || \
        [ ! -f "$MODPATH/system/system/lib64/libobjectcapture_jni.arcsoft.so" ]; then
    ABORT "arcsoft_objectcapture: missing libraries in MODPATH"
fi

# pinned: byte-identical to the SM-S901E (S22) system image files
[ "$(sha256sum "$MODPATH/system/system/lib64/libobjectcapture.arcsoft.so" | cut -d " " -f 1)" = "9d7b5d3c729715a9e00c383e5de57e80adfcd1123086173af9130f3f84dac14d" ] && \
    [ "$(sha256sum "$MODPATH/system/system/lib64/libobjectcapture_jni.arcsoft.so" | cut -d " " -f 1)" = "61ef6f30c32a12b73b89fc0417b318955da906cbc6ba059333fd37d7a7fb10b5" ] || \
    ABORT "arcsoft_objectcapture: libraries are not the S22 SM-S901E ones"

ARC_LIST="$WORK_DIR/system/system/etc/public.libraries-arcsoft.txt"
[ -f "$ARC_LIST" ] || touch "$ARC_LIST"

for ARC_LIB in libobjectcapture.arcsoft.so libobjectcapture_jni.arcsoft.so; do
    if [ -f "$WORK_DIR/system/system/lib64/$ARC_LIB" ]; then
        DELETE_FROM_WORK_DIR "system" "system/lib64/$ARC_LIB"
    fi
    sed -i "/^${ARC_LIB//./\\.}$/d" "$ARC_LIST"
    ADD_TO_WORK_DIR "$MODPATH" "system" "system/lib64/$ARC_LIB" 0 0 644 "u:object_r:system_lib_file:s0"
    echo "$ARC_LIB" >> "$ARC_LIST"
done
sed -i '/^$/d' "$ARC_LIST"

for ARC_LIB in libobjectcapture.arcsoft.so libobjectcapture_jni.arcsoft.so; do
    grep -qxF "$ARC_LIB" "$ARC_LIST" || \
        ABORT "arcsoft_objectcapture: failed to register $ARC_LIB in public.libraries-arcsoft.txt"
done
unset ARC_LIST ARC_LIB
