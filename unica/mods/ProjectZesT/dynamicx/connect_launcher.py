#!/usr/bin/env python3
"""Connect DynamicX close-to-island hook into decoded TouchWizHome_2017.apk (iOneUi-safe)."""
import pathlib
import re
import shutil
import sys


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <decoded_TouchWizHome_2017.apk_dir>", file=sys.stderr)
        return 2
    home_dir = pathlib.Path(sys.argv[1])
    if not home_dir.is_dir():
        print(f"Not a directory: {home_dir}", file=sys.stderr)
        return 1

    # 1. Copy DynamicXCloseHook*.smali (including inner classes) into highest smali_classesN dir
    src_dir = pathlib.Path(__file__).resolve().parent / "launcher_smali/io/dynamicmotion/zoryx/launcher"
    src_files = sorted(src_dir.glob("DynamicXCloseHook*.smali"))
    if not src_files:
        print(f"Missing DynamicXCloseHook*.smali in {src_dir}", file=sys.stderr)
        return 1
    smali_dirs = sorted(home_dir.glob("smali_classes*"), key=lambda p: int(p.name.replace("smali_classes", "")) if p.name.replace("smali_classes", "").isdigit() else 0)
    target_smali_root = smali_dirs[-1] if smali_dirs else (home_dir / "smali")
    dst_dir = target_smali_root / "io/dynamicmotion/zoryx/launcher"
    dst_dir.mkdir(parents=True, exist_ok=True)
    for sf in src_files:
        shutil.copyfile(sf, dst_dir / sf.name)

    # 2. Hook PlayerImpl#makeUpdateInfo right before returning UpdateInfo
    matches = sorted(home_dir.glob("smali*/com/honeyspace/transition/anim/floating/PlayerImpl.smali"))
    if not matches:
        print("Warning: PlayerImpl.smali not found in TouchWizHome_2017.apk")
        return 0
    player = matches[0]
    txt = player.read_text()
    if "DynamicXCloseHook;->onMakeUpdateInfo" in txt:
        print(f"  - Already hooked {player.relative_to(home_dir)}#makeUpdateInfo")
        return 0

    m = re.search(
        r'(\.method private final makeUpdateInfo\(Lcom/honeyspace/transition/utils/SurfaceTransaction;\)Lcom/honeyspace/transition/anim/floating/utils/UpdateInfo;\n)(.*?)(\.end method)',
        txt,
        re.S,
    )
    if not m:
        print("Warning: makeUpdateInfo method not found in PlayerImpl.smali")
        return 0

    body = m.group(2)
    # Inject right before return-object v3 and return-object v4 (p0 is in v6 when .registers 8)
    new_body = body.replace(
        "    return-object v3",
        "    invoke-static {v6, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V\n\n    return-object v3",
    ).replace(
        "    return-object v4",
        "    invoke-static {v6, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V\n\n    return-object v4",
    )
    if new_body == body:
        print("Warning: Could not match return-object in PlayerImpl#makeUpdateInfo")
        return 0

    player.write_text(txt[:m.start()] + m.group(1) + new_body + m.group(3) + txt[m.end():])
    print(f"  - Hooked {player.relative_to(home_dir)}#makeUpdateInfo (DynamicX close-to-island)")

    # 3. Hook UpdateInfo#asMatrix right before returning Matrix so the surface matrix physically
    # shrinks & glides ALL THE WAY INTO the Dynamic Island pill (matching DynamicX native hook).
    ui_matches = sorted(home_dir.glob("smali*/com/honeyspace/transition/anim/floating/utils/UpdateInfo.smali"))
    if ui_matches:
        ui_file = ui_matches[0]
        ui_txt = ui_file.read_text()
        if "DynamicXCloseHook;->onAsMatrix" not in ui_txt:
            um = re.search(
                r'(\.method public final asMatrix\(\)Landroid/graphics/Matrix;\n)(.*?)(\.end method)',
                ui_txt,
                re.S,
            )
            if um:
                ubody = um.group(2)
                ubody_new = re.sub(
                    r'^(\s*)return-object (v\d+|p\d+)',
                    r'\1invoke-static {p0, \2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->onAsMatrix(Ljava/lang/Object;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;\n\1move-result-object \2\n\1return-object \2',
                    ubody,
                    flags=re.M,
                )
                if ubody_new != ubody:
                    ui_file.write_text(ui_txt[:um.start()] + um.group(1) + ubody_new + um.group(3) + ui_txt[um.end():])
                    print(f"  - Hooked {ui_file.relative_to(home_dir)}#asMatrix (DynamicX close matrix transform)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
