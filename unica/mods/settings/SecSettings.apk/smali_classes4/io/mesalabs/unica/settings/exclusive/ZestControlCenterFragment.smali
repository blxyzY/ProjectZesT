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

    .line 20
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_MAIN:Landroid/net/Uri;

    .line 21
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_HAPTIC:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 11

    .line 82
    const-string v0, "unica_control_center"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindGlobalToggle(Ljava/lang/String;Z)V

    .line 85
    const-string v0, "ios_motion"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 86
    const-string v0, "glass_refract"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 87
    const-string v0, "notif_center"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 88
    const-string v0, "nc_blur"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 89
    const-string v0, "haptic_on"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 90
    const-string v0, "haptic_touch"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 93
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const-string v4, "System Live Blur"

    aput-object v4, v3, v2

    const-string v4, "Screen Capture Blur"

    aput-object v4, v3, v1

    const-string v4, "backdrop"

    const-string v5, "Backdrop Blur Mode"

    invoke-direct {p0, v4, v5, v3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 97
    const/4 v3, 0x7

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "System Default"

    aput-object v4, v3, v2

    const-string v4, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    aput-object v4, v3, v1

    const-string v4, "English"

    aput-object v4, v3, v0

    const-string v4, "Espa\u00f1ol"

    const/4 v5, 0x3

    aput-object v4, v3, v5

    const/4 v4, 0x4

    const-string v6, "Portugu\u00eas"

    aput-object v6, v3, v4

    const/4 v4, 0x5

    const-string v6, "Bahasa Indonesia"

    aput-object v6, v3, v4

    const/4 v4, 0x6

    const-string v6, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    aput-object v6, v3, v4

    const-string v4, "lang"

    const-string v6, "Panel Language"

    invoke-direct {p0, v4, v6, v3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 101
    new-array v3, v5, [Ljava/lang/String;

    const-string v4, "Page (Soft Swell)"

    aput-object v4, v3, v2

    const-string v4, "Click (Short Tap)"

    aput-object v4, v3, v1

    const-string v1, "Tick (Lightest)"

    aput-object v1, v3, v0

    const-string v0, "haptic_style"

    const-string v1, "Haptic Feel"

    invoke-direct {p0, v0, v1, v3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 105
    const/16 v8, 0x64

    const-string v9, "%"

    const-string v5, "haptic_strength"

    const/16 v6, 0xa

    const/16 v7, 0xc8

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 108
    const-string v0, "haptic_try"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 109
    if-eqz v0, :cond_94

    .line 110
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 129
    :cond_94
    const-string v0, "open_cc_editor"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 130
    if-eqz v0, :cond_a4

    .line 131
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 147
    :cond_a4
    return-void
.end method

.method private bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 14

    .line 195
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    .line 196
    if-nez v7, :cond_7

    return-void

    .line 197
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 198
    if-eqz v0, :cond_12

    invoke-interface {v0, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_13

    :cond_12
    move v0, p4

    .line 199
    :goto_13
    if-ltz v0, :cond_18

    array-length v1, p3

    if-lt v0, v1, :cond_19

    :cond_18
    move v0, p4

    .line 200
    :cond_19
    aget-object v0, p3, v0

    invoke-virtual {v7, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 201
    new-instance v8, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$5;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p4

    move-object v4, p3

    move-object v5, p2

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Landroidx/preference/Preference;)V

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 225
    return-void
.end method

.method private bindGlobalToggle(Ljava/lang/String;Z)V
    .registers 8

    .line 150
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 151
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 152
    :cond_9
    check-cast v0, Landroidx/preference/TwoStatePreference;

    .line 153
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 154
    nop

    .line 155
    if-eqz v1, :cond_29

    .line 157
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

    .line 158
    :goto_26
    goto :goto_29

    :catchall_27
    move-exception v1

    goto :goto_26

    .line 160
    :cond_29
    :goto_29
    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 161
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 173
    return-void
.end method

.method private bindPrefIntToggle(Ljava/lang/String;Z)V
    .registers 6

    .line 176
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 177
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 178
    :cond_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 179
    if-nez v1, :cond_10

    return-void

    .line 180
    :cond_10
    move-object v2, v0

    check-cast v2, Landroidx/preference/TwoStatePreference;

    invoke-direct {p0, v1, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->readIntBool(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 181
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 192
    return-void
.end method

.method private bindSeek(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 228
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 229
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 230
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 231
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 232
    if-eqz v1, :cond_15

    invoke-interface {v1, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    .line 233
    :cond_15
    if-ge p4, p2, :cond_18

    move p4, p2

    .line 234
    :cond_18
    if-le p4, p3, :cond_1b

    move p4, p3

    .line 235
    :cond_1b
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 236
    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 237
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 238
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 239
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;

    invoke-direct {p2, p0, p1, v0, p5}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 252
    return-void
.end method

.method private notifyChanged()V
    .registers 5

    .line 59
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 60
    if-nez v0, :cond_7

    return-void

    .line 62
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_MAIN:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 63
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_HAPTIC:Landroid/net/Uri;

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1b

    goto :goto_1c

    .line 64
    :catchall_1b
    move-exception v0

    :goto_1c
    nop

    .line 65
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .line 54
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 55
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

.method private readIntBool(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z
    .registers 7

    .line 69
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_6

    move v2, v0

    goto :goto_7

    :cond_6
    move v2, v1

    :goto_7
    :try_start_7
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_b} :catch_10

    if-eqz p1, :cond_e

    goto :goto_f

    :cond_e
    move v0, v1

    :goto_f
    return v0

    .line 70
    :catch_10
    move-exception v0

    .line 71
    nop

    .line 73
    :try_start_12
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_17

    .line 74
    :goto_16
    goto :goto_19

    :catchall_17
    move-exception v0

    goto :goto_16

    .line 75
    :goto_19
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 76
    return p3
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 25
    const-string v0, "ZestControlCenter"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 30
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 35
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 36
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 37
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

    .line 42
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V

    .line 44
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 48
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 49
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 50
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V

    .line 51
    return-void
.end method
