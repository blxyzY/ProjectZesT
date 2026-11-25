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

.method public final getPreferenceScreenResId()I
    .locals 1

    const-string p0, "xml"

    const-string v0, "unica_ioneui_settings"

    invoke-static {p0, v0}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->setAnimationAllowed(Z)V

    const-string v0, "ioneui_module_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_app_tilt_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_unlock_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_app_unlock_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_home_icon_anim_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_wallpaper_anim_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_no_target_close_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v0, "ioneui_frame_pacing_enabled"

    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    const/4 v1, 0x0

    const-string v0, "ioneui_ba31k_enabled"

    invoke-virtual {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->bindToggle(Ljava/lang/String;Z)V

    return-void
.end method
