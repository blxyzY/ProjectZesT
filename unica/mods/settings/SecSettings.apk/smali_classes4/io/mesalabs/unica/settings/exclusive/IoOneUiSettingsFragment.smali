.class public Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "IoOneUiSettingsFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final bindAllPreferences()V
    .locals 9

    const/4 v6, 0x1

    const/4 v7, 0x0

    # Master
    const-string v1, "ioneui_module_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    # Genie toggles
    const-string v1, "ioneui_app_tilt_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_app_tilt_open"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_app_tilt_close"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_app_genie_droplet"
    invoke-virtual {p0, v1, v7}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_app_genie_trajectory"
    invoke-virtual {p0, v1, v7}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    # Genie sliders
    const-string v5, "%"
    const-string v1, "ioneui_app_tilt_reference_strength"
    const/4 v2, 0x0
    const/16 v3, 0xc8
    const/16 v4, 0xc8
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_app_genie_open_speed"
    const/16 v2, 0x32
    const/16 v3, 0xc8
    const/16 v4, 0x42
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_app_genie_close_speed"
    const/16 v2, 0x32
    const/16 v3, 0xc8
    const/16 v4, 0x43
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    # Ba31k spring physics toggles (OFF by default; sub-toggles ON)
    const-string v1, "ioneui_ba31k_enabled"
    invoke-virtual {p0, v1, v7}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_ba31k_open"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_ba31k_close"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_ba31k_genie"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_ba31k_droplet"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_ba31k_app_blur"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    # Ba31k sliders (fluid bouncy defaults: speed 105%, stiffness 105%, damping 82%, bounce 115%)
    const-string v1, "ioneui_ba31k_speed"
    const/16 v2, 0x32
    const/16 v3, 0xc8
    const/16 v4, 0x69
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_ba31k_open_speed"
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_ba31k_close_speed"
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_ba31k_stiffness"
    const/16 v4, 0x69
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_ba31k_damping"
    const/16 v2, 0x28
    const/16 v3, 0x96
    const/16 v4, 0x52
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_ba31k_bounce"
    const/4 v2, 0x0
    const/16 v3, 0xc8
    const/16 v4, 0x73
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    # Home Icon & Wallpaper toggles
    const-string v1, "ioneui_home_icon_anim_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_home_icon_anim_open"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_home_icon_anim_close"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_home_icon_scale"
    const/16 v2, 0x32
    const/16 v3, 0x78
    const/16 v4, 0x58
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v8, " ms"
    const-string v1, "ioneui_home_icon_open_duration"
    const/16 v2, 0x96
    const/16 v3, 0x2bc
    const/16 v4, 0x1a4
    move-object v0, p0
    move-object v5, v8
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_home_icon_close_duration"
    const/16 v4, 0x1e0
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_wallpaper_anim_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_wallpaper_anim_open"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_wallpaper_anim_close"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_home_wp_sync_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v5, "%"
    const-string v1, "ioneui_wallpaper_zoom_scale"
    const/16 v2, 0x64
    const/16 v3, 0x8c
    const/16 v4, 0x70
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_wallpaper_open_duration"
    const/16 v2, 0x96
    const/16 v3, 0x2bc
    const/16 v4, 0x1cc
    move-object v0, p0
    move-object v5, v8
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_wallpaper_close_duration"
    const/16 v4, 0x208
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    # Unlock & No-Target Close
    const-string v1, "ioneui_unlock_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_unlock_include_dock"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_app_unlock_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_unlock_duration"
    const/16 v2, 0x96
    const/16 v3, 0x2bc
    const/16 v4, 0x17c
    move-object v0, p0
    move-object v5, v8
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v5, "%"
    const-string v1, "ioneui_unlock_scale"
    const/16 v2, 0x64
    const/16 v3, 0xfa
    const/16 v4, 0xcd
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_unlock_bounce"
    const/4 v2, 0x0
    const/16 v3, 0x32
    const/16 v4, 0xc
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v1, "ioneui_no_target_close_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_no_target_close_duration_ms"
    const/16 v2, 0x96
    const/16 v3, 0x258
    const/16 v4, 0x168
    move-object v0, p0
    move-object v5, v8
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v5, "%"
    const-string v1, "ioneui_no_target_close_end_scale"
    const/16 v2, 0xa
    const/16 v3, 0x5a
    const/16 v4, 0x25
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v5, " dp"
    const-string v1, "ioneui_no_target_close_corner_dp"
    const/4 v2, 0x0
    const/16 v3, 0x3c
    const/16 v4, 0x24
    move-object v0, p0
    invoke-virtual/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindSlider(Ljava/lang/String;IIILjava/lang/String;)V

    # Frame Pacing & Stability (matches 30s reference video)
    const-string v1, "ioneui_frame_pacing_enabled"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_thermal_pacing"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_high_refresh_pacing"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_anim_blur_opt"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_anim_spring_coalesce"
    invoke-virtual {p0, v1, v7}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_anim_retarget"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_anim_time_dilate"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_anim_shell_fix"
    invoke-virtual {p0, v1, v6}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v1, "ioneui_anim_recents_fix"
    invoke-virtual {p0, v1, v7}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    # Restore to Default button
    const-string v1, "ioneui_restore_default"
    invoke-virtual {p0, v1}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v1
    if-eqz v1, :cond_no_reset
    new-instance v2, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ResetListener;
    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ResetListener;-><init>(Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;)V
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V
    :cond_no_reset
    return-void
.end method

.method public final bindSlider(Ljava/lang/String;IIILjava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    instance-of v2, v1, Landroidx/preference/SeekBarPreference;

    if-nez v2, :cond_1

    return-void

    :cond_1
    check-cast v1, Landroidx/preference/SeekBarPreference;

    invoke-virtual {v1, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    invoke-virtual {v1, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, p1, p4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    const/4 p2, 0x1

    invoke-virtual {v1, v2, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    new-instance p2, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$SliderListener;

    invoke-direct {p2, v0, p1, p5}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$SliderListener;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method

.method public final bindToggle(Ljava/lang/String;Z)V
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p0

    instance-of v1, p0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_1

    return-void

    :cond_1
    check-cast p0, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz p2, :cond_2

    move p2, v2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    invoke-static {v1, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {p0, v2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    new-instance p2, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;

    invoke-direct {p2, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method

.method public final getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "IoOneUiSettingsFragment"

    return-object p0
.end method

.method public final getMetricsCategory()I
    .locals 0

    const/16 p0, 0x2e8

    return p0
.end method

.method public getPreferenceScreenResId()I
    .locals 1

    const-string p0, "xml"

    const-string v0, "unica_ioneui_settings"

    invoke-static {p0, v0}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/settings/SettingsPreferenceFragment;->setAnimationAllowed(Z)V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindAllPreferences()V

    return-void
.end method

.method public onResume()V
    .locals 0

    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindAllPreferences()V

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    return-void
.end method

.method public final restoreDefaults()V
    .locals 5

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    # Boolean toggles = 1
    const-string v4, "ioneui_module_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_app_tilt_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_app_tilt_open"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_app_tilt_close"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_open"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_close"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_genie"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_droplet"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_app_blur"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_home_icon_anim_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_home_icon_anim_open"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_home_icon_anim_close"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_wallpaper_anim_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_wallpaper_anim_open"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_wallpaper_anim_close"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_home_wp_sync_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_unlock_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_unlock_include_dock"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_app_unlock_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_no_target_close_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_frame_pacing_enabled"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_high_refresh_pacing"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_anim_blur_opt"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_anim_retarget"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_anim_time_dilate"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_anim_shell_fix"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    # Thermal pacing = 1 (battery & thermal friendly)
    const-string v4, "ioneui_thermal_pacing"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_frame_pacing_thermal_throttle"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    # Boolean toggles = 0
    const-string v4, "ioneui_anim_spring_coalesce"
    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_anim_recents_fix"
    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_app_genie_droplet"
    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_app_genie_trajectory"
    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_enabled"
    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    # Sliders (Custom Genie & Ba31k Defaults)
    const/16 v2, 0xc8
    const-string v4, "ioneui_app_tilt_reference_strength"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x42
    const-string v4, "ioneui_app_genie_open_speed"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x43
    const-string v4, "ioneui_app_genie_close_speed"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x69
    const-string v4, "ioneui_ba31k_speed"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_open_speed"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_close_speed"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v4, "ioneui_ba31k_stiffness"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x73
    const-string v4, "ioneui_ba31k_bounce"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x52
    const-string v4, "ioneui_ba31k_damping"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const/16 v2, 0x58
    const-string v4, "ioneui_home_icon_scale"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x1a4
    const-string v4, "ioneui_home_icon_open_duration"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x1e0
    const-string v4, "ioneui_home_icon_close_duration"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x70
    const-string v4, "ioneui_wallpaper_zoom_scale"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x1cc
    const-string v4, "ioneui_wallpaper_open_duration"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x208
    const-string v4, "ioneui_wallpaper_close_duration"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x17c
    const-string v4, "ioneui_unlock_duration"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0xcd
    const-string v4, "ioneui_unlock_scale"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0xc
    const-string v4, "ioneui_unlock_bounce"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x168
    const-string v4, "ioneui_no_target_close_duration_ms"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x25
    const-string v4, "ioneui_no_target_close_end_scale"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x24
    const-string v4, "ioneui_no_target_close_corner_dp"
    invoke-static {v1, v4, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    # Refresh UI controls immediately
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindAllPreferences()V

    # Restart One UI Home so spring defaults apply immediately
    :try_start_0
    const-string v1, "activity"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager;
    if-eqz v1, :cond_1
    const-string v2, "com.sec.android.app.launcher"
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->forceStopPackage(Ljava/lang/String;)V
    :cond_1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v1, "iOneUi restored to default spring preset"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
