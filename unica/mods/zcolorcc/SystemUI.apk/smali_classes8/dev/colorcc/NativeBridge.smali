.class public final Ldev/colorcc/NativeBridge;
.super Ljava/lang/Object;
.source "NativeBridge.java"


# static fields
.field private static final HOOKS:[Ldev/colorcc/MethodHook;

.field private static volatile sAdapter:Ljava/lang/Object;

.field private static volatile sAttached:Z

.field private static volatile sCachedEnabled:Z

.field private static volatile sHost:Ljava/lang/Object;

.field private static volatile sInitialized:Z

.field private static volatile sLastCheckMs:J

.field private static volatile sQsContainer:Landroid/view/ViewGroup;

.field private static volatile sSceneVM:Ljava/lang/Object;

.field private static volatile sSplitHelper:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x21

    new-array v0, v0, [Ldev/colorcc/MethodHook;

    sput-object v0, Ldev/colorcc/NativeBridge;->HOOKS:[Ldev/colorcc/MethodHook;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized ensureInit()V
    .locals 4

    const-class v0, Ldev/colorcc/NativeBridge;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Ldev/colorcc/NativeBridge;->sInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-object v1, Ldev/colorcc/NativeBridge;->HOOKS:[Ldev/colorcc/MethodHook;

    const/4 v2, 0x3

    new-instance v3, Ldev/colorcc/Hook$3;

    invoke-direct {v3}, Ldev/colorcc/Hook$3;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x4

    new-instance v3, Ldev/colorcc/Hook$4;

    invoke-direct {v3}, Ldev/colorcc/Hook$4;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x5

    new-instance v3, Ldev/colorcc/Hook$5;

    invoke-direct {v3}, Ldev/colorcc/Hook$5;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x6

    new-instance v3, Ldev/colorcc/Hook$6;

    invoke-direct {v3}, Ldev/colorcc/Hook$6;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x7

    new-instance v3, Ldev/colorcc/Hook$7;

    invoke-direct {v3}, Ldev/colorcc/Hook$7;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x8

    new-instance v3, Ldev/colorcc/Hook$8;

    invoke-direct {v3}, Ldev/colorcc/Hook$8;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x9

    new-instance v3, Ldev/colorcc/Hook$9;

    invoke-direct {v3}, Ldev/colorcc/Hook$9;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xa

    new-instance v3, Ldev/colorcc/Hook$10;

    invoke-direct {v3}, Ldev/colorcc/Hook$10;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xb

    new-instance v3, Ldev/colorcc/Hook$11;

    invoke-direct {v3}, Ldev/colorcc/Hook$11;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xc

    new-instance v3, Ldev/colorcc/Hook$12;

    invoke-direct {v3}, Ldev/colorcc/Hook$12;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xd

    new-instance v3, Ldev/colorcc/Hook$13;

    invoke-direct {v3}, Ldev/colorcc/Hook$13;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xe

    new-instance v3, Ldev/colorcc/Hook$14;

    invoke-direct {v3}, Ldev/colorcc/Hook$14;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xf

    new-instance v3, Ldev/colorcc/Hook$15;

    invoke-direct {v3}, Ldev/colorcc/Hook$15;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x10

    new-instance v3, Ldev/colorcc/Hook$16;

    invoke-direct {v3}, Ldev/colorcc/Hook$16;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x11

    new-instance v3, Ldev/colorcc/Hook$17;

    invoke-direct {v3}, Ldev/colorcc/Hook$17;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x12

    new-instance v3, Ldev/colorcc/Hook$18;

    invoke-direct {v3}, Ldev/colorcc/Hook$18;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x13

    new-instance v3, Ldev/colorcc/Hook$19;

    invoke-direct {v3}, Ldev/colorcc/Hook$19;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x14

    new-instance v3, Ldev/colorcc/Hook$20;

    invoke-direct {v3}, Ldev/colorcc/Hook$20;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x15

    new-instance v3, Ldev/colorcc/Hook$21;

    invoke-direct {v3}, Ldev/colorcc/Hook$21;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x16

    new-instance v3, Ldev/colorcc/Hook$22;

    invoke-direct {v3}, Ldev/colorcc/Hook$22;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x17

    new-instance v3, Ldev/colorcc/Hook$23;

    invoke-direct {v3}, Ldev/colorcc/Hook$23;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x18

    new-instance v3, Ldev/colorcc/Hook$24;

    invoke-direct {v3}, Ldev/colorcc/Hook$24;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x19

    new-instance v3, Ldev/colorcc/Hook$25;

    invoke-direct {v3}, Ldev/colorcc/Hook$25;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    new-instance v3, Ldev/colorcc/Hook$26;

    invoke-direct {v3}, Ldev/colorcc/Hook$26;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    new-instance v3, Ldev/colorcc/Hook$27;

    invoke-direct {v3}, Ldev/colorcc/Hook$27;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    new-instance v3, Ldev/colorcc/Hook$28;

    invoke-direct {v3}, Ldev/colorcc/Hook$28;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1d

    new-instance v3, Ldev/colorcc/Hook$29;

    invoke-direct {v3}, Ldev/colorcc/Hook$29;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1e

    new-instance v3, Ldev/colorcc/Hook$30;

    invoke-direct {v3}, Ldev/colorcc/Hook$30;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1f

    new-instance v3, Ldev/colorcc/Hook$31;

    invoke-direct {v3}, Ldev/colorcc/Hook$31;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x20

    new-instance v3, Ldev/colorcc/Hook$32;

    invoke-direct {v3}, Ldev/colorcc/Hook$32;-><init>()V

    aput-object v3, v1, v2

    const/4 v1, 0x1

    sput-boolean v1, Ldev/colorcc/NativeBridge;->sInitialized:Z

    # Replay any constructor references captured while ColorCC was OFF
    sget-object v1, Ldev/colorcc/NativeBridge;->sHost:Ljava/lang/Object;

    if-eqz v1, :cond_sync1

    const/4 v2, 0x3

    invoke-static {v2, v1}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_sync1
    sget-object v1, Ldev/colorcc/NativeBridge;->sAdapter:Ljava/lang/Object;

    if-eqz v1, :cond_sync2

    const/4 v2, 0x4

    invoke-static {v2, v1}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_sync2
    sget-object v1, Ldev/colorcc/NativeBridge;->sSplitHelper:Ljava/lang/Object;

    if-eqz v1, :cond_sync3

    const/4 v2, 0x5

    invoke-static {v2, v1}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_sync3
    sget-object v1, Ldev/colorcc/NativeBridge;->sSceneVM:Ljava/lang/Object;

    if-eqz v1, :cond_sync4

    const/16 v2, 0xc

    invoke-static {v2, v1}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_sync4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static isEnabled()Z
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/colorcc/NativeBridge;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    sget-boolean v0, Ldev/colorcc/NativeBridge;->sCachedEnabled:Z

    return v0

    :cond_0
    sput-wide v0, Ldev/colorcc/NativeBridge;->sLastCheckMs:J

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "unica_colorcc"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    const-string v2, "unica_control_center"

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    :cond_2
    :goto_0
    sput-boolean v0, Ldev/colorcc/NativeBridge;->sCachedEnabled:Z

    if-eqz v0, :cond_3

    sget-boolean v1, Ldev/colorcc/NativeBridge;->sAttached:Z

    if-nez v1, :cond_3

    sget-object v1, Ldev/colorcc/NativeBridge;->sQsContainer:Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v2, v3, :cond_3

    const/4 v2, 0x1

    sput-boolean v2, Ldev/colorcc/NativeBridge;->sAttached:Z

    const/16 v2, 0x20

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v3}, Ldev/colorcc/NativeBridge;->afterForce(ILdev/colorcc/MethodHook$Param;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;

    :cond_3
    return v0
.end method

.method public static onQSHost(Ljava/lang/Object;)V
    .locals 1

    sput-object p0, Ldev/colorcc/NativeBridge;->sHost:Ljava/lang/Object;

    sget-boolean v0, Ldev/colorcc/NativeBridge;->sInitialized:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    invoke-static {v0, p0}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static onAdapter(Ljava/lang/Object;)V
    .locals 1

    sput-object p0, Ldev/colorcc/NativeBridge;->sAdapter:Ljava/lang/Object;

    sget-boolean v0, Ldev/colorcc/NativeBridge;->sInitialized:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    invoke-static {v0, p0}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static onSplitHelper(Ljava/lang/Object;)V
    .locals 1

    sput-object p0, Ldev/colorcc/NativeBridge;->sSplitHelper:Ljava/lang/Object;

    sget-boolean v0, Ldev/colorcc/NativeBridge;->sInitialized:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    invoke-static {v0, p0}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static onSceneVM(Ljava/lang/Object;)V
    .locals 1

    sput-object p0, Ldev/colorcc/NativeBridge;->sSceneVM:Ljava/lang/Object;

    sget-boolean v0, Ldev/colorcc/NativeBridge;->sInitialized:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    invoke-static {v0, p0}, Ldev/colorcc/NativeBridge;->dispatchConstructed(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private static dispatchConstructed(ILjava/lang/Object;)V
    .locals 3

    :try_start_0
    sget-object v0, Ldev/colorcc/NativeBridge;->HOOKS:[Ldev/colorcc/MethodHook;

    aget-object v0, v0, p0

    if-eqz v0, :cond_0

    new-instance v1, Ldev/colorcc/MethodHook$Param;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Ldev/colorcc/MethodHook$Param;-><init>(Ljava/lang/Object;[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ldev/colorcc/MethodHook;->afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "ColorCC"

    const-string v2, "dispatchConstructed error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static onQsContainerInflated(Landroid/view/ViewGroup;)V
    .locals 2

    sput-object p0, Ldev/colorcc/NativeBridge;->sQsContainer:Landroid/view/ViewGroup;

    invoke-static {}, Ldev/colorcc/NativeBridge;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Ldev/colorcc/NativeBridge;->sAttached:Z

    const/16 v0, 0x20

    const/4 v1, 0x0

    invoke-static {v0, v1, p0, v1, v1}, Ldev/colorcc/NativeBridge;->afterForce(ILdev/colorcc/MethodHook$Param;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;

    :cond_0
    return-void
.end method

.method public static before(ILjava/lang/Object;[Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;
    .locals 3

    const/4 v0, 0x0

    invoke-static {}, Ldev/colorcc/NativeBridge;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Ldev/colorcc/NativeBridge;->ensureInit()V

    sget-object v1, Ldev/colorcc/NativeBridge;->HOOKS:[Ldev/colorcc/MethodHook;

    aget-object v1, v1, p0

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    new-instance v2, Ldev/colorcc/MethodHook$Param;

    invoke-direct {v2, p1, p2}, Ldev/colorcc/MethodHook$Param;-><init>(Ljava/lang/Object;[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ldev/colorcc/MethodHook;->beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v1

    const-string v2, "ColorCC"

    const-string v0, "before hook error"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public static after(ILdev/colorcc/MethodHook$Param;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;
    .locals 1

    invoke-static {}, Ldev/colorcc/NativeBridge;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Ldev/colorcc/NativeBridge;->afterForce(ILdev/colorcc/MethodHook$Param;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;

    move-result-object v0

    return-object v0
.end method

.method private static afterForce(ILdev/colorcc/MethodHook$Param;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)Ldev/colorcc/MethodHook$Param;
    .locals 2

    :try_start_0
    invoke-static {}, Ldev/colorcc/NativeBridge;->ensureInit()V

    sget-object v0, Ldev/colorcc/NativeBridge;->HOOKS:[Ldev/colorcc/MethodHook;

    aget-object v0, v0, p0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    new-instance p1, Ldev/colorcc/MethodHook$Param;

    invoke-direct {p1, p2, p3}, Ldev/colorcc/MethodHook$Param;-><init>(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_1
    iput-object p4, p1, Ldev/colorcc/MethodHook$Param;->result:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ldev/colorcc/MethodHook;->afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    const-string p2, "ColorCC"

    const-string p3, "after hook error"

    invoke-static {p2, p3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p1
.end method
