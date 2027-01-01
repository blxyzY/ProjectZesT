.class public Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "CpuGpuTemperaturePreferenceController.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleObserver;
.implements Lcom/android/settingslib/core/lifecycle/events/OnStart;
.implements Lcom/android/settingslib/core/lifecycle/events/OnStop;
.implements Ljava/lang/Runnable;


# static fields
.field private static final UPDATE_INTERVAL_MS:J = 0x7d0L


# instance fields
.field private volatile mCachedSummary:Ljava/lang/CharSequence;

.field private final mHandler:Landroid/os/Handler;

.field private mPreference:Landroidx/preference/Preference;

.field private volatile mRunning:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Landroidx/preference/Preference;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mPreference:Landroidx/preference/Preference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRunning(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Z
    .registers 1

    iget-boolean p0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmCachedSummary(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;Ljava/lang/CharSequence;)V
    .registers 2

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomputeSummary(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Ljava/lang/CharSequence;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->computeSummary()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 26
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    .line 28
    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mRunning:Z

    .line 29
    const-string p1, ""

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    .line 33
    return-void
.end method

.method private computeSummary()Ljava/lang/CharSequence;
    .registers 5

    .line 99
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->readTemperature(II)F

    move-result v1

    .line 100
    const/4 v2, 0x1

    invoke-direct {p0, v2, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->readTemperature(II)F

    move-result v0

    .line 101
    const-string v2, "string"

    const-string v3, "unica_cpu_gpu_temp_summary"

    invoke-static {v2, v3}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 102
    if-eqz v2, :cond_27

    .line 103
    iget-object v3, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->formatTemperature(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->formatTemperature(F)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 105
    :cond_27
    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->formatTemperature(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->formatTemperature(F)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CPU "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", GPU "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private formatTemperature(F)Ljava/lang/String;
    .registers 4

    .line 68
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_18

    .line 69
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%.1f\u00b0C"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 71
    :cond_18
    const-string p1, "N/A"

    return-object p1
.end method

.method private readTemperature(II)F
    .registers 6

    .line 76
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mContext:Landroid/content/Context;

    const-string v2, "hardware_properties"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/HardwarePropertiesManager;

    .line 77
    if-eqz v1, :cond_21

    .line 78
    invoke-virtual {v1, p1, p2}, Landroid/os/HardwarePropertiesManager;->getDeviceTemperatures(II)[F

    move-result-object p2

    .line 79
    if-eqz p2, :cond_21

    array-length v1, p2

    if-lez v1, :cond_21

    const/4 v1, 0x0

    aget v2, p2, v1

    cmpl-float v2, v2, v0

    if-lez v2, :cond_21

    .line 80
    aget p1, p2, v1
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    return p1

    .line 83
    :catchall_20
    move-exception p2

    :cond_21
    nop

    .line 84
    if-nez p1, :cond_27

    .line 85
    const-string p1, "/sys/class/thermal/thermal_zone0/temp"

    goto :goto_29

    .line 86
    :cond_27
    const-string p1, "/sys/class/thermal/thermal_zone1/temp"

    :goto_29
    nop

    .line 87
    :try_start_2a
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_5c

    .line 88
    :try_start_34
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    .line 89
    if-eqz p1, :cond_4e

    .line 90
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_42
    .catchall {:try_start_34 .. :try_end_42} :catchall_52

    .line 91
    const/high16 v1, 0x447a0000    # 1000.0f

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_49

    div-float/2addr p1, v1

    .line 92
    :cond_49
    nop

    .line 94
    :try_start_4a
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V

    .line 92
    return p1

    .line 94
    :cond_4e
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_5c

    goto :goto_5d

    .line 87
    :catchall_52
    move-exception p1

    :try_start_53
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception p2

    :try_start_58
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5b
    throw p1
    :try_end_5c
    .catchall {:try_start_58 .. :try_end_5c} :catchall_5c

    .line 94
    :catchall_5c
    move-exception p1

    .line 95
    :goto_5d
    return v0
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 3

    .line 37
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 38
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 39
    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 2

    .line 42
    const/4 v0, 0x0

    return v0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .registers 2

    .line 45
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStatusText()Ljava/lang/String;
    .registers 2

    .line 48
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .registers 3

    .line 110
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mCachedSummary:Ljava/lang/CharSequence;

    .line 111
    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_b

    return-object v0

    .line 112
    :cond_b
    const-string v0, "..."

    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .registers 2

    .line 51
    const/4 v0, 0x0

    return-object v0
.end method

.method public isControllable()Z
    .registers 2

    .line 54
    const/4 v0, 0x0

    return v0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 58
    sget-object p1, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p1
.end method

.method public onStart()V
    .registers 2

    .line 117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mRunning:Z

    .line 118
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 119
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->run()V

    .line 120
    return-void
.end method

.method public onStop()V
    .registers 2

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mRunning:Z

    .line 125
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 126
    return-void
.end method

.method public run()V
    .registers 4

    .line 130
    iget-boolean v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mRunning:Z

    if-nez v0, :cond_5

    return-void

    .line 131
    :cond_5
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mPreference:Landroidx/preference/Preference;

    if-eqz v0, :cond_13

    .line 132
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v1, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;-><init>(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 149
    :cond_13
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 150
    return-void
.end method

.method public runDefaultAction()Z
    .registers 2

    .line 62
    const/4 v0, 0x0

    return v0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .registers 2

    .line 65
    const/4 p1, 0x0

    return-object p1
.end method
