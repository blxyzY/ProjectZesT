.class public Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestDynamicIslandFragment.java"


# static fields
.field private static final KEY_CONFIG:Ljava/lang/String; = "unica_dynamic_island_config"

.field private static final KEY_MASTER:Ljava/lang/String; = "unica_dynamic_island"

.field private static final URI_CHANGED:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mreadConfig(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readConfig()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mwriteConfig(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Lorg/json/JSONObject;)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->writeConfig(Lorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetURI_CHANGED()Landroid/net/Uri;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-string v0, "content://dev.android.dynamicisland.s23lab.settings/changed"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 10

    .line 70
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindMaster()V

    .line 73
    const-string v0, "heads_up_island"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 74
    const-string v0, "all_notifications_island"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 75
    const-string v0, "always_visible_island"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 76
    const-string v0, "auto_open_cards"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 77
    const-string v0, "foreground_notifications"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 80
    const-string v0, "event_charging"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 81
    const-string v0, "charging_percent_ring"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 82
    const-string v0, "charging_info"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 83
    const-string v0, "event_bluetooth"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 84
    const-string v0, "event_headset"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 85
    const-string v0, "event_ringer"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 86
    const-string v0, "event_toggles"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 89
    const-string v0, "ambient_glow"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 90
    const-string v0, "ambient_glow_album"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 91
    const-string v0, "ambient_glow_music_only"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 92
    const/16 v7, 0x41

    const-string v8, "%"

    const-string v4, "ambient_glow_strength"

    const/4 v5, 0x0

    const/16 v6, 0x64

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 93
    const-string v0, "compact_color_icons"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 94
    const/16 v7, 0x1c

    const-string v8, " dp"

    const-string v4, "card_corner_radius_dp"

    const/16 v5, 0x10

    const/16 v6, 0x2c

    invoke-direct/range {v3 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 95
    const-string v0, "hide_battery_icon"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 96
    const-string v0, "haptics"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonToggle(Ljava/lang/String;Z)V

    .line 97
    return-void
.end method

.method private bindJsonSeek(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 146
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 147
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 148
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 149
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readConfig()Lorg/json/JSONObject;

    move-result-object v1

    .line 150
    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    .line 151
    if-ge p4, p2, :cond_16

    move p4, p2

    .line 152
    :cond_16
    if-le p4, p3, :cond_19

    move p4, p3

    .line 153
    :cond_19
    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 154
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 155
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 156
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 157
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;

    invoke-direct {p2, p0, p1, v0, p5}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 172
    return-void
.end method

.method private bindJsonToggle(Ljava/lang/String;Z)V
    .registers 6

    .line 126
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 127
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 128
    :cond_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readConfig()Lorg/json/JSONObject;

    move-result-object v1

    .line 129
    move-object v2, v0

    check-cast v2, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 130
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 143
    return-void
.end method

.method private bindMaster()V
    .registers 5

    .line 100
    const-string v0, "unica_dynamic_island"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 101
    instance-of v2, v1, Landroidx/preference/TwoStatePreference;

    if-nez v2, :cond_b

    return-void

    .line 102
    :cond_b
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 103
    nop

    .line 104
    const/4 v3, 0x1

    if-eqz v2, :cond_23

    .line 106
    :try_start_13
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_21

    if-eqz v0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v0, 0x0

    move v3, v0

    .line 107
    :goto_20
    goto :goto_23

    :catchall_21
    move-exception v0

    goto :goto_20

    .line 109
    :cond_23
    :goto_23
    move-object v0, v1

    check-cast v0, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v0, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 110
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)V

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 123
    return-void
.end method

.method private readConfig()Lorg/json/JSONObject;
    .registers 3

    .line 49
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 50
    if-nez v0, :cond_c

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0

    .line 52
    :cond_c
    :try_start_c
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island_config"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_25

    .line 54
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_24

    return-object v1

    .line 56
    :catchall_24
    move-exception v0

    :cond_25
    nop

    .line 57
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private writeConfig(Lorg/json/JSONObject;)V
    .registers 5

    .line 61
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 62
    if-nez v0, :cond_7

    return-void

    .line 64
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_dynamic_island_config"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 65
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_1f

    goto :goto_20

    .line 66
    :catchall_1f
    move-exception p1

    :goto_20
    nop

    .line 67
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 20
    const-string v0, "ZestDynamicIsland"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 25
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 30
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 31
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 32
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_dynamic_island_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 37
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    .line 39
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 43
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 44
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 45
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    .line 46
    return-void
.end method
