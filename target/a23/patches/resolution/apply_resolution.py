#!/usr/bin/env python3
"""Universal FHD+ (1080p) & HD+ (720p) Screen Resolution patcher for SecSettings.apk.
Works cleanly on both S24 (qssi_64) and A36 (qssi) One UI 9 bases for a23 & a23xq.
"""
from pathlib import Path
import re
import sys


def find_smali(sec: Path, rel: str) -> Path | None:
    matches = sorted(sec.glob(f"smali*/{rel}"))
    return matches[0] if matches else None


def patch_availability(p: Path) -> bool:
    t = p.read_text()
    m = re.search(r'(\.method public getAvailabilityStatus\(\)I\n)(.*?)(^\.end method)', t, re.M | re.S)
    if not m:
        return False
    new_m = (
        '.method public getAvailabilityStatus()I\n'
        '    .locals 1\n\n'
        '    const/4 v0, 0x0\n\n'
        '    return v0\n'
        '.end method'
    )
    p.write_text(t[:m.start()] + new_m + t[m.end():])
    return True


def patch_fragment(p: Path) -> bool:
    t = p.read_text()
    changed = False
    # Strip 3rd (WQHD) element from the 3 filled-new-array calls (labels, subtitles, values)
    for old, new in [
        ('filled-new-array {v6, v7, v8}, [Ljava/lang/String;', 'filled-new-array {v6, v7}, [Ljava/lang/String;'),
        ('filled-new-array {p1, v4, v2}, [Ljava/lang/String;', 'filled-new-array {p1, v4}, [Ljava/lang/String;'),
        ('filled-new-array {v0, v2, v3}, [Ljava/lang/String;', 'filled-new-array {v0, v2}, [Ljava/lang/String;'),
    ]:
        if old in t:
            t = t.replace(old, new, 1)
            changed = True
    if changed:
        p.write_text(t)
    return changed


def patch_single_choice(p: Path) -> bool:
    t = p.read_text()
    # Remove the 3rd (WQHD) add() calls for mEntries, mSubEntries, mEntryValues
    orig = t
    t = re.sub(
        r'\n    iget-object v1, p0, Lcom/samsung/android/settings/display/controller/SecScreenResolutionSingleChoiceController;->mEntries:Ljava/util/ArrayList;\n\n    invoke-virtual \{v1, v3\}, Ljava/util/ArrayList;->add\(Ljava/lang/Object;\)Z\n',
        '\n',
        t,
        count=1,
    )
    t = re.sub(
        r'\n    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/SecScreenResolutionSingleChoiceController;->mSubEntries:Ljava/util/ArrayList;\n\n    invoke-virtual \{p0, v7\}, Ljava/util/ArrayList;->add\(Ljava/lang/Object;\)Z\n',
        '\n',
        t,
        count=1,
    )
    t = re.sub(
        r'\n    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/SecScreenResolutionSingleChoiceController;->mEntryValues:Ljava/util/ArrayList;\n\n    const/4 v0, 0x2\n\n    invoke-static \{v0\}, Ljava/lang/Integer;->toString\(I\)Ljava/lang/String;\n\n    move-result-object v0\n\n    invoke-virtual \{p0, v0\}, Ljava/util/ArrayList;->add\(Ljava/lang/Object;\)Z\n',
        '\n',
        t,
        count=1,
    )
    if t != orig:
        p.write_text(t)
    return patch_availability(p)


def patch_display_utils(p: Path) -> bool:
    t = p.read_text()
    # 1. Replace setDisplayMode(String, Display) with clean IWindowManager 720p (0) / 1080p (1) switcher
    m = re.search(
        r'\.method public static setDisplayMode\(Ljava/lang/String;Landroid/view/Display;\)V\n.*?^\.end method',
        t,
        re.M | re.S,
    )
    if not m:
        return False
    new_set = """.method public static setDisplayMode(Ljava/lang/String;Landroid/view/Display;)V
    .locals 5

    :try_start_res
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object v1

    if-eqz v1, :cond_res_end

    const/4 v2, 0x0

    const/4 v3, -0x2

    if-nez v0, :cond_res_fhd

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    invoke-interface {v1, v2, v4}, Landroid/view/IWindowManager;->getInitialDisplaySize(ILandroid/graphics/Point;)V

    iget v0, v4, Landroid/graphics/Point;->x:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    iget v4, v4, Landroid/graphics/Point;->y:I

    mul-int/lit8 v4, v4, 0x2

    div-int/lit8 v4, v4, 0x3

    invoke-interface {v1, v2, v0, v4}, Landroid/view/IWindowManager;->setForcedDisplaySize(III)V

    const/16 v0, 0x12c

    invoke-interface {v1, v2, v0, v3}, Landroid/view/IWindowManager;->setForcedDisplayDensityForUser(III)V

    goto :cond_res_end

    :cond_res_fhd
    invoke-interface {v1, v2}, Landroid/view/IWindowManager;->clearForcedDisplaySize(I)V

    invoke-interface {v1, v2, v3}, Landroid/view/IWindowManager;->clearForcedDisplayDensityForUser(II)V
    :try_end_res
    .catch Ljava/lang/Throwable; {:try_start_res .. :try_end_res} :catch_res

    goto :cond_res_end

    :catch_res
    move-exception v0

    const-string v1, "SecDisplayUtils"

    const-string v2, "setDisplayMode FHD/HD failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_res_end
    return-void
.end method"""
    t = t[:m.start()] + new_set + t[m.end():]

    # 2. Replace getCurrentResolution(Context) so UI highlights HD+ (0) when width <= 800, else FHD+ (1)
    m2 = re.search(
        r'\.method public static getCurrentResolution\(Landroid/content/Context;\)I\n.*?^\.end method',
        t,
        re.M | re.S,
    )
    if m2:
        new_get = """.method public static getCurrentResolution(Landroid/content/Context;)I
    .locals 2

    const/4 v0, 0x1

    if-nez p0, :cond_gcr_ctx

    return v0

    :cond_gcr_ctx
    :try_start_gcr
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 p0, 0x320

    if-gt v1, p0, :cond_gcr_fhd

    const/4 v0, 0x0
    :try_end_gcr
    .catch Ljava/lang/Throwable; {:try_start_gcr .. :try_end_gcr} :catch_gcr

    return v0

    :catch_gcr
    :cond_gcr_fhd
    return v0
.end method"""
        t = t[:m2.start()] + new_get + t[m2.end():]

    p.write_text(t)
    return True


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <decoded_SecSettings.apk>", file=sys.stderr)
        return 2
    sec = Path(sys.argv[1])
    p_pref = find_smali(sec, "com/samsung/android/settings/display/controller/ScreenResolutionPreferenceController.smali")
    p_frag = find_smali(sec, "com/samsung/android/settings/display/ScreenResolutionFragment.smali")
    p_sc = find_smali(sec, "com/samsung/android/settings/display/controller/SecScreenResolutionSingleChoiceController.smali")
    p_du = find_smali(sec, "com/samsung/android/settings/display/SecDisplayUtils.smali")

    assert p_pref and patch_availability(p_pref), "Failed to patch ScreenResolutionPreferenceController"
    assert p_frag and patch_fragment(p_frag), "Failed to patch ScreenResolutionFragment"
    assert p_sc and patch_single_choice(p_sc), "Failed to patch SecScreenResolutionSingleChoiceController"
    assert p_du and patch_display_utils(p_du), "Failed to patch SecDisplayUtils"
    print("  - Applied universal FHD+ (1080p) / HD+ (720p) Screen Resolution patch to SecSettings.apk")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
