#!/usr/bin/env python3
"""Connect DynamicX 2.5.1 native SystemUI hooks into decoded SystemUI.apk."""
import pathlib
import re
import sys


def find_smali(sysui_dir: pathlib.Path, rel_path: str) -> pathlib.Path | None:
    matches = sorted(sysui_dir.glob(f"smali*/{rel_path}"))
    return matches[0] if matches else None


def inject_before_returns(text: str, method_prefix: str, snippet_fn, min_locals: int = 3) -> tuple[str, bool]:
    """Inject smali snippet before every return-void in a matching method."""
    m = re.search(rf'^(\.method [^\n]*{re.escape(method_prefix)}[^\n]*\n)(.*?)(^\.end method)', text, re.M | re.S)
    if not m:
        return text, False
    header, body, footer = m.group(1), m.group(2), m.group(3)
    if "NativeDynamicXBridge" in body:
        return text, True

    # Ensure enough local registers
    loc_m = re.search(r'^(\s*\.locals\s+)(\d+)', body, re.M)
    if loc_m:
        cur_locals = int(loc_m.group(2))
        if cur_locals < min_locals:
            body = body[:loc_m.start(2)] + str(min_locals) + body[loc_m.end(2):]
    else:
        reg_m = re.search(r'^(\s*\.registers\s+)(\d+)', body, re.M)
        if reg_m:
            # Skip .registers methods to avoid clobbering parameter registers
            return text, False

    snippet = snippet_fn()
    new_body, count = re.subn(r'^(\s*return-void\b)', snippet + r'\1', body, flags=re.M)
    if count == 0:
        return text, False
    return text[:m.start()] + header + new_body + footer + text[m.end():], True


def inject_after_super_oncreate(text: str) -> tuple[str, bool]:
    if "NativeDynamicXBridge;->initSystemUi" in text:
        return text, True
    target = "invoke-super {p0}, Landroid/app/Application;->onCreate()V"
    if target not in text:
        return text, False
    replacement = (
        target
        + "\n\n    invoke-static {p0}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->initSystemUi(Landroid/app/Application;)V"
    )
    return text.replace(target, replacement, 1), True


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <decoded_SystemUI.apk_dir>", file=sys.stderr)
        return 2
    sysui = pathlib.Path(sys.argv[1])
    if not sysui.is_dir():
        print(f"Not a directory: {sysui}", file=sys.stderr)
        return 1

    # 1. SystemUIApplicationImpl.onCreate()
    app_smali = find_smali(sysui, "com/android/systemui/application/impl/SystemUIApplicationImpl.smali")
    if not app_smali:
        print("Error: SystemUIApplicationImpl.smali not found", file=sys.stderr)
        return 1
    txt, ok = inject_after_super_oncreate(app_smali.read_text())
    if not ok:
        print("Error: Failed to hook SystemUIApplicationImpl.onCreate()", file=sys.stderr)
        return 1
    app_smali.write_text(txt)
    print(f"  - Hooked {app_smali.relative_to(sysui)}#onCreate")

    # 1b. Hide Samsung status bar Now Bar chip whenever Dynamic Island is enabled
    oa_smali = find_smali(sysui, "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityController.smali")
    if oa_smali:
        oa_txt = oa_smali.read_text()
        if "zest_nowbar_allow" not in oa_txt:
            oa_m = re.search(
                r'(^\.method public final updateParentViewVisibility\(Z\)V\n.*?const/4 v2, 0x0\n)',
                oa_txt,
                re.M | re.S,
            )
            if oa_m:
                inject = (
                    "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->isMasterEnabled()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_nowbar_allow\n\n"
                    "    goto :cond_0\n\n"
                    "    :zest_nowbar_allow\n"
                )
                oa_txt = oa_txt[:oa_m.end()] + inject + oa_txt[oa_m.end():]
                oa_smali.write_text(oa_txt)
                print(f"  - Hooked {oa_smali.relative_to(sysui)}#updateParentViewVisibility (hide Now Bar when Dynamic Island ON)")
        # 1c. Redirect/suppress Samsung Now Bar app-exit chip coordinates when Dynamic Island is ON
        if "zest_exit_allow" not in oa_txt:
            exit_m = re.search(
                r'(^\.method [^\n]*sendChipInfoForAppExitAnimation\([^\n]*\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                oa_txt,
                re.M,
            )
            if exit_m:
                inject_exit = (
                    "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->isMasterEnabled()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_exit_allow\n\n"
                    "    return-void\n\n"
                    "    :zest_exit_allow\n"
                )
                oa_txt = oa_txt[:exit_m.end()] + inject_exit + oa_txt[exit_m.end():]
                oa_smali.write_text(oa_txt)
                print(f"  - Hooked {oa_smali.relative_to(sysui)}#sendChipInfoForAppExitAnimation (suppress Now Bar exit target)")

    # 1d. Suppress Samsung stock Heads-Up floating notification popup when Dynamic Island is ON
    hu_smali = find_smali(sysui, "com/android/systemui/statusbar/notification/headsup/HeadsUpManagerImpl.smali")
    if hu_smali:
        hu_txt = hu_smali.read_text()
        if "zest_headsup_allow" not in hu_txt:
            hu_m = re.search(
                r'(^\.method public (?:final )?showNotification\([^\n]*\)V\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                hu_txt,
                re.M,
            )
            if hu_m:
                inject_hu = (
                    "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldSuppressHeadsUp()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_headsup_allow\n\n"
                    "    return-void\n\n"
                    "    :zest_headsup_allow\n"
                )
                hu_txt = hu_txt[:hu_m.end()] + inject_hu + hu_txt[hu_m.end():]
                hu_smali.write_text(hu_txt)
                print(f"  - Hooked {hu_smali.relative_to(sysui)}#showNotification (suppress stock Samsung heads-up when Dynamic Island ON)")

    # 1e. Hide Samsung Screen Record chip in Now Bar / status bar when Dynamic Island is ON
    for sr_rel in (
        "com/android/systemui/statusbar/chips/screenrecord/ui/viewmodel/ScreenRecordChipViewModel.smali",
        "com/android/systemui/statusbar/chips/ui/viewmodel/OngoingActivityChipsViewModel.smali",
        "com/android/systemui/statusbar/phone/ongoingactivity/OngoingChipAdapter.smali",
    ):
        sr_smali = find_smali(sysui, sr_rel)
        if sr_smali:
            sr_txt = sr_smali.read_text()
            if "zest_sr_allow" not in sr_txt:
                sr_m = re.search(
                    r'(^\.method public (?:final )?getItemCount\(\)I\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                    sr_txt,
                    re.M,
                )
                if sr_m:
                    inject_sr = (
                        "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldSuppressNowBarRecord()Z\n\n"
                        "    move-result v0\n\n"
                        "    if-eqz v0, :zest_sr_allow\n\n"
                        "    const/4 v0, 0x0\n\n"
                        "    return v0\n\n"
                        "    :zest_sr_allow\n"
                    )
                    sr_txt = sr_txt[:sr_m.end()] + inject_sr + sr_txt[sr_m.end():]
                    sr_smali.write_text(sr_txt)
                    print(f"  - Hooked {sr_smali.relative_to(sysui)}#getItemCount (hide Now Bar ongoing chips including screen record)")

    # 1f. Suppress Screen Record in Samsung FaceWidget / NowBar ongoing notification feed
    for nb_rel in (
        "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityDataHelper.smali",
        "com/android/systemui/facewidget/plugin/FaceWidgetNotificationControllerWrapper.smali",
    ):
        nb_smali = find_smali(sysui, nb_rel)
        if nb_smali:
            nb_txt = nb_smali.read_text()
            if "zest_rec_nb_allow" not in nb_txt and "updateNowBarItem" in nb_txt:
                nb_m = re.search(
                    r'(^\.method public (?:final )?updateNowBarItem\([^\n]*\)V\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                    nb_txt,
                    re.M,
                )
                if nb_m:
                    inject_nb = (
                        "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldSuppressNowBarRecord()Z\n\n"
                        "    move-result v0\n\n"
                        "    if-eqz v0, :zest_rec_nb_allow\n\n"
                        "    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;\n\n"
                        "    move-result-object v0\n\n"
                        "    const-string v1, \"smartcapture\"\n\n"
                        "    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z\n\n"
                        "    move-result v0\n\n"
                        "    if-eqz v0, :zest_rec_nb_allow\n\n"
                        "    return-void\n\n"
                        "    :zest_rec_nb_allow\n"
                    )
                    nb_txt = nb_txt[:nb_m.end()] + inject_nb + nb_txt[nb_m.end():]
                    nb_smali.write_text(nb_txt)
                    print(f"  - Hooked {nb_smali.relative_to(sysui)}#updateNowBarItem (hide Screen Record in Now Bar)")

    # 2. Void method / constructor hooks
    hooks = [
        (
            "com/android/systemui/statusbar/NotificationListener.smali",
            "onListenerConnected()V",
            "com.android.systemui.statusbar.NotificationListener#onListenerConnected",
            0,
        ),
        (
            "com/android/systemui/statusbar/NotificationListener.smali",
            "registerAsSystemService()V",
            "com.android.systemui.statusbar.NotificationListener#registerAsSystemService",
            0,
        ),
        (
            "com/android/systemui/statusbar/NotificationListener.smali",
            "onNotificationPosted(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;)V",
            "com.android.systemui.statusbar.NotificationListener#onNotificationPosted",
            2,
        ),
        (
            "com/android/systemui/statusbar/NotificationListener.smali",
            "onNotificationRemoved(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;I)V",
            "com.android.systemui.statusbar.NotificationListener#onNotificationRemoved",
            2,
        ),
        (
            "com/android/systemui/statusbar/phone/PhoneStatusBarViewController.smali",
            "onViewAttached()V",
            "com.android.systemui.statusbar.phone.PhoneStatusBarViewController#onViewAttached",
            0,
        ),
        (
            "com/android/systemui/statusbar/phone/PhoneStatusBarViewController.smali",
            "onViewDetached()V",
            "com.android.systemui.statusbar.phone.PhoneStatusBarViewController#onViewDetached",
            0,
        ),
        (
            "com/android/systemui/statusbar/phone/PhoneStatusBarView.smali",
            "onAttachedToWindow()V",
            "com.android.systemui.statusbar.phone.PhoneStatusBarView#onAttachedToWindow",
            0,
        ),
        (
            "com/android/systemui/statusbar/phone/PhoneStatusBarView.smali",
            "onDetachedFromWindow()V",
            "com.android.systemui.statusbar.phone.PhoneStatusBarView#onDetachedFromWindow",
            0,
        ),
        (
            "com/android/systemui/shade/ShadeExpansionStateManager.smali",
            "<init>(",
            "com.android.systemui.shade.ShadeExpansionStateManager#<init>",
            0,
        ),
        (
            "com/android/systemui/statusbar/StatusBarStateControllerImpl.smali",
            "<init>(",
            "com.android.systemui.statusbar.StatusBarStateControllerImpl#<init>",
            0,
        ),
        (
            "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityController.smali",
            "<init>(",
            "com.android.systemui.statusbar.phone.ongoingactivity.OngoingActivityController#<init>",
            -1,
        ),
        (
            "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityController.smali",
            "updateParentViewVisibility(Z)V",
            "com.android.systemui.statusbar.phone.ongoingactivity.OngoingActivityController#updateParentViewVisibility",
            0,
        ),
        (
            "com/android/systemui/shared/system/TaskStackChangeListeners$Impl.smali",
            "onTaskStackChanged()V",
            "com.android.systemui.shared.system.TaskStackChangeListeners$Impl#onTaskStackChanged",
            0,
        ),
        (
            "com/android/systemui/shared/system/TaskStackChangeListeners$Impl.smali",
            "onTaskMovedToFront(Landroid/app/ActivityManager$RunningTaskInfo;)V",
            "com.android.systemui.shared.system.TaskStackChangeListeners$Impl#onTaskMovedToFront",
            1,
        ),
        (
            "com/android/keyguard/KeyguardUpdateMonitor.smali",
            "onFaceAuthenticated(IZ)V",
            "__FACE_AUTH__",
            -2,
        ),
        (
            "com/android/keyguard/KeyguardUpdateMonitor.smali",
            "onFingerprintAuthenticated(IZ)V",
            "__FP_AUTH__",
            -3,
        ),
    ]

    for rel, sig, key, argc in hooks:
        p = find_smali(sysui, rel)
        if not p:
            print(f"  - Skipping missing {rel}")
            continue

        def make_snippet(k=key, n=argc):
            if n == -1:
                return (
                    '    invoke-static/range {p0 .. p0}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onOngoingActivityInit(Ljava/lang/Object;)V\n\n'
                )
            if n == -2:
                return (
                    '    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onFaceAuthenticated()V\n\n'
                )
            if n == -3:
                return (
                    '    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onFingerprintAuthenticated()V\n\n'
                )
            if n == 0:
                return (
                    f'    const-string v0, "{k}"\n'
                    f'    move-object/from16 v1, p0\n'
                    f'    invoke-static {{v0, v1}}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onAfter0(Ljava/lang/String;Ljava/lang/Object;)V\n\n'
                )
            if n == 1:
                return (
                    f'    const-string v0, "{k}"\n'
                    f'    move-object/from16 v1, p0\n'
                    f'    move-object/from16 v2, p1\n'
                    f'    invoke-static {{v0, v1, v2}}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onAfter1(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V\n\n'
                )
            return (
                f'    const-string v0, "{k}"\n'
                f'    move-object/from16 v1, p0\n'
                f'    move-object/from16 v2, p1\n'
                f'    move-object/from16 v3, p2\n'
                f'    invoke-static {{v0, v1, v2, v3}}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onAfter2(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n\n'
            )

        txt, ok = inject_before_returns(p.read_text(), sig, make_snippet, min_locals=0 if argc < 0 else max(4, argc + 2))
        if ok:
            p.write_text(txt)
            print(f"  - Hooked {p.relative_to(sysui)}#{sig.split('(')[0]}")
        else:
            print(f"  - Warning: could not hook {rel}#{sig}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
