.class public Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestIosVolumeFragment.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "zest_ios_volume_prefs"

.field private static final URI_POS:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->notifyChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)Landroid/content/SharedPreferences;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowAppPickerDialog(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->showAppPickerDialog(Landroidx/preference/Preference;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateAppPickerSummary(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->updateAppPickerSummary(Landroidx/preference/Preference;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 26
    const-string v0, "content://com.s23hype.iosvolume.settings/position"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->URI_POS:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 11

    .line 73
    const-string v0, "zest_ios_volume_enabled"

    const/4 v6, 0x1

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindGlobalToggle(Ljava/lang/String;Z)V

    .line 76
    const-string v0, "appVolume"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 77
    const-string v0, "appPackages"

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindAppPicker(Ljava/lang/String;)V

    .line 78
    const-string v0, "showMixerTabs"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 79
    const-string v0, "showSystemVolume"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 80
    const-string v0, "showSoundModes"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 81
    const-string v0, "holdExpand"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 84
    const/4 v7, 0x3

    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "Frosted Glass"

    const/4 v8, 0x0

    aput-object v1, v0, v8

    const-string v1, "Live Blur"

    aput-object v1, v0, v6

    const-string v1, "Liquid Glass"

    const/4 v9, 0x2

    aput-object v1, v0, v9

    const-string v1, "volumeTheme"

    const-string v2, "Volume Bar Material"

    invoke-direct {p0, v1, v2, v0, v9}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 86
    const-string v0, "matchMixer"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 87
    const-string v0, "liquidBlur"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 88
    const-string v0, "bodyRefraction"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 89
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "Subtle"

    aput-object v1, v0, v8

    const-string v1, "Balanced"

    aput-object v1, v0, v6

    const-string v1, "Strong"

    aput-object v1, v0, v9

    const-string v1, "glassStrength"

    const-string v2, "Glass Strength"

    invoke-direct {p0, v1, v2, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 91
    const/16 v4, 0x32

    const-string v5, "%"

    const-string v1, "depthPercent"

    const/4 v2, 0x0

    const/16 v3, 0x64

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindSeekInt(Ljava/lang/String;IIILjava/lang/String;)V

    .line 92
    const/16 v4, 0x23

    const-string v5, "%"

    const-string v1, "tintPercent"

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindSeekInt(Ljava/lang/String;IIILjava/lang/String;)V

    .line 93
    const/16 v4, 0x12

    const-string v5, " dp"

    const-string v1, "blurRadiusDp"

    const/4 v2, 0x4

    const/16 v3, 0x28

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindSeekInt(Ljava/lang/String;IIILjava/lang/String;)V

    .line 94
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Off"

    aput-object v1, v0, v8

    const-string v1, "Soft White"

    aput-object v1, v0, v6

    const-string v1, "Cyan"

    aput-object v1, v0, v9

    const-string v1, "Prism"

    aput-object v1, v0, v7

    const-string v1, "glowStyle"

    const-string v2, "Edge Glow Style"

    invoke-direct {p0, v1, v2, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 96
    const-string v0, "safeGlass"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 97
    const-string v0, "batteryGlass"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 100
    const-string v0, "right"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 101
    const-string v0, "height"

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindHeightSlider(Ljava/lang/String;)V

    .line 102
    const-string v0, "horizontalBar"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 103
    const-string v0, "exactIosBar"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 104
    const-string v0, "compactSize"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 105
    const-string v0, "thinFirst"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 106
    const-string v0, "keepFull"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 107
    const-string v0, "showPercent"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 108
    const-string v0, "volumeTitle"

    invoke-direct {p0, v0, v8}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 109
    const-string v0, "lockscreenBar"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 110
    const-string v0, "stepHaptics"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 111
    const-string v0, "fluidMotion"

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V

    .line 112
    return-void
.end method

.method private bindAppPicker(Ljava/lang/String;)V
    .registers 4

    .line 247
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 248
    if-nez v0, :cond_7

    return-void

    .line 249
    :cond_7
    invoke-direct {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->updateAppPickerSummary(Landroidx/preference/Preference;Ljava/lang/String;)V

    .line 250
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;

    invoke-direct {v1, p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroidx/preference/Preference;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 257
    return-void
.end method

.method private bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 14

    .line 159
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    .line 160
    if-nez v7, :cond_7

    return-void

    .line 161
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_12

    invoke-interface {v0, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_13

    :cond_12
    move v0, p4

    .line 163
    :goto_13
    if-ltz v0, :cond_18

    array-length v1, p3

    if-lt v0, v1, :cond_19

    :cond_18
    move v0, p4

    .line 164
    :cond_19
    aget-object v0, p3, v0

    invoke-virtual {v7, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 165
    new-instance v8, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$3;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p4

    move-object v4, p3

    move-object v5, p2

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Landroidx/preference/Preference;)V

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 189
    return-void
.end method

.method private bindGlobalToggle(Ljava/lang/String;Z)V
    .registers 8

    .line 115
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 116
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 117
    :cond_9
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 118
    nop

    .line 119
    if-eqz v1, :cond_27

    .line 121
    :try_start_10
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_1a

    move v4, v2

    goto :goto_1b

    :cond_1a
    move v4, v3

    :goto_1b
    invoke-static {v1, p1, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2
    :try_end_1f
    .catchall {:try_start_10 .. :try_end_1f} :catchall_25

    if-eqz p2, :cond_23

    move p2, v2

    goto :goto_24

    :cond_23
    move p2, v3

    .line 122
    :goto_24
    goto :goto_27

    :catchall_25
    move-exception v1

    goto :goto_24

    .line 124
    :cond_27
    :goto_27
    move-object v1, v0

    check-cast v1, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v1, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 125
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$1;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 137
    return-void
.end method

.method private bindHeightSlider(Ljava/lang/String;)V
    .registers 6

    .line 219
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 220
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 221
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 222
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 223
    const v2, 0x3ec28f5c    # 0.38f

    if-eqz v1, :cond_18

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 224
    :cond_18
    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 225
    const/16 v2, 0xa

    if-ge v1, v2, :cond_24

    move v1, v2

    .line 226
    :cond_24
    const/16 v3, 0x5a

    if-le v1, v3, :cond_29

    move v1, v3

    .line 227
    :cond_29
    invoke-virtual {v0, v3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 228
    invoke-virtual {v0, v2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 229
    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 230
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 231
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;

    invoke-direct {v1, p0, p1, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;)V

    invoke-virtual {v0, v1}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 244
    return-void
.end method

.method private bindPrefToggle(Ljava/lang/String;Z)V
    .registers 6

    .line 140
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 141
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 142
    :cond_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 143
    if-nez v1, :cond_10

    return-void

    .line 144
    :cond_10
    move-object v2, v0

    check-cast v2, Landroidx/preference/TwoStatePreference;

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 145
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 156
    return-void
.end method

.method private bindSeekInt(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 192
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 193
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 194
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 195
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 196
    if-eqz v1, :cond_15

    invoke-interface {v1, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    .line 197
    :cond_15
    if-ge p4, p2, :cond_18

    move p4, p2

    .line 198
    :cond_18
    if-le p4, p3, :cond_1b

    move p4, p3

    .line 199
    :cond_1b
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 200
    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 201
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 202
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 203
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$4;

    invoke-direct {p2, p0, p1, v0, p5}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 216
    return-void
.end method

.method private notifyChanged()V
    .registers 4

    .line 64
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 65
    if-nez v0, :cond_7

    return-void

    .line 67
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->URI_POS:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_12

    goto :goto_13

    .line 68
    :catchall_12
    move-exception v0

    :goto_13
    nop

    .line 69
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .line 59
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 60
    if-eqz v0, :cond_e

    const-string v1, "zest_ios_volume_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return-object v0
.end method

.method private showAppPickerDialog(Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 14

    .line 267
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 268
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    .line 269
    if-eqz v0, :cond_e0

    if-nez v3, :cond_e

    goto/16 :goto_e0

    .line 270
    :cond_e
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 271
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 272
    const-string v4, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 273
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 275
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 276
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 277
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_31
    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_67

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    .line 278
    iget-object v9, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v9, :cond_43

    goto :goto_31

    .line 279
    :cond_43
    iget-object v9, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 280
    if-eqz v9, :cond_31

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_50

    goto :goto_31

    .line 281
    :cond_50
    invoke-virtual {v7, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 282
    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/String;

    if-eqz v7, :cond_5e

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5f

    :cond_5e
    move-object v7, v9

    :goto_5f
    aput-object v7, v10, v4

    aput-object v9, v10, v8

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    goto :goto_31

    .line 284
    :cond_67
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$7;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$7;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)V

    invoke-static {v5, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 291
    const/4 v7, 0x0

    invoke-interface {v3, p2, v7}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 292
    if-eqz v1, :cond_7d

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    move-object v6, v2

    goto :goto_83

    :cond_7d
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    move-object v6, v1

    .line 293
    :goto_83
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 294
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Z

    .line 295
    move v9, v4

    :goto_90
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_b1

    .line 296
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Ljava/lang/String;

    aget-object v10, v10, v4

    aput-object v10, v1, v9

    .line 297
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Ljava/lang/String;

    aget-object v10, v10, v8

    invoke-interface {v6, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    aput-boolean v10, v2, v9

    .line 295
    add-int/lit8 v9, v9, 0x1

    goto :goto_90

    .line 300
    :cond_b1
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 301
    const-string v0, "App Volume Mixer Apps"

    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v4, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;

    invoke-direct {v4, p0, v5, v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/util/List;Ljava/util/Set;)V

    .line 302
    invoke-virtual {v0, v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v8, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;

    move-object v1, v8

    move-object v2, p0

    move-object v4, p2

    move-object v5, v6

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;Landroidx/preference/Preference;)V

    .line 310
    const p1, 0x104000a

    invoke-virtual {v0, p1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 318
    const/high16 p2, 0x1040000

    invoke-virtual {p1, p2, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 319
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 320
    return-void

    .line 269
    :cond_e0
    :goto_e0
    return-void
.end method

.method private updateAppPickerSummary(Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 5

    .line 260
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 261
    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 262
    :cond_b
    if-eqz v1, :cond_12

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result p2

    goto :goto_13

    :cond_12
    const/4 p2, 0x0

    .line 263
    :goto_13
    if-nez p2, :cond_18

    const-string p2, "Auto (playing apps only)"

    goto :goto_2b

    :cond_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " pinned app(s) + playing apps"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_2b
    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 264
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 30
    const-string v0, "ZestIosVolume"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 35
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 40
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 41
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 42
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_ios_volume_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 47
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindAll()V

    .line 49
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 53
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 54
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 55
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindAll()V

    .line 56
    return-void
.end method
