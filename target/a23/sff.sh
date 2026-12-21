# Copyright (c) 2026 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# SEC Floating Feature configuration file for Galaxy A23 (a23)

# Enable seamless refresh rate feature
SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_MODE=2

# Enable extra brightness feature
SEC_FLOATING_FEATURE_LCD_SUPPORT_EXTRA_BRIGHTNESS=TRUE

# Enable Dolby Atmos without Headsets feature
SEC_FLOATING_FEATURE_AUDIO_CONFIG_SOUNDALIVE_VERSION=eq_knob,eq_custom,uhq_switch,uhq_level,adapt,spk_stereo,dvfs_860000,tube,concert

# Enable HighEnd launcher animations (required for app close-to-icon & iOneUi close transitions)
SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE=HighEnd

# Enable Full AOD (Fullscreen AOD + smooth brightness + active AP Doze for live touch on LCD)
SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_AOD_ITEM=aodversion=7,clocktransition,coverboldfont
SEC_FLOATING_FEATURE_LCD_CONFIG_AOD_FULLSCREEN=1
SEC_FLOATING_FEATURE_LCD_CONFIG_AOD_BRIGHTNESS_ANIMATION=1
SEC_FLOATING_FEATURE_LCD_SUPPORT_DOZE_AP_SLEEP=TRUE

# Enable Game Booster Perf Monitor (FPS / Thermal) and Touch Fast Response
SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_GAMEBOOSTER_PERF_MONITOR=TRUE
SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_TOUCH_FAST_RESPONSE=TRUE
SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_GAMEBOOSTER_MANUAL_ROUTINE=TRUE
SEC_FLOATING_FEATURE_GRAPHICS_CONFIG_GAME_DEFAULT_FRAMERATE=90

