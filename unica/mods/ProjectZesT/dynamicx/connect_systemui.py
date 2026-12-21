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
                    "    move-result v3\n\n"
                    "    if-eqz v3, :zest_nowbar_allow\n\n"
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

    # 1c2. Suppress Samsung ChipAnimationController#animateChipShow when Dynamic Island is ON
    chip_anim = find_smali(sysui, "com/android/systemui/statusbar/phone/ongoingactivity/ChipAnimationController.smali")
    if chip_anim:
        ca_txt = chip_anim.read_text()
        if "zest_chip_anim_allow" not in ca_txt:
            ca_m = re.search(
                r'(^\.method public final animateChipShow\(Landroid/view/View;Z\)V\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                ca_txt,
                re.M,
            )
            if ca_m:
                inject_ca = (
                    "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->isMasterEnabled()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_chip_anim_allow\n\n"
                    "    return-void\n\n"
                    "    :zest_chip_anim_allow\n"
                )
                ca_txt = ca_txt[:ca_m.end()] + inject_ca + ca_txt[ca_m.end():]
                chip_anim.write_text(ca_txt)
                print(f"  - Hooked {chip_anim.relative_to(sysui)}#animateChipShow (block Samsung Now Bar chip animation)")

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

    # 1e. Hide Samsung Screen Record in OngoingActivityDataHelper (both Status Bar Now Bar & Lockscreen Now Bar)
    oadh_smali = find_smali(sysui, "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityDataHelper.smali")
    if oadh_smali:
        oadh_txt = oadh_smali.read_text()
        changed_oadh = False
        if "zest_oa_hide_allow" not in oadh_txt:
            sh_m = re.search(
                r'(^\.method public static shouldHide\(Lcom/android/systemui/statusbar/NotificationLockscreenUserManager;Lcom/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityData;\)Z\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                oadh_txt,
                re.M,
            )
            if sh_m:
                inject_sh = (
                    "\n    iget-object v0, p1, Lcom/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityData;->mPackageName:Ljava/lang/String;\n\n"
                    "    invoke-static {v0}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideOngoingPackage(Ljava/lang/String;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_oa_hide_allow\n\n"
                    "    const/4 v0, 0x1\n\n"
                    "    return v0\n\n"
                    "    :zest_oa_hide_allow\n"
                )
                oadh_txt = oadh_txt[:sh_m.end()] + inject_sh + oadh_txt[sh_m.end():]
                changed_oadh = True
                print(f"  - Hooked {oadh_smali.relative_to(sysui)}#shouldHide (hide Screen Record from OngoingActivity/NowBar)")
        if "zest_nb_item_allow" not in oadh_txt:
            nb_m = re.search(
                r'(^\.method public static notifyUpdateItemNowbarObservers\(Lcom/android/systemui/plugins/keyguardstatusview/NowBarItem;\)V\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                oadh_txt,
                re.M,
            )
            if nb_m:
                inject_nb = (
                    "\n    invoke-static {p0}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideNowBarItem(Ljava/lang/Object;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_nb_item_allow\n\n"
                    "    return-void\n\n"
                    "    :zest_nb_item_allow\n"
                )
                oadh_txt = oadh_txt[:nb_m.end()] + inject_nb + oadh_txt[nb_m.end():]
                changed_oadh = True
                print(f"  - Hooked {oadh_smali.relative_to(sysui)}#notifyUpdateItemNowbarObservers (suppress Screen Record NowBarItem)")
        if "zest_conv_oa_allow" not in oadh_txt:
            cv_m = re.search(
                r'(^\.method public static convertOngoingActivityData\(Lcom/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityData;\)Lcom/android/systemui/plugins/keyguardstatusview/NowBarItem;\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                oadh_txt,
                re.M,
            )
            if cv_m:
                inject_cv = (
                    "\n    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityData;->mPackageName:Ljava/lang/String;\n\n"
                    "    invoke-static {v0}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideOngoingPackage(Ljava/lang/String;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_conv_oa_allow\n\n"
                    "    const/4 v0, 0x0\n\n"
                    "    return-object v0\n\n"
                    "    :zest_conv_oa_allow\n"
                )
                oadh_txt = oadh_txt[:cv_m.end()] + inject_cv + oadh_txt[cv_m.end():]
                changed_oadh = True
                print(f"  - Hooked {oadh_smali.relative_to(sysui)}#convertOngoingActivityData (drop Screen Record NowBarItem)")
        if changed_oadh:
            oadh_smali.write_text(oadh_txt)

    # 1f. Hide Samsung Screen Record red status bar icon (com.samsung.android.app.smartcapture/0x536)
    sbv_smali = find_smali(sysui, "com/android/systemui/statusbar/StatusBarIconView.smali")
    if sbv_smali:
        sbv_txt = sbv_smali.read_text()
        changed_sbv = False
        if "zest_sbv_draw_allow" not in sbv_txt:
            dr_m = re.search(
                r'(^\.method public final onDraw\(Landroid/graphics/Canvas;\)V\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                sbv_txt,
                re.M,
            )
            if dr_m:
                inject_dr = (
                    "\n    iget-object v0, p0, Lcom/android/systemui/statusbar/StatusBarIconView;->mSlot:Ljava/lang/String;\n\n"
                    "    iget-object v1, p0, Lcom/android/systemui/statusbar/StatusBarIconView;->mNotification:Landroid/service/notification/StatusBarNotification;\n\n"
                    "    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideStatusBarIcon(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_sbv_draw_allow\n\n"
                    "    return-void\n\n"
                    "    :zest_sbv_draw_allow\n"
                )
                sbv_txt = sbv_txt[:dr_m.end()] + inject_dr + sbv_txt[dr_m.end():]
                changed_sbv = True
                print(f"  - Hooked {sbv_smali.relative_to(sysui)}#onDraw (hide Screen Record status bar icon)")
        if "zest_sbv_vis_allow" not in sbv_txt:
            vis_m = re.search(
                r'(^\.method public final isIconVisible\(\)Z\n\s*)(\.registers 1|\.locals 0)(\n)',
                sbv_txt,
                re.M,
            )
            if vis_m:
                new_reg = ".registers 3" if "registers" in vis_m.group(2) else ".locals 2"
                inject_vis = (
                    "\n    iget-object v0, p0, Lcom/android/systemui/statusbar/StatusBarIconView;->mSlot:Ljava/lang/String;\n\n"
                    "    iget-object v1, p0, Lcom/android/systemui/statusbar/StatusBarIconView;->mNotification:Landroid/service/notification/StatusBarNotification;\n\n"
                    "    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideStatusBarIcon(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_sbv_vis_allow\n\n"
                    "    const/4 v0, 0x0\n\n"
                    "    return v0\n\n"
                    "    :zest_sbv_vis_allow\n"
                )
                sbv_txt = sbv_txt[:vis_m.start(2)] + new_reg + vis_m.group(3) + inject_vis + sbv_txt[vis_m.end():]
                changed_sbv = True
                print(f"  - Hooked {sbv_smali.relative_to(sysui)}#isIconVisible (hide Screen Record status bar icon slot)")
        if changed_sbv:
            sbv_smali.write_text(sbv_txt)

    # 1g. Suppress AOSP/Android 17 ScreenRecord status bar chip when Dynamic Island Screen Record is ON
    sr_chip = find_smali(
        sysui,
        "com/android/systemui/statusbar/chips/screenrecord/domain/interactor/ScreenRecordChipInteractor$screenRecordState$1.smali",
    )
    if sr_chip:
        sr_txt = sr_chip.read_text()
        if "zest_sr_chip_allow" not in sr_txt:
            sr_target = "invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V"
            if sr_target in sr_txt:
                sr_inject = (
                    sr_target
                    + "\n\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldSuppressNowBarRecord()Z\n\n"
                    "    move-result v3\n\n"
                    "    if-eqz v3, :zest_sr_chip_allow\n\n"
                    "    sget-object v0, Lcom/android/systemui/statusbar/chips/screenrecord/domain/model/ScreenRecordChipModel$DoingNothing;->INSTANCE:Lcom/android/systemui/statusbar/chips/screenrecord/domain/model/ScreenRecordChipModel$DoingNothing;\n\n"
                    "    return-object v0\n\n"
                    "    :zest_sr_chip_allow"
                )
                sr_txt = sr_txt.replace(sr_target, sr_inject, 1)
                sr_chip.write_text(sr_txt)
                print(f"  - Hooked {sr_chip.relative_to(sysui)}#invokeSuspend (suppress AOSP ScreenRecord status bar chip)")

    # 1g2. Suppress Android 17 MediaProjection (ShareToApp) status bar chip for SmartCapture/ScreenRecord
    mp_chip = find_smali(
        sysui,
        "com/android/systemui/statusbar/chips/mediaprojection/domain/interactor/MediaProjectionChipInteractor$special$$inlined$map$1$2.smali",
    )
    if mp_chip:
        mp_txt = mp_chip.read_text()
        if "zest_mp_chip_allow" not in mp_txt:
            mp_target = (
                "    invoke-virtual {p1}, Lcom/android/systemui/mediaprojection/data/model/MediaProjectionState$Projecting;->getHostPackage()Ljava/lang/String;\n\n"
                "    move-result-object v7"
            )
            if mp_target in mp_txt:
                mp_inject = (
                    mp_target
                    + "\n\n    invoke-static {v7}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideOngoingPackage(Ljava/lang/String;)Z\n\n"
                    "    move-result v8\n\n"
                    "    if-eqz v8, :zest_mp_chip_allow\n\n"
                    "    sget-object p1, Lcom/android/systemui/statusbar/chips/mediaprojection/domain/model/ProjectionChipModel$NotProjecting;->INSTANCE:Lcom/android/systemui/statusbar/chips/mediaprojection/domain/model/ProjectionChipModel$NotProjecting;\n\n"
                    "    goto/16 :goto_6\n\n"
                    "    :zest_mp_chip_allow"
                )
                mp_txt = mp_txt.replace(mp_target, mp_inject, 1)
                mp_chip.write_text(mp_txt)
                print(f"  - Hooked {mp_chip.relative_to(sysui)}#emit (suppress SmartCapture MediaProjection status bar chip)")

    # 1g3. Suppress Samsung One UI 9 red Screen Record oval pill in SamsungOngoingCastViewModel
    sc_bundle = find_smali(
        sysui,
        "com/android/systemui/statusbar/phone/ongoingcast/SamsungOngoingCastViewModel$SamsungCastChipBundle.smali",
    )
    if sc_bundle:
        sc_txt = sc_bundle.read_text()
        if "zest_cast_sr_allow" not in sc_txt:
            sc_m = re.search(
                r'(^\.method public final isActiveScreenRecord\(\)Z\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                sc_txt,
                re.M,
            )
            if sc_m:
                sc_inject = (
                    "\n    invoke-static {}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldSuppressNowBarRecord()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_cast_sr_allow\n\n"
                    "    const/4 v0, 0x0\n\n"
                    "    return v0\n\n"
                    "    :zest_cast_sr_allow\n"
                )
                sc_txt = sc_txt[:sc_m.end()] + sc_inject + sc_txt[sc_m.end():]
                sc_bundle.write_text(sc_txt)
                print(f"  - Hooked {sc_bundle.relative_to(sysui)}#isActiveScreenRecord (suppress Samsung red record pill)")

    # 1g4. Suppress Android 17 Promoted Notification status bar chip for SmartCapture/ScreenRecord
    nc_chip = find_smali(
        sysui,
        "com/android/systemui/statusbar/chips/notification/domain/interactor/SingleNotificationChipInteractor$notificationChip$1.smali",
    )
    if nc_chip:
        nc_txt = nc_chip.read_text()
        if "zest_notif_chip_allow" not in nc_txt:
            nc_target = "invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V"
            if nc_target in nc_txt:
                nc_inject = (
                    nc_target
                    + "\n\n    iget-object v3, v1, Lcom/android/systemui/statusbar/notification/shared/ActiveNotificationModel;->packageName:Ljava/lang/String;\n\n"
                    "    invoke-static {v3}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideOngoingPackage(Ljava/lang/String;)Z\n\n"
                    "    move-result v3\n\n"
                    "    if-eqz v3, :zest_notif_chip_allow\n\n"
                    "    return-object v4\n\n"
                    "    :zest_notif_chip_allow"
                )
                nc_txt = nc_txt.replace(nc_target, nc_inject, 1)
                nc_chip.write_text(nc_txt)
                print(f"  - Hooked {nc_chip.relative_to(sysui)}#invokeSuspend (suppress SmartCapture notification status bar chip)")

    sbic_smali = find_smali(sysui, "com/android/systemui/statusbar/phone/ui/StatusBarIconControllerImpl.smali")
    if sbic_smali:
        sbic_txt = sbic_smali.read_text()
        if "zest_sbic_vis_allow" not in sbic_txt:
            ic_m = re.search(
                r'(^\.method public final setIconVisibility\(Ljava/lang/String;Z\)V\n(?:\s*\.locals \d+\n|\s*\.registers \d+\n))',
                sbic_txt,
                re.M,
            )
            if ic_m:
                inject_ic = (
                    "\n    invoke-static {p1}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->shouldHideStatusBarSlot(Ljava/lang/String;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :zest_sbic_vis_allow\n\n"
                    "    const/4 p2, 0x0\n\n"
                    "    :zest_sbic_vis_allow\n"
                )
                sbic_txt = sbic_txt[:ic_m.end()] + inject_ic + sbic_txt[ic_m.end():]
                sbic_smali.write_text(sbic_txt)
                print(f"  - Hooked {sbic_smali.relative_to(sysui)}#setIconVisibility (suppress Screen Record slot visibility)")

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
            "onNotificationRemoved(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;)V",
            "com.android.systemui.statusbar.NotificationListener#onNotificationRemoved",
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
            "com/android/systemui/shade/ShadeExpansionStateManager.smali",
            "updateStateInternal(I)V",
            "__SHADE_STATE__",
            -4,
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
            if n == -4:
                return (
                    '    invoke-static {p1}, Lio/dynamicmotion/zoryx/xposed/NativeDynamicXBridge;->onShadeState(I)V\n\n'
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
