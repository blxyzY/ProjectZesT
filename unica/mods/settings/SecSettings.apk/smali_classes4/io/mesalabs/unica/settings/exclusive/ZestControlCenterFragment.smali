.class public Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestControlCenterFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$ToggleListener;,
        Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;,
        Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeClick;,
        Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeDialogClick;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final bindAllPreferences()V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "unica_control_center"

    invoke-virtual {p0, v2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v2, "unica_cc_liquid_glass"

    invoke-virtual {p0, v2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v2, "unica_cc_tile_blur"

    invoke-virtual {p0, v2, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v2, "unica_cc_chromatic"

    invoke-virtual {p0, v2, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v2, "unica_cc_show_settings_btn"

    invoke-virtual {p0, v2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindToggle(Ljava/lang/String;Z)V

    const-string v2, "unica_cc_ios_motion"

    invoke-virtual {p0, v2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindToggle(Ljava/lang/String;Z)V

    # Blur radius slider (1..10, default 3)
    const-string v2, "unica_cc_blur_radius"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    instance-of v4, v3, Landroidx/preference/SeekBarPreference;

    if-eqz v4, :cond_blur_mode

    check-cast v3, Landroidx/preference/SeekBarPreference;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    const/4 v4, 0x3

    invoke-virtual {p0, v2, v4}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->readGlobalInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x1

    if-ge v4, v5, :cond_clamp_hi

    const/4 v4, 0x1

    :cond_clamp_hi
    const/16 v5, 0xa

    if-le v4, v5, :cond_set_seek

    const/16 v4, 0xa

    :cond_set_seek
    invoke-virtual {v3, v4}, Landroidx/preference/SeekBarPreference;->setValue(I)V

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    new-instance v5, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;

    invoke-direct {v5, p0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    :cond_blur_mode
    const-string v2, "unica_cc_blur_mode"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    if-eqz v3, :cond_done

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->updateBlurModeSummary()V

    new-instance v4, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeClick;

    invoke-direct {v4, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeClick;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v3, v4}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    :cond_done
    return-void
.end method

.method public final bindToggle(Ljava/lang/String;Z)V
    .locals 3

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_0

    return-void

    :cond_0
    check-cast v0, Landroidx/preference/TwoStatePreference;

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    invoke-virtual {p0, p1, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->readGlobalInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_2

    const/4 v1, 0x1

    :cond_2
    invoke-virtual {v0, v1}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$ToggleListener;

    invoke-direct {v1, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$ToggleListener;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method

.method public final getLogTag()Ljava/lang/String;
    .locals 1

    const-string v0, "ZestControlCenterFragment"

    return-object v0
.end method

.method public final getMetricsCategory()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final getPreferenceScreenResId()I
    .locals 4

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "zest_control_center_settings"

    const-string v3, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object p2
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAllPreferences()V

    return-void
.end method

.method public final onResume()V
    .locals 0

    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAllPreferences()V

    return-void
.end method

.method public final readGlobalInt(Ljava/lang/String;I)I
    .locals 2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return p2

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return p2
.end method

.method public final showBlurModeDialog()V
    .locals 5

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const-string v3, "zest_cc_blur_mode_system"

    const-string v4, "System Live Blur"

    invoke-virtual {p0, v3, v4}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "zest_cc_blur_mode_off"

    const-string v4, "Off (Solid - Battery Saver)"

    invoke-virtual {p0, v3, v4}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "zest_cc_blur_mode_light"

    const-string v4, "Light Blur (Recommended)"

    invoke-virtual {p0, v3, v4}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "unica_cc_blur_mode"

    const/4 v3, 0x2

    invoke-virtual {p0, v2, v3}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->readGlobalInt(Ljava/lang/String;I)I

    move-result v2

    if-ltz v2, :cond_1

    if-le v2, v3, :cond_2

    :cond_1
    const/4 v2, 0x2

    :cond_2
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "zest_cc_blur_mode_title"

    const-string v4, "Background Blur Mode"

    invoke-virtual {p0, v0, v4}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeDialogClick;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeDialogClick;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v3, v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {v3, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public final updateBlurModeSummary()V
    .locals 4

    const-string v0, "unica_cc_blur_mode"

    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->readGlobalInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_1

    const-string v2, "zest_cc_blur_mode_system"

    const-string v3, "System Live Blur"

    invoke-virtual {p0, v2, v3}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    const-string v2, "zest_cc_blur_mode_off"

    const-string v3, "Off (Solid - Battery Saver)"

    invoke-virtual {p0, v2, v3}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const-string v2, "zest_cc_blur_mode_light"

    const-string v3, "Light Blur (Recommended)"

    invoke-virtual {p0, v2, v3}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getResString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final writeGlobalInt(Ljava/lang/String;I)V
    .locals 1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
