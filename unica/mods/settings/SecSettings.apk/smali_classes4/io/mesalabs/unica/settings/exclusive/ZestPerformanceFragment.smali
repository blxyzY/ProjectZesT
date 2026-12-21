.class public Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestPerformanceFragment.java"


# static fields
.field private static final PROP_COOLING:Ljava/lang/String; = "persist.sys.zest.cooling_mode"

.field private static final PROP_DISABLE_THERMAL:Ljava/lang/String; = "persist.sys.zest.disable_thermal"

.field private static final PROP_DROP_CACHES:Ljava/lang/String; = "sys.zest.drop_caches"

.field private static final PROP_STABLE_PING:Ljava/lang/String; = "persist.sys.zest.stable_ping"


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mPollTask:Ljava/lang/Runnable;

.field private mPolling:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPolling(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)Z
    .registers 1

    iget-boolean p0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPolling:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mcleanRamNow(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->cleanRamNow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoast(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLiveMonitors(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->updateLiveMonitors()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetProp(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 24
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mHandler:Landroid/os/Handler;

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPolling:Z

    .line 32
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPollTask:Ljava/lang/Runnable;

    return-void
.end method

.method private bindAll()V
    .registers 6

    .line 82
    const-string v0, "zest_perf_ram_monitor"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 83
    if-eqz v0, :cond_10

    .line 84
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 93
    :cond_10
    const-string v0, "zest_perf_stable_ping"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/TwoStatePreference;

    .line 94
    const-string v1, "0"

    const-string v2, "1"

    if-eqz v0, :cond_33

    .line 95
    const-string v3, "persist.sys.zest.stable_ping"

    invoke-static {v3, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 96
    new-instance v3, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$3;

    invoke-direct {v3, p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 107
    :cond_33
    const-string v0, "zest_perf_touch_responsive"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/TwoStatePreference;

    if-eqz v0, :cond_zest_touch_end

    const-string v3, "persist.sys.zest.touch_responsive"

    invoke-static {v3, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    new-instance v3, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;

    invoke-direct {v3, p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    :cond_zest_touch_end
    const-string v0, "zest_perf_cooling_mode"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/TwoStatePreference;

    .line 108
    const-string v3, "zest_perf_disable_thermal"

    invoke-virtual {p0, v3}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/TwoStatePreference;

    .line 110
    if-eqz v0, :cond_5a

    .line 111
    const-string v4, "persist.sys.zest.cooling_mode"

    invoke-static {v4, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 112
    new-instance v4, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$4;

    invoke-direct {v4, p0, v3}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;Landroidx/preference/TwoStatePreference;)V

    invoke-virtual {v0, v4}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 127
    :cond_5a
    if-eqz v3, :cond_71

    .line 128
    const-string v4, "persist.sys.zest.disable_thermal"

    invoke-static {v4, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v3, v1}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 129
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;

    invoke-direct {v1, p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;Landroidx/preference/TwoStatePreference;)V

    invoke-virtual {v3, v1}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 144
    :cond_71
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->updateLiveMonitors()V

    .line 145
    return-void
.end method

.method private buildRamSummary(Landroid/content/Context;)Ljava/lang/String;
    .registers 13

    .line 175
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 176
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 177
    if-eqz p1, :cond_7d

    .line 178
    invoke-virtual {p1, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 179
    iget-wide v1, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-double v1, v1

    const-wide/high16 v3, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v1, v3

    .line 180
    iget-wide v5, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    long-to-double v5, v5

    div-double/2addr v5, v3

    .line 181
    const-wide/16 v3, 0x0

    sub-double v7, v1, v5

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .line 182
    iget-wide v7, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v9, 0x0

    cmp-long p1, v7, v9

    if-lez p1, :cond_36

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v7, v3

    div-double/2addr v7, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int p1, v7

    goto :goto_37

    :cond_36
    const/4 p1, 0x0

    .line 183
    :goto_37
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->readSwapUsedMb()J

    move-result-wide v7

    .line 184
    cmp-long v0, v7, v9

    if-lez v0, :cond_60

    .line 185
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "Used: %.2f / %.2f GB (%d%%) \u2022 Free: %.2f GB \u2022 ZRAM: %d MB (tap to clean)"

    .line 187
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v3, v1, p1, v2, v4}, [Ljava/lang/Object;

    move-result-object p1

    .line 185
    invoke-static {v0, v9, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 189
    :cond_60
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "Used: %.2f / %.2f GB (%d%%) \u2022 Free: %.2f GB (tap to clean)"

    .line 191
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v3, v1, p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    .line 189
    invoke-static {v0, v7, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_7c
    .catchall {:try_start_0 .. :try_end_7c} :catchall_7e

    return-object p1

    .line 194
    :cond_7d
    goto :goto_7f

    .line 193
    :catchall_7e
    move-exception p1

    .line 195
    :goto_7f
    const-string p1, "Unavailable"

    return-object p1
.end method

.method private buildTempSummary(Landroid/content/Context;)Ljava/lang/String;
    .registers 13

    .line 235
    nop

    .line 236
    nop

    .line 237
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/class/thermal"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 238
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 239
    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, -0x40800000    # -1.0f

    if-eqz v0, :cond_cb

    .line 240
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v2

    move v6, v5

    :goto_17
    if-ge v4, v3, :cond_cd

    aget-object v7, v0, v4

    .line 241
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 242
    const-string v9, "thermal_zone"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_29

    goto/16 :goto_c7

    .line 243
    :cond_29
    new-instance v8, Ljava/io/File;

    const-string v9, "type"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 244
    new-instance v9, Ljava/io/File;

    const-string v10, "temp"

    invoke-direct {v9, v7, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v9}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    .line 245
    if-eqz v8, :cond_c7

    if-nez v7, :cond_45

    goto/16 :goto_c7

    .line 246
    :cond_45
    invoke-static {v7}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->parseTempCelsius(Ljava/lang/String;)F

    move-result v7

    .line 247
    cmpg-float v9, v7, v1

    if-ltz v9, :cond_c7

    const/high16 v9, 0x42fa0000    # 125.0f

    cmpl-float v9, v7, v9

    if-lez v9, :cond_55

    goto/16 :goto_c7

    .line 248
    :cond_55
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 249
    const-string v9, "gpu"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_c2

    const-string v9, "gpuss"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_c2

    const-string v9, "adreno"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_74

    goto :goto_c2

    .line 251
    :cond_74
    const-string v9, "cpu"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    const-string v9, "cpuss"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    const-string v9, "silver"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    .line 252
    const-string v9, "gold"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    const-string v9, "prime"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    const-string v9, "big"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    .line 253
    const-string v9, "little"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    const-string v9, "soc"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_bc

    const-string v9, "tsens"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_c7

    .line 254
    :cond_bc
    cmpl-float v8, v7, v5

    if-lez v8, :cond_c7

    move v5, v7

    goto :goto_c7

    .line 250
    :cond_c2
    :goto_c2
    cmpl-float v8, v7, v6

    if-lez v8, :cond_c7

    move v6, v7

    .line 240
    :cond_c7
    :goto_c7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_17

    .line 239
    :cond_cb
    move v5, v2

    move v6, v5

    .line 259
    :cond_cd
    nop

    .line 261
    :try_start_ce
    new-instance v0, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p1

    .line 262
    if-eqz p1, :cond_e8

    .line 263
    const-string v0, "temperature"

    const/4 v3, -0x1

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1
    :try_end_e3
    .catchall {:try_start_ce .. :try_end_e3} :catchall_e9

    .line 264
    if-lez p1, :cond_e8

    int-to-float p1, p1

    div-float/2addr p1, v1

    move v2, p1

    .line 267
    :cond_e8
    goto :goto_ea

    .line 266
    :catchall_e9
    move-exception p1

    .line 269
    :goto_ea
    const/4 p1, 0x0

    cmpg-float v0, v5, p1

    if-gez v0, :cond_f7

    cmpl-float v0, v2, p1

    if-lez v0, :cond_f7

    const/high16 v0, 0x40800000    # 4.0f

    add-float v5, v2, v0

    .line 270
    :cond_f7
    cmpg-float v0, v6, p1

    if-gez v0, :cond_10f

    cmpl-float v0, v5, p1

    if-lez v0, :cond_10f

    cmpl-float v0, v2, p1

    if-lez v0, :cond_105

    move v0, v2

    goto :goto_107

    :cond_105
    const/high16 v0, 0x41c80000    # 25.0f

    :goto_107
    const/high16 v1, 0x40000000    # 2.0f

    sub-float v1, v5, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 272
    :cond_10f
    cmpl-float v0, v5, p1

    const-string v1, "%.1f\u00b0C"

    const-string v3, "N/A"

    if-lez v0, :cond_126

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_127

    :cond_126
    move-object v0, v3

    .line 273
    :goto_127
    cmpl-float v4, v6, p1

    if-lez v4, :cond_13a

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v1, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_13b

    :cond_13a
    move-object v4, v3

    .line 274
    :goto_13b
    cmpl-float p1, v2, p1

    if-lez p1, :cond_14d

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 275
    :cond_14d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CPU: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "  \u2022  GPU: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "  \u2022  Battery: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private cleanRamNow()V
    .registers 5

    .line 148
    const-string v0, "sys.zest.drop_caches"

    const-string v1, "1"

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    const-string v0, "Cleaning RAM caches..."

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->toast(Ljava/lang/String;)V

    .line 150
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mHandler:Landroid/os/Handler;

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 156
    return-void
.end method

.method private static getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 314
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 315
    const-string v1, "get"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 316
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_28

    .line 317
    if-eqz p0, :cond_27

    move-object p1, p0

    :cond_27
    return-object p1

    .line 318
    :catchall_28
    move-exception p0

    .line 319
    return-object p1
.end method

.method private static parseMeminfoKb(Ljava/lang/String;)J
    .registers 4

    .line 225
    const-string v0, "[^0-9]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 226
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_11

    return-wide v1

    .line 228
    :cond_11
    :try_start_11
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_16

    return-wide v0

    .line 229
    :catchall_16
    move-exception p0

    .line 230
    return-wide v1
.end method

.method private static parseTempCelsius(Ljava/lang/String;)F
    .registers 3

    .line 280
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_1b

    .line 281
    const/high16 v0, 0x447a0000    # 1000.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_10

    div-float/2addr p0, v0

    return p0

    .line 282
    :cond_10
    const/high16 v0, 0x43480000    # 200.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_1a

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p0, v0

    return p0

    .line 283
    :cond_1a
    return p0

    .line 284
    :catchall_1b
    move-exception p0

    .line 285
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method private static readFirstLine(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 290
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_37

    .line 291
    :cond_e
    nop

    .line 293
    :try_start_f
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_2c

    .line 294
    :try_start_19
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 295
    if-eqz p0, :cond_23

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_2a

    .line 299
    :cond_23
    nop

    .line 300
    :try_start_24
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_29

    :catchall_28
    move-exception p0

    .line 295
    :goto_29
    return-object v1

    .line 296
    :catchall_2a
    move-exception p0

    goto :goto_2e

    :catchall_2c
    move-exception p0

    move-object v0, v1

    .line 297
    :goto_2e
    nop

    .line 299
    if-eqz v0, :cond_36

    .line 300
    :try_start_31
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_36

    :catchall_35
    move-exception p0

    .line 297
    :cond_36
    :goto_36
    return-object v1

    .line 290
    :cond_37
    :goto_37
    return-object v1
.end method

.method private readSwapUsedMb()J
    .registers 10

    .line 199
    nop

    .line 201
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/meminfo"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_4c

    .line 202
    nop

    .line 203
    move-wide v4, v0

    move-wide v6, v4

    .line 205
    :cond_13
    :goto_13
    :try_start_13
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 206
    const-string v8, "SwapTotal:"

    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_26

    .line 207
    invoke-static {v2}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->parseMeminfoKb(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_13

    .line 208
    :cond_26
    const-string v8, "SwapFree:"

    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 209
    invoke-static {v2}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->parseMeminfoKb(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_13

    .line 212
    :cond_33
    cmp-long v2, v4, v6

    if-lez v2, :cond_42

    .line 213
    sub-long/2addr v4, v6

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6
    :try_end_3b
    .catchall {:try_start_13 .. :try_end_3b} :catchall_49

    .line 217
    nop

    .line 218
    :try_start_3c
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_41

    :catchall_40
    move-exception v0

    .line 213
    :goto_41
    return-wide v4

    .line 217
    :cond_42
    nop

    .line 218
    :try_start_43
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_52

    :catchall_47
    move-exception v2

    goto :goto_52

    .line 215
    :catchall_49
    move-exception v2

    move-object v2, v3

    goto :goto_4d

    :catchall_4c
    move-exception v3

    .line 217
    :goto_4d
    if-eqz v2, :cond_52

    .line 218
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_52
    .catchall {:try_start_43 .. :try_end_52} :catchall_47

    .line 221
    :cond_52
    :goto_52
    return-wide v0
.end method

.method private static setProp(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 325
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 326
    const-string v1, "set"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 327
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 328
    :catchall_22
    move-exception p0

    :goto_23
    nop

    .line 329
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 4

    .line 306
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 307
    if-eqz v0, :cond_e

    .line 308
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 310
    :cond_e
    return-void
.end method

.method private updateLiveMonitors()V
    .registers 4

    .line 159
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 160
    if-nez v0, :cond_7

    return-void

    .line 162
    :cond_7
    const-string v1, "zest_perf_ram_monitor"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 163
    if-eqz v1, :cond_16

    .line 164
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->buildRamSummary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 167
    :cond_16
    const-string v1, "zest_perf_temp_monitor"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 168
    if-eqz v1, :cond_25

    .line 169
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->buildTempSummary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 171
    :cond_25
    return-void
.end method


# virtual methods
.method protected getLogTag()Ljava/lang/String;
    .registers 2

    .line 43
    const-string v0, "ZestPerformanceFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 48
    const/4 v0, 0x0

    return v0
.end method

.method protected getPreferenceScreenResId()I
    .registers 5

    .line 53
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 54
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 55
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_performance_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 60
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 61
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->bindAll()V

    .line 62
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 76
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPolling:Z

    .line 77
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 78
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onDestroy()V

    .line 79
    return-void
.end method

.method public onResume()V
    .registers 3

    .line 66
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 67
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 68
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->bindAll()V

    .line 69
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPolling:Z

    .line 70
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 71
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->mPollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    return-void
.end method
