.class public Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestControlCenterFragment.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "controlcenter"

.field private static final URI_HAPTIC:Landroid/net/Uri;

.field private static final URI_MAIN:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->notifyChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)Landroid/content/SharedPreferences;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_MAIN:Landroid/net/Uri;

    .line 18
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_HAPTIC:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 11

    .line 66
    const-string v0, "unica_control_center"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindGlobalToggle(Ljava/lang/String;Z)V

    .line 69
    const-string v0, "ios_motion"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 70
    const-string v0, "glass_refract"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 71
    const-string v0, "notif_center"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 72
    const-string v0, "nc_blur"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 73
    const-string v0, "haptic_on"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 74
    const-string v0, "haptic_touch"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 77
    const-string v0, "System Live Blur"

    const-string v1, "Screen Capture Blur"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "backdrop"

    const-string v3, "Backdrop Blur Mode"

    invoke-direct {p0, v1, v3, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 81
    const-string v0, "Click (Short Tap)"

    const-string v1, "Tick (Lightest)"

    const-string v3, "Page (Soft Swell)"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "haptic_style"

    const-string v3, "Haptic Feel"

    invoke-direct {p0, v1, v3, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 85
    const/16 v8, 0x46

    const-string v9, "%"

    const-string v5, "haptic_strength"

    const/4 v6, 0x0

    const/16 v7, 0x64

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 86
    return-void
.end method

.method private bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 14

    .line 134
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    .line 135
    if-nez v7, :cond_7

    return-void

    .line 136
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 137
    if-eqz v0, :cond_12

    invoke-interface {v0, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_13

    :cond_12
    move v0, p4

    .line 138
    :goto_13
    if-ltz v0, :cond_18

    array-length v1, p3

    if-lt v0, v1, :cond_19

    :cond_18
    move v0, p4

    .line 139
    :cond_19
    aget-object v0, p3, v0

    invoke-virtual {v7, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 140
    new-instance v8, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p4

    move-object v4, p3

    move-object v5, p2

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Landroidx/preference/Preference;)V

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 164
    return-void
.end method

.method private bindGlobalToggle(Ljava/lang/String;Z)V
    .registers 8

    .line 89
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 90
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 91
    :cond_9
    check-cast v0, Landroidx/preference/TwoStatePreference;

    .line 92
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 93
    nop

    .line 94
    if-eqz v1, :cond_29

    .line 96
    :try_start_12
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_1c

    move v4, v2

    goto :goto_1d

    :cond_1c
    move v4, v3

    :goto_1d
    invoke-static {v1, p1, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2
    :try_end_21
    .catchall {:try_start_12 .. :try_end_21} :catchall_27

    if-eqz p2, :cond_25

    move p2, v2

    goto :goto_26

    :cond_25
    move p2, v3

    .line 97
    :goto_26
    goto :goto_29

    :catchall_27
    move-exception v1

    goto :goto_26

    .line 99
    :cond_29
    :goto_29
    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 100
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 112
    return-void
.end method

.method private bindPrefToggle(Ljava/lang/String;Z)V
    .registers 6

    .line 115
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 116
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 117
    :cond_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 118
    if-nez v1, :cond_10

    return-void

    .line 119
    :cond_10
    move-object v2, v0

    check-cast v2, Landroidx/preference/TwoStatePreference;

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 120
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$2;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 131
    return-void
.end method

.method private bindSeek(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 167
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 168
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 169
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 170
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 171
    if-eqz v1, :cond_15

    invoke-interface {v1, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    .line 172
    :cond_15
    if-ge p4, p2, :cond_18

    move p4, p2

    .line 173
    :cond_18
    if-le p4, p3, :cond_1b

    move p4, p3

    .line 174
    :cond_1b
    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 175
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 176
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 177
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 178
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;

    invoke-direct {p2, p0, p1, v0, p5}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 191
    return-void
.end method

.method private notifyChanged()V
    .registers 5

    .line 56
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 57
    if-nez v0, :cond_7

    return-void

    .line 59
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_MAIN:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 60
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_HAPTIC:Landroid/net/Uri;

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1b

    goto :goto_1c

    .line 61
    :catchall_1b
    move-exception v0

    :goto_1c
    nop

    .line 62
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .line 51
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 52
    if-eqz v0, :cond_e

    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return-object v0
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 22
    const-string v0, "ZestControlCenter"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 27
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 32
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 33
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 34
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_control_center_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 39
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 40
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V

    .line 41
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 45
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 46
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 47
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V

    .line 48
    return-void
.end method
