#!/usr/bin/env python3
"""
Patch SystemUI.apk so the status bar privacy indicator dot (camera/mic/location)
near the battery can be optionally hidden via Settings.System:
    zest_hide_privacy_dot = 1 (hidden) / 0 (default visible)

Compatible with both A366B (qssi) and S24 (qssi_64) One UI 9 SystemUI builds.
"""

import os
import re
import sys
from pathlib import Path

HELPER_REL = Path("io/mesalabs/unica/ZesTPrivacyDotHelper.smali")
HELPER_SMALI = """.class public final Lio/mesalabs/unica/ZesTPrivacyDotHelper;
.super Ljava/lang/Object;
.source "ZesTPrivacyDotHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isHidden()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "zest_hide_privacy_dot"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    return v2

    :catch_0
    :cond_0
    return v0
.end method
"""


def find_smali_file(sysui_dir: Path, rel_suffix: str) -> Path | None:
    for smali_dir in sorted(sysui_dir.glob("smali*")):
        candidate = smali_dir / rel_suffix
        if candidate.is_file():
            return candidate
    return None


def find_max_smali_dir(sysui_dir: Path) -> Path:
    best_num = 1
    best_dir = sysui_dir / "smali"
    for d in sysui_dir.glob("smali_classes*"):
        if not d.is_dir():
            continue
        suffix = d.name.removeprefix("smali_classes")
        if suffix.isdigit() and int(suffix) >= best_num:
            best_num = int(suffix)
            best_dir = d
    return best_dir


def patch_bool_return_false(text: str, method_sig: str, label: str) -> tuple[str, bool]:
    if "ZesTPrivacyDotHelper;->isHidden()Z" in text and label in text:
        return text, False

    pattern = re.compile(
        r"(\.method [^\n]*" + re.escape(method_sig) + r"\n)"
        r"(    \.(?:locals|registers) )(\d+)(\n)",
    )
    m = pattern.search(text)
    if not m:
        return text, False

    header, reg_prefix, reg_count_str, nl = m.groups()
    reg_count = int(reg_count_str)
    is_locals = ".locals" in reg_prefix
    if is_locals and reg_count < 1:
        reg_count = 1
    elif not is_locals and reg_count < 3:
        reg_count = 3

    inject = (
        f"\n    invoke-static {{}}, Lio/mesalabs/unica/ZesTPrivacyDotHelper;->isHidden()Z\n\n"
        f"    move-result v0\n\n"
        f"    if-eqz v0, :{label}\n\n"
        f"    const/4 v0, 0x0\n\n"
        f"    return v0\n\n"
        f"    :{label}\n"
    )
    replacement = f"{header}{reg_prefix}{reg_count}{nl}{inject}"
    return text[: m.start()] + replacement + text[m.end() :], True


def patch_show_dot_view(text: str) -> tuple[str, bool]:
    label = "zest_privacy_dot_show"
    if label in text:
        return text, False

    pattern = re.compile(
        r"(\.method [^\n]*showDotView\(Landroid/view/View;\)V\n)"
        r"(    \.(?:locals|registers) )(\d+)(\n)",
    )
    m = pattern.search(text)
    if not m:
        return text, False

    header, reg_prefix, reg_count_str, nl = m.groups()
    reg_count = int(reg_count_str)
    is_locals = ".locals" in reg_prefix
    if is_locals and reg_count < 1:
        reg_count = 1

    inject = (
        f"\n    invoke-static {{}}, Lio/mesalabs/unica/ZesTPrivacyDotHelper;->isHidden()Z\n\n"
        f"    move-result v0\n\n"
        f"    if-eqz v0, :{label}\n\n"
        f"    const/16 v0, 0x8\n\n"
        f"    invoke-virtual {{p1, v0}}, Landroid/view/View;->setVisibility(I)V\n\n"
        f"    return-void\n\n"
        f"    :{label}\n"
    )
    replacement = f"{header}{reg_prefix}{reg_count}{nl}{inject}"
    return text[: m.start()] + replacement + text[m.end() :], True


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <decoded_SystemUI.apk_dir>", file=sys.stderr)
        return 1

    sysui_dir = Path(sys.argv[1])
    if not sysui_dir.is_dir():
        print(f"SystemUI dir not found: {sysui_dir}", file=sys.stderr)
        return 1

    target_dex = find_max_smali_dir(sysui_dir)
    helper_path = target_dex / HELPER_REL
    helper_path.parent.mkdir(parents=True, exist_ok=True)
    helper_path.write_text(HELPER_SMALI, encoding="utf-8")

    patched_any = False

    dot_ctrl = find_smali_file(
        sysui_dir, "com/android/systemui/statusbar/events/PrivacyDotViewControllerImpl.smali"
    )
    if dot_ctrl:
        src = dot_ctrl.read_text(encoding="utf-8")
        src, ok1 = patch_bool_return_false(
            src,
            "shouldShowDot(Lcom/android/systemui/statusbar/events/ViewState;)Z",
            "zest_privacy_dot_allow",
        )
        src, ok2 = patch_show_dot_view(src)
        if ok1 or ok2:
            dot_ctrl.write_text(src, encoding="utf-8")
            patched_any = True
            print(f"Patched {dot_ctrl.relative_to(sysui_dir)} (shouldShowDot={ok1}, showDotView={ok2})")

    cover_ctrl = find_smali_file(
        sysui_dir, "com/android/systemui/statusbar/events/CoverPrivacyDotViewController.smali"
    )
    if cover_ctrl:
        src = cover_ctrl.read_text(encoding="utf-8")
        src, ok = patch_bool_return_false(
            src,
            "shouldShowDot(Lcom/android/systemui/statusbar/events/ViewState;)Z",
            "zest_cover_privacy_dot_allow",
        )
        if ok:
            cover_ctrl.write_text(src, encoding="utf-8")
            patched_any = True
            print(f"Patched {cover_ctrl.relative_to(sysui_dir)}")

    privacy_event = find_smali_file(
        sysui_dir, "com/android/systemui/statusbar/events/PrivacyEvent.smali"
    )
    if privacy_event:
        src = privacy_event.read_text(encoding="utf-8")
        src, ok = patch_bool_return_false(
            src,
            "getShowAnimation()Z",
            "zest_privacy_event_anim",
        )
        if ok:
            privacy_event.write_text(src, encoding="utf-8")
            patched_any = True
            print(f"Patched {privacy_event.relative_to(sysui_dir)}")

    if not patched_any:
        print("Warning: no PrivacyDot targets were patched (already patched or missing)", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
