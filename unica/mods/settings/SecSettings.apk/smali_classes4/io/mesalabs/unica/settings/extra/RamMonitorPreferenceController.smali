.class public Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "RamMonitorPreferenceController.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleObserver;
.implements Lcom/android/settingslib/core/lifecycle/events/OnStart;
.implements Lcom/android/settingslib/core/lifecycle/events/OnStop;
.implements Ljava/lang/Runnable;


# static fields
.field private static final UPDATE_INTERVAL_MS:J = 0x7d0L


# instance fields
.field private volatile mCachedSummary:Ljava/lang/CharSequence;

.field private volatile mCleaning:Z

.field private final mHandler:Landroid/os/Handler;

.field private mPreference:Landroidx/preference/Preference;

.field private volatile mRunning:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmCleaning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Z
    .registers 1

    iget-boolean p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCleaning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroidx/preference/Preference;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRunning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Z
    .registers 1

    iget-boolean p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmCachedSummary(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;Ljava/lang/CharSequence;)V
    .registers 2

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCleaning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;Z)V
    .registers 2

    iput-boolean p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCleaning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomputeRamSummary(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Ljava/lang/CharSequence;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->computeRamSummary()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 29
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    .line 31
    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mRunning:Z

    .line 32
    iput-boolean p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCleaning:Z

    .line 33
    const-string p1, ""

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    .line 37
    return-void
.end method

.method static synthetic access$000(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;
    .registers 1

    .line 26
    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;
    .registers 1

    .line 26
    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;
    .registers 1

    .line 26
    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;
    .registers 1

    .line 26
    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private computeRamSummary()Ljava/lang/CharSequence;
    .registers 7

    .line 75
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 76
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 77
    if-eqz v0, :cond_14

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 78
    :cond_14
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    .line 79
    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 80
    cmp-long v4, v2, v4

    if-lez v4, :cond_2a

    const-wide/16 v4, 0x64

    mul-long/2addr v4, v0

    div-long/2addr v4, v2

    long-to-int v4, v4

    goto :goto_2b

    :cond_2a
    const/4 v4, 0x0

    .line 81
    :goto_2b
    iget-object v5, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v5, v0, v1}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    .line 83
    const-string v2, "string"

    const-string v3, "unica_ram_monitor_summary"

    invoke-static {v2, v3}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 84
    if-eqz v2, :cond_50

    .line 85
    iget-object v3, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 87
    :cond_50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%) \u2022 Tap to clean"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_77
    .catchall {:try_start_0 .. :try_end_77} :catchall_78

    return-object v0

    .line 88
    :catchall_78
    move-exception v0

    .line 89
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    return-object v0
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 3

    .line 41
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 42
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 43
    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 2

    .line 47
    const/4 v0, 0x0

    return v0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .registers 2

    .line 51
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStatusText()Ljava/lang/String;
    .registers 2

    .line 54
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .registers 3

    .line 95
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    .line 96
    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_b

    return-object v0

    .line 97
    :cond_b
    invoke-direct {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->computeRamSummary()Ljava/lang/CharSequence;

    move-result-object v0

    .line 98
    iput-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    .line 99
    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .registers 2

    .line 57
    const/4 v0, 0x0

    return-object v0
.end method

.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 104
    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2f

    .line 107
    :cond_11
    iget-boolean v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCleaning:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    return v1

    .line 108
    :cond_17
    iput-boolean v1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCleaning:Z

    .line 109
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    if-eqz v0, :cond_1f

    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 110
    :cond_1f
    const-string v0, "Cleaning RAM..."

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 111
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;-><init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 175
    return v1

    .line 105
    :cond_2f
    :goto_2f
    const/4 p1, 0x0

    return p1
.end method

.method public isControllable()Z
    .registers 2

    .line 60
    const/4 v0, 0x0

    return v0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 64
    sget-object p1, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p1
.end method

.method public onStart()V
    .registers 2

    .line 180
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mRunning:Z

    .line 181
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 182
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->run()V

    .line 183
    return-void
.end method

.method public onStop()V
    .registers 2

    .line 187
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mRunning:Z

    .line 188
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 189
    return-void
.end method

.method public run()V
    .registers 4

    .line 193
    iget-boolean v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mRunning:Z

    if-nez v0, :cond_5

    return-void

    .line 194
    :cond_5
    iget-boolean v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mCleaning:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    if-eqz v0, :cond_17

    .line 195
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v1, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;-><init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 212
    :cond_17
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 213
    return-void
.end method

.method public runDefaultAction()Z
    .registers 2

    .line 68
    const/4 v0, 0x0

    return v0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .registers 2

    .line 71
    const/4 p1, 0x0

    return-object p1
.end method
