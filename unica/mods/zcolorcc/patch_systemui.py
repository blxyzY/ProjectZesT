#!/usr/bin/env python3
import glob
import os
import re
import sys


def parse_params(desc):
    """Parse JNI parameter list '(...)' into list of type descriptors."""
    inner = desc[desc.index("(") + 1 : desc.index(")")]
    ret = desc[desc.index(")") + 1 :]
    params = []
    i = 0
    while i < len(inner):
        if inner[i] in "ZBCSIFJD":
            params.append(inner[i])
            i += 1
        elif inner[i] == "L":
            j = inner.index(";", i)
            params.append(inner[i : j + 1])
            i = j + 1
        elif inner[i] == "[":
            j = i
            while inner[j] == "[":
                j += 1
            if inner[j] == "L":
                k = inner.index(";", j)
                params.append(inner[i : k + 1])
                i = k + 1
            else:
                params.append(inner[i : j + 1])
                i = j + 1
        else:
            raise ValueError(f"Unexpected char in descriptor: {desc}")
    return params, ret


def find_smali(sysui_dir, rel_path):
    matches = glob.glob(os.path.join(sysui_dir, "smali*", rel_path))
    return matches[0] if matches else None


def inject_ctor_hook(path, helper_name):
    txt = open(path, "r", encoding="utf-8").read()
    marker = f"Ldev/colorcc/NativeBridge;->{helper_name}(Ljava/lang/Object;)V"
    if marker in txt:
        return True
    # Inject right before every return-void inside every <init> method
    out = []
    in_init = False
    injected = 0
    for line in txt.splitlines(True):
        if line.startswith(".method ") and " <init>(" in line:
            in_init = True
        elif line.startswith(".end method"):
            in_init = False
        if in_init and line.strip() == "return-void":
            out.append(f"    invoke-static/range {{p0 .. p0}}, {marker}\n\n")
            injected += 1
        out.append(line)
    if injected > 0:
        with open(path, "w", encoding="utf-8") as f:
            f.writelines(out)
        return True
    return False


def box_arg_lines(ptype, preg, idx_reg, arr_reg, tmp_reg):
    lines = []
    if ptype == "Z":
        lines.append(f"    invoke-static/range {{{preg} .. {preg}}}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;")
        lines.append(f"    move-result-object {tmp_reg}")
    elif ptype == "B":
        lines.append(f"    invoke-static/range {{{preg} .. {preg}}}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;")
        lines.append(f"    move-result-object {tmp_reg}")
    elif ptype == "S":
        lines.append(f"    invoke-static/range {{{preg} .. {preg}}}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;")
        lines.append(f"    move-result-object {tmp_reg}")
    elif ptype == "C":
        lines.append(f"    invoke-static/range {{{preg} .. {preg}}}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;")
        lines.append(f"    move-result-object {tmp_reg}")
    elif ptype == "I":
        lines.append(f"    invoke-static/range {{{preg} .. {preg}}}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;")
        lines.append(f"    move-result-object {tmp_reg}")
    elif ptype == "F":
        lines.append(f"    invoke-static/range {{{preg} .. {preg}}}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;")
        lines.append(f"    move-result-object {tmp_reg}")
    elif ptype in ("J", "D"):
        pnum = int(preg[1:])
        preg2 = f"p{pnum + 1}"
        if ptype == "J":
            lines.append(f"    invoke-static/range {{{preg} .. {preg2}}}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;")
        else:
            lines.append(f"    invoke-static/range {{{preg} .. {preg2}}}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;")
        lines.append(f"    move-result-object {tmp_reg}")
    else:
        lines.append(f"    move-object/from16 {tmp_reg}, {preg}")
    lines.append(f"    aput-object {tmp_reg}, {arr_reg}, {idx_reg}")
    return lines


def unbox_return_lines(ret_type, obj_reg):
    if ret_type == "V":
        return ["    return-void"]
    if ret_type == "Z":
        return [
            f"    if-eqz {obj_reg}, :cc_ret_z_false",
            f"    check-cast {obj_reg}, Ljava/lang/Boolean;",
            f"    invoke-virtual {{{obj_reg}}}, Ljava/lang/Boolean;->booleanValue()Z",
            f"    move-result {obj_reg}",
            f"    return {obj_reg}",
            f"    :cc_ret_z_false",
            f"    const/4 {obj_reg}, 0x0",
            f"    return {obj_reg}",
        ]
    if ret_type == "I":
        return [
            f"    if-eqz {obj_reg}, :cc_ret_i_zero",
            f"    check-cast {obj_reg}, Ljava/lang/Number;",
            f"    invoke-virtual {{{obj_reg}}}, Ljava/lang/Number;->intValue()I",
            f"    move-result {obj_reg}",
            f"    return {obj_reg}",
            f"    :cc_ret_i_zero",
            f"    const/4 {obj_reg}, 0x0",
            f"    return {obj_reg}",
        ]
    if ret_type == "F":
        return [
            f"    if-eqz {obj_reg}, :cc_ret_f_zero",
            f"    check-cast {obj_reg}, Ljava/lang/Number;",
            f"    invoke-virtual {{{obj_reg}}}, Ljava/lang/Number;->floatValue()F",
            f"    move-result {obj_reg}",
            f"    return {obj_reg}",
            f"    :cc_ret_f_zero",
            f"    const/4 {obj_reg}, 0x0",
            f"    return {obj_reg}",
        ]
    return [
        f"    check-cast {obj_reg}, {ret_type}",
        f"    return-object {obj_reg}",
    ]


def wrap_method(path, method_name, hook_id, has_before, has_after, can_set_result, exact_desc=None):
    txt = open(path, "r", encoding="utf-8").read()
    cls_m = re.search(r"^\.class [^\n]*(L[^;\s]+;)", txt, re.M)
    if not cls_m:
        return False
    cls_desc = cls_m.group(1)

    orig_name = f"colorccOrig_{method_name}"
    if orig_name in txt:
        return True

    # Find matching method header
    pat = re.compile(
        rf"^(\.method ([^\n]*?)\b({re.escape(method_name)})(\([^\n]+))$",
        re.M,
    )
    matches = [m for m in pat.finditer(txt) if (exact_desc is None or m.group(4) == exact_desc)]
    if not matches:
        return False

    # Wrap all matching overloads (usually 1)
    new_txt = txt
    wrapped = 0
    for idx, m in enumerate(reversed(matches)):
        full_hdr = m.group(1)
        mods = m.group(2).strip()
        mname = m.group(3)
        desc = m.group(4)
        if "abstract" in mods or "native" in mods:
            continue
        is_static = "static" in mods.split()
        params, ret_type = parse_params(desc)
        suffix = f"_{idx}" if len(matches) > 1 else ""
        renamed = f"colorccOrig_{mname}{suffix}"
        priv_mods = "private static" if is_static else "private"
        renamed_hdr = f".method {priv_mods} {renamed}{desc}"

        # Compute parameter register slots
        p_slots = []
        p_idx = 0 if is_static else 1
        for pt in params:
            p_slots.append((pt, f"p{p_idx}"))
            p_idx += 2 if pt in ("J", "D") else 1
        total_p = p_idx  # p0..p{total_p-1}

        # Build wrapper method body
        w = [full_hdr, "    .locals 6", ""]
        # v0 = hookId, v1 = thisObj, v2 = argsArr, v3 = param, v4 = tmp/ret, v5 = tmp2
        if is_static:
            w.append("    const/4 v1, 0x0")
        else:
            w.append("    move-object/from16 v1, p0")

        # Fast-path disabled check BEFORE allocating args array
        w.append("    invoke-static {}, Ldev/colorcc/NativeBridge;->isEnabled()Z")
        w.append("    move-result v0")
        w.append("    if-nez v0, :cc_enabled")
        invoke_op = "invoke-static/range" if is_static else "invoke-direct/range"
        if total_p == 0:
            w.append(f"    invoke-static {{}}, {cls_desc}->{renamed}{desc}")
        else:
            w.append(f"    {invoke_op} {{p0 .. p{total_p - 1}}}, {cls_desc}->{renamed}{desc}")
        if ret_type == "V":
            w.append("    return-void")
        elif ret_type in ("J", "D"):
            w.append("    move-result-wide v4")
            w.append("    return-wide v4")
        elif ret_type in "ZBCSIF":
            w.append("    move-result v4")
            w.append("    return v4")
        else:
            w.append("    move-result-object v4")
            w.append("    return-object v4")

        w.append("")
        w.append("    :cc_enabled")
        # Build Object[] args if needed
        if len(params) == 0:
            w.append("    const/4 v2, 0x0")
        else:
            w.append(f"    const/16 v4, {hex(len(params))}")
            w.append("    new-array v2, v4, [Ljava/lang/Object;")
            for i, (pt, preg) in enumerate(p_slots):
                w.append(f"    const/16 v4, {hex(i)}")
                w.extend(box_arg_lines(pt, preg, "v4", "v2", "v5"))

        w.append("    const/4 v3, 0x0")
        if has_before:
            w.append(f"    const/16 v0, {hex(hook_id)}")
            w.append("    invoke-static {v0, v1, v2}, Ldev/colorcc/NativeBridge;->before(ILjava/lang/Object;[Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;")
            w.append("    move-result-object v3")
            if can_set_result:
                w.append("    if-eqz v3, :cc_call_orig")
                w.append("    iget-boolean v4, v3, Ldev/colorcc/MethodHook$Param;->returnEarly:Z")
                w.append("    if-eqz v4, :cc_call_orig")
                if ret_type != "V":
                    w.append("    iget-object v4, v3, Ldev/colorcc/MethodHook$Param;->result:Ljava/lang/Object;")
                w.extend(unbox_return_lines(ret_type, "v4"))
                w.append("    :cc_call_orig")

        # Call original method
        if total_p == 0:
            w.append(f"    invoke-static {{}}, {cls_desc}->{renamed}{desc}")
        else:
            w.append(f"    {invoke_op} {{p0 .. p{total_p - 1}}}, {cls_desc}->{renamed}{desc}")

        if ret_type == "V":
            w.append("    const/4 v4, 0x0")
        elif ret_type == "Z":
            w.append("    move-result v4")
            w.append("    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;")
            w.append("    move-result-object v4")
        elif ret_type == "I":
            w.append("    move-result v4")
            w.append("    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;")
            w.append("    move-result-object v4")
        elif ret_type == "F":
            w.append("    move-result v4")
            w.append("    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;")
            w.append("    move-result-object v4")
        else:
            w.append("    move-result-object v4")

        if has_after:
            w.append(f"    const/16 v0, {hex(hook_id)}")
            w.append("    invoke-static {v0, v3, v1, v2, v4}, Ldev/colorcc/NativeBridge;->after(ILdev/colorcc/MethodHook$Param;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;")
            w.append("    move-result-object v3")
            if can_set_result and ret_type != "V":
                w.append("    if-eqz v3, :cc_ret_orig")
                w.append("    iget-boolean v5, v3, Ldev/colorcc/MethodHook$Param;->returnEarly:Z")
                w.append("    if-eqz v5, :cc_ret_orig")
                w.append("    iget-object v4, v3, Ldev/colorcc/MethodHook$Param;->result:Ljava/lang/Object;")
                w.append("    :cc_ret_orig")

        if ret_type == "V":
            w.append("    return-void")
        else:
            # Need unique label suffix for return unboxing
            ret_lines = [l.replace(":cc_ret_", ":cc_after_ret_") for l in unbox_return_lines(ret_type, "v4")]
            w.extend(ret_lines)

        w.append(".end method")
        w.append("")
        w.append(renamed_hdr)

        wrapper_block = "\n".join(w)
        new_txt = new_txt[: m.start()] + wrapper_block + new_txt[m.end() :]
        wrapped += 1

    if wrapped > 0:
        with open(path, "w", encoding="utf-8") as f:
            f.write(new_txt)
        return True
    return False


def inject_qs_container_inflate(path):
    txt = open(path, "r", encoding="utf-8").read()
    marker = "Ldev/colorcc/NativeBridge;->onQsContainerInflated(Landroid/view/ViewGroup;)V"
    if marker in txt:
        return True
    out = []
    in_m = False
    injected = 0
    for line in txt.splitlines(True):
        if line.startswith(".method ") and " onFinishInflate()V" in line:
            in_m = True
        elif line.startswith(".end method"):
            in_m = False
        if in_m and line.strip() == "return-void":
            out.append(f"    invoke-static/range {{p0 .. p0}}, {marker}\n\n")
            injected += 1
        out.append(line)
    if injected > 0:
        with open(path, "w", encoding="utf-8") as f:
            f.writelines(out)
        return True
    return False


def main():
    if len(sys.argv) != 2:
        print("Usage: patch_systemui.py <decoded_SystemUI_dir>", file=sys.stderr)
        sys.exit(1)
    sysui = sys.argv[1]

    # 1. Constructor hooks (always capture references safely)
    ctor_hooks = [
        ("com/android/systemui/qs/QSHostAdapter.smali", "onQSHost"),
        ("com/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter.smali", "onAdapter"),
        ("com/android/systemui/shade/SecPanelSplitHelper.smali", "onSplitHelper"),
        ("com/android/systemui/samsung/quicksetting/ui/panel/QuickSettingSceneViewModel.smali", "onSceneVM"),
    ]
    for rel, helper in ctor_hooks:
        p = find_smali(sysui, rel)
        if p:
            inject_ctor_hook(p, helper)

    # 2. QSContainerImpl.onFinishInflate -> captures container & attaches Panel if enabled
    qsc = find_smali(sysui, "com/android/systemui/qs/QSContainerImpl.smali")
    if qsc:
        inject_qs_container_inflate(qsc)

    # 3. Method hooks (fast-path zero overhead when ColorCC is OFF)
    method_hooks = [
        ("com/android/systemui/qs/animator/PanelTransitionAnimator.smali", "slide", 6, False, True, False),
        ("com/android/systemui/shade/PanelSlideEventHandler.smali", "createSlideAnimatorAndRun", 7, True, False, False),
        ("com/android/systemui/qs/QSImpl.smali", "setQsExpansion", 8, True, False, False),
        ("com/android/systemui/shade/SecPanelSplitHelper.smali", "onPanelExpansionChanged", 9, True, False, False),
        ("com/android/systemui/qs/QSImpl.smali", "closeDetail", 10, True, False, False),
        ("com/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter.smali", "setLegacyDetailVisible", 10, True, False, False),
        ("com/android/systemui/back/domain/interactor/BackActionInteractor.smali", "onBackRequested", 11, True, False, True),
        ("com/android/systemui/samsung/quicksetting/ui/panel/QuickSettingSceneViewModel.smali", "setDetailVisible", 13, True, False, False),
        ("com/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter.smali", "isInNonCollapsibleArea", 14, True, False, True),
        ("com/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter.smali", "isInCollapsibleArea", 15, True, False, True),
        ("com/android/systemui/samsung/quicksetting/ui/panel/QuickSettingTileGridKt$QuickSettingTileGrid$4$1$2.smali", "emit", 16, True, False, False),
        ("com/android/systemui/shade/SecPanelSplitHelper.smali", "onIntercept", 17, True, False, True),
        ("com/android/systemui/shade/SecPanelSplitHelper.smali", "handleTouch", 17, True, False, True),
        ("com/android/systemui/blur/QSColorCurve.smali", "setFraction", 18, False, True, False),
        ("com/android/systemui/blur/domain/interactor/SecCapturedBlurBitmapGenerator.smali", "getBlurredBitmapWithEffect", 19, True, True, True),
        ("com/android/systemui/shade/NotificationPanelViewController.smali", "setOverExpansionInternal", 21, True, False, False),
        ("com/android/systemui/shade/NotificationPanelViewController.smali", "flingToHeight", 22, True, True, False),
        ("com/android/systemui/statusbar/notification/row/NotificationBackgroundView.smali", "onDraw", 23, True, False, True),
        ("com/android/systemui/statusbar/notification/row/NotificationBackgroundView.smali", "setBackground", 24, True, False, False),
        ("com/android/systemui/statusbar/notification/footer/ui/view/FooterView.smali", "updateColors$1", 25, False, True, False),
        ("com/android/systemui/statusbar/notification/footer/ui/view/FooterView.smali", "onConfigurationChanged", 25, False, True, False),
        ("com/android/systemui/statusbar/notification/footer/ui/view/FooterView.smali", "onFinishInflate", 25, False, True, False),
        ("com/android/systemui/shade/NotificationsQuickSettingsContainer.smali", "dispatchTouchEvent", 26, True, False, True),
        ("com/android/systemui/statusbar/NotificationShelfManager.smali", "updateAccessibility", 27, False, True, False),
        ("com/android/systemui/statusbar/NotificationShelfManager.smali", "updateResources", 27, False, True, False),
        ("com/android/systemui/statusbar/NotificationShelfManager.smali", "updateShelfTextArea", 27, False, True, False),
        ("com/android/systemui/statusbar/NotificationShelfManager.smali", "updateClearButton", 27, False, True, False),
        ("com/android/systemui/blur/ui/viewbinder/SecPanelWindowBlurBinder.smali", "setFraction", 28, False, True, False),
        ("com/android/systemui/blur/ui/viewbinder/SecPanelWindowBlurBinder.smali", "doBlur", 29, False, True, False),
        ("com/android/systemui/blur/domain/interactor/SecPanelWindowBlurInteractor.smali", "getSemBlurInfoBuilder", 30, True, True, False),
        ("com/android/systemui/statusbar/NotificationShadeDepthController.smali", "computeBlurAndZoomOut", 31, False, True, True),
    ]
    ok = 0
    for rel, mname, hid, hb, ha, sr in method_hooks:
        p = find_smali(sysui, rel)
        if p and wrap_method(p, mname, hid, hb, ha, sr):
            ok += 1
        else:
            print(f"WARN: skipped {rel}->{mname} (not found)")
    print(f"ColorCC: hooked {ok}/{len(method_hooks)} SystemUI methods + {len(ctor_hooks)} ctors + QSContainerImpl")


if __name__ == "__main__":
    main()
