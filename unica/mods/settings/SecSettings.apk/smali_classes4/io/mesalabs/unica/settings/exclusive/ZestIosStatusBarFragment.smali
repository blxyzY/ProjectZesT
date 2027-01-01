.class public Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestIosStatusBarFragment.java"


# direct methods
.method static bridge synthetic -$$Nest$mrefreshSummaries(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->refreshSummaries()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smreadSystemInt(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 3

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->readSystemInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smwriteSystemInt(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 3

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->writeSystemInt(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindBatteryPctToggle()V
    .registers 7

    .line 55
    const-string v0, "zlauncher_show_battery_pct"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 56
    instance-of v2, v1, Landroidx/preference/TwoStatePreference;

    if-nez v2, :cond_b

    return-void

    .line 57
    :cond_b
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 58
    if-nez v2, :cond_12

    return-void

    .line 59
    :cond_12
    nop

    .line 61
    const/4 v3, 0x1

    :try_start_14
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_27

    .line 63
    goto :goto_29

    :catchall_27
    move-exception v0

    move v0, v3

    .line 64
    :goto_29
    move-object v2, v1

    check-cast v2, Landroidx/preference/TwoStatePreference;

    if-eqz v0, :cond_2f

    goto :goto_30

    :cond_2f
    const/4 v3, 0x0

    :goto_30
    invoke-virtual {v2, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 65
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$1;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 81
    return-void
.end method

.method private bindReset()V
    .registers 3

    .line 143
    const-string v0, "zest_sb_reset"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 144
    if-nez v0, :cond_9

    return-void

    .line 145
    :cond_9
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$3;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 157
    return-void
.end method

.method private bindSlider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V
    .registers 16

    .line 84
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    .line 85
    if-nez v7, :cond_7

    return-void

    .line 86
    :cond_7
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    move-object v1, p0

    move-object v2, p1

    move-object v8, p2

    move v4, p3

    move v5, p4

    move v3, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;Ljava/lang/String;IIILjava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 140
    return-void
.end method

.method private static readSystemInt(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 3

    .line 172
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    .line 173
    :catchall_9
    move-exception p0

    .line 174
    return p2
.end method

.method private refreshSummaries()V
    .registers 7

    .line 160
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 161
    if-nez v0, :cond_7

    return-void

    .line 162
    :cond_7
    const-string v1, "zest_sb_offset_x"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    .line 163
    const-string v3, " dp"

    const/4 v4, 0x0

    if-eqz v2, :cond_2a

    invoke-static {v0, v1, v4}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->readSystemInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 164
    :cond_2a
    const-string v1, "zest_sb_offset_y"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    .line 165
    if-eqz v2, :cond_4a

    invoke-static {v0, v1, v4}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->readSystemInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 166
    :cond_4a
    const-string v1, "zest_sb_scale"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    .line 167
    if-eqz v2, :cond_6e

    const/16 v3, 0x64

    invoke-static {v0, v1, v3}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->readSystemInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 168
    :cond_6e
    return-void
.end method

.method private static writeSystemInt(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 3

    .line 180
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    goto :goto_9

    .line 181
    :catchall_8
    move-exception p0

    :goto_9
    nop

    .line 182
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 22
    const-string v0, "ZestIosStatusBarFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 27
    const/16 v0, 0x2e8

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 3

    .line 32
    const-string v0, "xml"

    const-string v1, "zest_ios_statusbar_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 17

    .line 37
    invoke-super/range {p0 .. p2}, Lcom/android/settings/dashboard/DashboardFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindBatteryPctToggle()V

    .line 39
    const/4 v5, 0x0

    const-string v6, " dp"

    const-string v1, "zest_sb_offset_x"

    const-string v2, "Horizontal Offset (Left / Right)"

    const/16 v3, -0x1e

    const/16 v4, 0x1e

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindSlider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 40
    const/4 v12, 0x0

    const-string v13, " dp"

    const-string v8, "zest_sb_offset_y"

    const-string v9, "Vertical Offset (Up / Down)"

    const/16 v10, -0x14

    const/16 v11, 0x14

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindSlider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 41
    const/16 v12, 0x64

    const-string v13, "%"

    const-string v8, "zest_sb_scale"

    const-string v9, "Status Bar Size (Resize)"

    const/16 v10, 0x46

    const/16 v11, 0x82

    invoke-direct/range {v7 .. v13}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindSlider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 42
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindReset()V

    .line 43
    return-void
.end method

.method public onResume()V
    .registers 2

    .line 47
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 49
    :try_start_3
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 50
    :goto_6
    goto :goto_9

    :catchall_7
    move-exception v0

    goto :goto_6

    .line 51
    :goto_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->refreshSummaries()V

    .line 52
    return-void
.end method
