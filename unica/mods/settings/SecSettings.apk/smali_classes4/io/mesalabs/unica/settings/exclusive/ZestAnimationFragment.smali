.class public Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestAnimationFragment.java"


# static fields
.field private static final SPEED_LABELS:[Ljava/lang/String;

.field private static final STYLE_LABELS:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mupdateSpeedSummary(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->updateSpeedSummary()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStyleSummary(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->updateStyleSummary()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetSPEED_LABELS()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->SPEED_LABELS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSTYLE_LABELS()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->STYLE_LABELS:[Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 15
    const-string v0, "iOS 18"

    const-string v1, "iOS 26"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->STYLE_LABELS:[Ljava/lang/String;

    .line 20
    const-string v0, "Fast (0.75x)"

    const-string v1, "Instant (0.55x)"

    const-string v2, "Slow (1.25x)"

    const-string v3, "Balanced (1.05x)"

    const-string v4, "Crisp (0.90x)"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->SPEED_LABELS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindSecureToggle(Ljava/lang/String;I)V
    .registers 5

    .line 65
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 66
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 67
    :cond_9
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 68
    if-nez v1, :cond_10

    return-void

    .line 69
    :cond_10
    nop

    .line 71
    :try_start_11
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p1, p2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1a

    goto :goto_1b

    .line 72
    :catchall_1a
    move-exception v1

    :goto_1b
    nop

    .line 73
    move-object v1, v0

    check-cast v1, Landroidx/preference/TwoStatePreference;

    if-eqz p2, :cond_23

    const/4 p2, 0x1

    goto :goto_24

    :cond_23
    const/4 p2, 0x0

    :goto_24
    invoke-virtual {v1, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 74
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 90
    return-void
.end method

.method private bindSpeedPicker()V
    .registers 3

    .line 138
    const-string v0, "zlauncher_speed"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 139
    if-nez v0, :cond_9

    return-void

    .line 140
    :cond_9
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 167
    return-void
.end method

.method private bindStylePicker()V
    .registers 3

    .line 93
    const-string v0, "zlauncher_anim_style"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 94
    if-nez v0, :cond_9

    return-void

    .line 95
    :cond_9
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 123
    return-void
.end method

.method private updateSpeedSummary()V
    .registers 5

    .line 170
    const-string v0, "zlauncher_speed"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 171
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 172
    if-eqz v0, :cond_2f

    if-nez v1, :cond_f

    goto :goto_2f

    .line 173
    :cond_f
    nop

    .line 175
    const/4 v2, 0x2

    :try_start_11
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "zlauncher_speed_preset"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_1c

    .line 176
    goto :goto_1e

    :catchall_1c
    move-exception v1

    move v1, v2

    .line 177
    :goto_1e
    if-ltz v1, :cond_27

    sget-object v3, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->SPEED_LABELS:[Ljava/lang/String;

    array-length v3, v3

    if-lt v1, v3, :cond_26

    goto :goto_27

    :cond_26
    move v2, v1

    .line 178
    :cond_27
    :goto_27
    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->SPEED_LABELS:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 179
    return-void

    .line 172
    :cond_2f
    :goto_2f
    return-void
.end method

.method private updateStyleSummary()V
    .registers 5

    .line 126
    const-string v0, "zlauncher_anim_style"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 127
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 128
    if-eqz v1, :cond_2d

    if-nez v2, :cond_f

    goto :goto_2d

    .line 129
    :cond_f
    nop

    .line 131
    const/4 v3, 0x0

    :try_start_11
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1a

    .line 132
    goto :goto_1c

    :catchall_1a
    move-exception v0

    move v0, v3

    .line 133
    :goto_1c
    if-ltz v0, :cond_25

    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->STYLE_LABELS:[Ljava/lang/String;

    array-length v2, v2

    if-lt v0, v2, :cond_24

    goto :goto_25

    :cond_24
    move v3, v0

    .line 134
    :cond_25
    :goto_25
    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->STYLE_LABELS:[Ljava/lang/String;

    aget-object v0, v0, v3

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 135
    return-void

    .line 128
    :cond_2d
    :goto_2d
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 30
    const-string v0, "ZestAnimationFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 35
    const/16 v0, 0x2e8

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 3

    .line 40
    const-string v0, "xml"

    const-string v1, "zest_animation_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 3

    .line 45
    invoke-super {p0, p1, p2}, Lcom/android/settings/dashboard/DashboardFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    .line 46
    const-string p1, "zlauncher_enabled"

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSecureToggle(Ljava/lang/String;I)V

    .line 47
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindStylePicker()V

    .line 48
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSpeedPicker()V

    .line 49
    const-string p1, "zlauncher_unlock_anim"

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSecureToggle(Ljava/lang/String;I)V

    .line 50
    const-string p1, "zlauncher_stacked_recents"

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSecureToggle(Ljava/lang/String;I)V

    .line 51
    const-string p1, "zlauncher_no_home_blur"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSecureToggle(Ljava/lang/String;I)V

    .line 52
    return-void
.end method

.method public onResume()V
    .registers 2

    .line 56
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 58
    :try_start_3
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 59
    :goto_6
    goto :goto_9

    :catchall_7
    move-exception v0

    goto :goto_6

    .line 60
    :goto_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->updateStyleSummary()V

    .line 61
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->updateSpeedSummary()V

    .line 62
    return-void
.end method

.method public static restartPackage(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_ret

    if-nez p1, :cond_try

    :cond_ret
    return-void

    :cond_try
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_end

    invoke-virtual {v0, p1}, Landroid/app/ActivityManager;->forceStopPackage(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    :cond_end
    return-void
.end method
