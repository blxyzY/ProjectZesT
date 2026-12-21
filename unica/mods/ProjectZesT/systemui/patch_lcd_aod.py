#!/usr/bin/env python3
"""
Enable working Full AOD with live touch on PLS TFT LCD panels (Galaxy A23 / a23xq).

Why this is needed on LCD panels:
1. LocalDisplayAdapter sends POWER_MODE_DOZE / POWER_MODE_DOZE_SUSPEND to SurfaceFlinger/DRM
   during AOD, which powers down the LCD backlight and suspends the incell touch IC (black
   screen + dead touch). Enabling PowerManagerUtil.SEC_FEATURE_AOD_LOOK_CHARGING_UI activates
   Samsung's built-in LCD Doze path inside services.jar:
   - LocalDisplayAdapter maps POWER_MODE_DOZE / POWER_MODE_DOZE_SUSPEND -> POWER_MODE_NORMAL
     (while keeping STATE_OFF -> POWER_MODE_OFF so the screen still turns 100% off when AOD is off).
   - PowerManagerService holds the SuspendBlocker during active Doze (keeping AP & touch alive)
     and releases it when dozeScreenState == STATE_OFF.
   - DisplayPowerController caps Doze brightness at 0.38f and unlocks smooth LCD brightness updates.
   - AutomaticBrightnessStrategy allows adaptive brightness adjustments during Doze.
   Because SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_CLOCKPACK_ITEM is NOT touched, AODService_v80
   and SystemUI still run Full One UI Always On Display (with lock screen wallpaper), not ClockPack.
2. AMOLED-tuned AOD brightness levels (e.g. 0.004f / 1-2/255) are invisible on LCD backlights,
   so we also add a 0.06f minimum visible floor inside the active isDozeState clamp block
   (before forceLcdBacklightOffEnabled so pocket/proximity cover still blanks the backlight).
"""

import os
import re
import sys


def find_file(root: str, suffix: str) -> str | None:
    for dirpath, _, filenames in os.walk(root):
        for fn in filenames:
            full = os.path.join(dirpath, fn)
            if full.endswith(suffix):
                return full
    return None


def patch_power_manager_util(services_dir: str) -> None:
    path = find_file(services_dir, "com/android/server/power/PowerManagerUtil.smali")
    if not path:
        raise RuntimeError("PowerManagerUtil.smali not found in services.jar")

    with open(path, "r", encoding="utf-8") as f:
        src = f.read()

    marker = "# ProjectZesT: LCD AOD power & live touch support"
    if marker in src:
        print("  - PowerManagerUtil.smali already patched")
        return

    pattern = re.compile(
        r"(^[ \t]*)(sput-boolean ([vp]\d+), Lcom/android/server/power/PowerManagerUtil;->SEC_FEATURE_AOD_LOOK_CHARGING_UI:Z)",
        re.MULTILINE,
    )
    m = pattern.search(src)
    if not m:
        raise RuntimeError("SEC_FEATURE_AOD_LOOK_CHARGING_UI sput-boolean not found in PowerManagerUtil.smali")

    indent, sput_line, reg = m.group(1), m.group(2), m.group(3)
    const_op = "const/4"
    if reg.startswith("v") and int(reg[1:]) >= 16:
        const_op = "const/16"

    replacement = (
        f"{indent}{marker}\n"
        f"{indent}{const_op} {reg}, 0x1\n\n"
        f"{indent}{sput_line}"
    )
    patched = src[: m.start()] + replacement + src[m.end() :]
    with open(path, "w", encoding="utf-8") as f:
        f.write(patched)
    print(f"  - Patched {os.path.relpath(path, services_dir)} (SEC_FEATURE_AOD_LOOK_CHARGING_UI=true)")


def patch_display_power_controller(services_dir: str) -> None:
    path = find_file(services_dir, "com/android/server/display/DisplayPowerController.smali")
    if not path:
        raise RuntimeError("DisplayPowerController.smali not found in services.jar")

    with open(path, "r", encoding="utf-8") as f:
        src = f.read()

    marker = "# ProjectZesT: LCD AOD visible brightness floor"
    if marker in src:
        print("  - DisplayPowerController.smali already patched")
        return

    pattern = re.compile(
        r"(^[ \t]*invoke-static \{([vp]\d+)\}, Landroid/view/Display;->isDozeState\(I\)Z\n+"
        r"[ \t]*move-result \2\n+"
        r"[ \t]*if-eqz \2, (:\w+)\n+"
        r"[ \t]*const \2, 0x3ec28f5c[^\n]*\n+"
        r"[ \t]*cmpl-float ([vp]\d+), ([vp]\d+), \2\n+"
        r"[ \t]*if-lez \4, )\3(\n+"
        r"[ \t]*const/16 \5, 0x4000\n+"
        r"[ \t]*invoke-virtual \{[vp]\d+, \2, \5\}, Lcom/android/server/display/brightness/BrightnessReason;->addModifier\(FI\)V\n+"
        r"[ \t]*move \5, \2\n+)"
        r"([ \t]*\3)",
        re.MULTILINE,
    )
    m = pattern.search(src)
    if not m:
        raise RuntimeError("LCD Doze brightness clamp block not found in DisplayPowerController.smali")

    head, state_reg, end_label, cmp_reg, bright_reg, cap_body, end_line = (
        m.group(1),
        m.group(2),
        m.group(3),
        m.group(4),
        m.group(5),
        m.group(6),
        m.group(7),
    )
    floor_label = ":zest_lcd_aod_floor"
    replacement = (
        f"{head}{floor_label}"
        f"{cap_body}"
        f"    goto {end_label}\n\n"
        f"    {marker}\n"
        f"    {floor_label}\n"
        f"    const {state_reg}, 0x3d75c28f    # 0.06f\n\n"
        f"    cmpl-float {cmp_reg}, {bright_reg}, {state_reg}\n\n"
        f"    if-gez {cmp_reg}, {end_label}\n\n"
        f"    move {bright_reg}, {state_reg}\n\n"
        f"{end_line}"
    )
    patched = src[: m.start()] + replacement + src[m.end() :]
    with open(path, "w", encoding="utf-8") as f:
        f.write(patched)
    print(f"  - Patched {os.path.relpath(path, services_dir)} (LCD Doze brightness floor 0.06f..0.38f)")


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <decoded-services.jar-dir>", file=sys.stderr)
        return 1
    services_dir = sys.argv[1]
    patch_power_manager_util(services_dir)
    patch_display_power_controller(services_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
