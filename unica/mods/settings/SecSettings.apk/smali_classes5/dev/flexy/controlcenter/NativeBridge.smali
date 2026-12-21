.class public final Ldev/flexy/controlcenter/NativeBridge;
.super Ljava/lang/Object;
.source "NativeBridge.java"


# static fields
.field private static final CTOR_HOOKS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/robv/android/xposed/XC_MethodHook;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final EMPTY_ARGS:[Ljava/lang/Object;

.field private static final KEY:Ljava/lang/String; = "unica_control_center"

.field private static final MAIN:Landroid/os/Handler;

.field private static final METHOD_HOOKS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/robv/android/xposed/XC_MethodHook;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile context:Landroid/content/Context;

.field private static volatile initialized:Z

.field private static volatile observing:Z

.field public static volatile realSplitState:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NativeBridge;->MAIN:Landroid/os/Handler;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NativeBridge;->CTOR_HOOKS:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NativeBridge;->METHOD_HOOKS:Ljava/util/Map;

    .line 30
    const/4 v0, 0x1

    sput v0, Ldev/flexy/controlcenter/NativeBridge;->realSplitState:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method private static dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    .line 190
    const-class v0, Ldev/flexy/controlcenter/NativeBridge;

    monitor-enter v0

    .line 191
    :try_start_0
    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->METHOD_HOOKS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 192
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 193
    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 196
    :cond_0
    new-instance v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    invoke-direct {v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;-><init>()V

    .line 197
    iput-object p1, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 198
    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    sget-object p2, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    :goto_0
    iput-object p2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 199
    invoke-virtual {v0, p3}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setInitialResult(Ljava/lang/Object;)V

    .line 200
    const/4 p1, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_2

    .line 202
    :try_start_1
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/robv/android/xposed/XC_MethodHook;

    invoke-virtual {p2, v0}, Lde/robv/android/xposed/XC_MethodHook;->callAfter(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 205
    goto :goto_2

    .line 203
    :catchall_0
    move-exception p2

    .line 204
    const-string p3, "ControlCenter"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "after hook "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p3, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 200
    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 207
    :cond_2
    return-void

    .line 194
    :cond_3
    :goto_3
    return-void

    .line 192
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;
    .locals 6

    .line 161
    const-class v0, Ldev/flexy/controlcenter/NativeBridge;

    monitor-enter v0

    .line 162
    :try_start_0
    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->METHOD_HOOKS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 163
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 164
    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_4

    .line 167
    :cond_0
    new-instance v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    invoke-direct {v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;-><init>()V

    .line 168
    iput-object p1, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 169
    if-eqz p2, :cond_1

    move-object v2, p2

    goto :goto_0

    :cond_1
    sget-object v2, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    :goto_0
    iput-object v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 170
    const-string v2, "#handleMessage"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    array-length v2, p2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_2

    aget-object p2, p2, v3

    instance-of p2, p2, Landroid/os/Message;

    if-eqz p2, :cond_2

    .line 172
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p2, "nativeOriginal_handleMessage"

    new-array v2, v4, [Ljava/lang/Class;

    const-class v5, Landroid/os/Message;

    aput-object v5, v2, v3

    invoke-virtual {p1, p2, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 173
    invoke-virtual {p1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 174
    iput-object p1, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    goto :goto_1

    .line 175
    :catchall_0
    move-exception p1

    .line 178
    :cond_2
    :goto_1
    nop

    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_3

    .line 180
    :try_start_2
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/robv/android/xposed/XC_MethodHook;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook;->callBefore(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 183
    goto :goto_3

    .line 181
    :catchall_1
    move-exception p1

    .line 182
    const-string p2, "ControlCenter"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "before hook "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 178
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 185
    :cond_3
    return-object v0

    .line 165
    :cond_4
    :goto_4
    const/4 p0, 0x0

    return-object p0

    .line 163
    :catchall_2
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method

.method private static dispatchCtor(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 5

    .line 141
    const-class v0, Ldev/flexy/controlcenter/NativeBridge;

    monitor-enter v0

    .line 142
    :try_start_0
    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->CTOR_HOOKS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 143
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 144
    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 147
    :cond_0
    new-instance v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    invoke-direct {v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;-><init>()V

    .line 148
    iput-object p1, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 149
    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    sget-object p2, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    :goto_0
    iput-object p2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 150
    const/4 p1, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_2

    .line 152
    :try_start_1
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/robv/android/xposed/XC_MethodHook;

    invoke-virtual {p2, v0}, Lde/robv/android/xposed/XC_MethodHook;->callAfter(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    goto :goto_2

    .line 153
    :catchall_0
    move-exception p2

    .line 154
    const-string v2, "ControlCenter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ctor hook "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 150
    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 157
    :cond_2
    return-void

    .line 145
    :cond_3
    :goto_3
    return-void

    .line 143
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static ensureInitialized(Ljava/lang/Object;)V
    .locals 3

    .line 62
    sget-boolean v0, Ldev/flexy/controlcenter/NativeBridge;->initialized:Z

    if-eqz v0, :cond_0

    .line 63
    return-void

    .line 65
    :cond_0
    const-class v0, Ldev/flexy/controlcenter/NativeBridge;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-boolean v1, Ldev/flexy/controlcenter/NativeBridge;->initialized:Z

    if-eqz v1, :cond_1

    .line 67
    monitor-exit v0

    return-void

    .line 69
    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/NativeBridge;->initialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 71
    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-class p0, Ldev/flexy/controlcenter/NativeBridge;

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    .line 72
    new-instance v1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    invoke-direct {v1}, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;-><init>()V

    .line 73
    const-string v2, "com.android.systemui"

    iput-object v2, v1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    .line 74
    const-string v2, "com.android.systemui"

    iput-object v2, v1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->processName:Ljava/lang/String;

    .line 75
    iput-object p0, v1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    .line 76
    new-instance p0, Ldev/flexy/controlcenter/Entry;

    invoke-direct {p0}, Ldev/flexy/controlcenter/Entry;-><init>()V

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/Entry;->handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    goto :goto_1

    .line 77
    :catchall_0
    move-exception p0

    .line 78
    :try_start_2
    const-string v1, "ControlCenter"

    const-string v2, "NativeBridge init failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    :goto_1
    monitor-exit v0

    .line 81
    return-void

    .line 80
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static filterSplitState(Landroid/view/View;I)I
    .locals 0

    .line 126
    sput p1, Ldev/flexy/controlcenter/NativeBridge;->realSplitState:I

    .line 127
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    :goto_0
    return p1
.end method

.method public static isEnabled()Z
    .locals 5

    .line 84
    sget-object v0, Ldev/flexy/controlcenter/NativeBridge;->context:Landroid/content/Context;

    .line 85
    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    if-nez v0, :cond_app_ok

    return v1

    :cond_app_ok
    sput-object v0, Ldev/flexy/controlcenter/NativeBridge;->context:Landroid/content/Context;

    .line 89
    :cond_0
    sget-boolean v2, Ldev/flexy/controlcenter/NativeBridge;->observing:Z

    if-nez v2, :cond_obs_ok

    sput-boolean v1, Ldev/flexy/controlcenter/NativeBridge;->observing:Z

    :try_start_obs
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_control_center"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    new-instance v3, Ldev/flexy/controlcenter/NativeBridge$1;

    sget-object v4, Ldev/flexy/controlcenter/NativeBridge;->MAIN:Landroid/os/Handler;

    invoke-direct {v3, v4}, Ldev/flexy/controlcenter/NativeBridge$1;-><init>(Landroid/os/Handler;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    const-string v2, "unica_notif_center"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_obs
    .catchall {:try_start_obs .. :try_end_obs} :catchall_obs

    :catchall_obs
    :cond_obs_ok
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "unica_control_center"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    return v2

    :cond_1
    const/4 v0, 0x0

    return v0

    .line 90
    :catchall_0
    move-exception v0

    .line 91
    return v1
.end method

.method public static onAttachComposeView(Ljava/lang/Object;)V
    .locals 3

    .line 253
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 254
    sget-object v0, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "com.android.systemui.samsung.quicksetting.SecQSPanelCompose#attachComposeView"

    invoke-static {v2, p0, v0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 260
    return-void
.end method

.method public static onBackRequested(Ljava/lang/Object;)Z
    .locals 3

    .line 240
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isAnyEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 241
    return v1

    .line 243
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 244
    const-string v0, "com.android.systemui.back.domain.interactor.BackActionInteractor#onBackRequested"

    sget-object v2, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    invoke-static {v0, p0, v2}, Ldev/flexy/controlcenter/NativeBridge;->dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    move-result-object p0

    .line 249
    if-eqz p0, :cond_1

    iget-boolean v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->returnEarly:Z

    if-eqz v0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static onBlurFraction(Ljava/lang/Object;FLjava/lang/Object;)V
    .locals 1

    .line 358
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 359
    nop

    .line 362
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 359
    const-string p2, "com.android.systemui.blur.ui.viewbinder.SecPanelWindowBlurBinder#setFraction"

    const/4 v0, 0x0

    invoke-static {p2, p0, p1, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 365
    return-void
.end method

.method public static onConstructed(Ljava/lang/Object;)V
    .locals 2

    .line 210
    if-nez p0, :cond_0

    .line 211
    return-void

    .line 213
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 214
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 215
    const-string v1, "com.android.systemui.shade.ShadeHeaderController"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 216
    const-string v1, "header"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 217
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchCtor(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 218
    goto :goto_0

    .line 219
    :cond_1
    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchCtor(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 221
    :goto_0
    return-void
.end method

.method public static onGetSemBlurInfoBuilder(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 1

    .line 368
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 369
    nop

    .line 372
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 369
    const-string v0, "com.android.systemui.blur.domain.interactor.SecPanelWindowBlurInteractor#getSemBlurInfoBuilder"

    invoke-static {v0, p0, p1, p2}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 375
    return-void
.end method

.method public static onHeaderInterceptTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 303
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isAnyEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 304
    return v1

    .line 306
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 307
    const-string v0, "com.android.systemui.qs.SecQuickStatusBarHeader#onInterceptTouchEvent"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p0, p1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    move-result-object p0

    .line 312
    if-eqz p0, :cond_1

    iget-boolean p1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->returnEarly:Z

    if-eqz p1, :cond_1

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static onInstall(Landroid/view/ViewGroup;)V
    .locals 3

    .line 96
    if-nez p0, :cond_0

    .line 97
    return-void

    .line 99
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 100
    if-eqz p0, :cond_2

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 102
    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    sput-object p0, Ldev/flexy/controlcenter/NativeBridge;->context:Landroid/content/Context;

    .line 103
    sget-object p0, Ldev/flexy/controlcenter/NativeBridge;->context:Landroid/content/Context;

    .line 104
    sget-boolean p0, Ldev/flexy/controlcenter/NativeBridge;->observing:Z

    if-nez p0, :cond_2

    .line 105
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/NativeBridge;->observing:Z

    .line 107
    :try_start_0
    sget-object p0, Ldev/flexy/controlcenter/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_control_center"

    .line 108
    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NativeBridge$1;

    sget-object v2, Ldev/flexy/controlcenter/NativeBridge;->MAIN:Landroid/os/Handler;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/NativeBridge$1;-><init>(Landroid/os/Handler;)V

    .line 107
    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    const-string v0, "unica_notif_center"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    goto :goto_0

    .line 117
    :catchall_0
    move-exception p0

    .line 118
    const-string v0, "ControlCenter"

    const-string v1, "NativeBridge observer failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    :cond_2
    :goto_0
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_3

    sget p0, Ldev/flexy/controlcenter/NativeBridge;->realSplitState:I

    goto :goto_1

    :cond_3
    const/4 p0, 0x3

    :goto_1
    sput p0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    .line 123
    return-void
.end method

.method public static onKeyguardUpdateMonitorConstructed(Ljava/lang/Object;)V
    .locals 2

    .line 224
    if-nez p0, :cond_0

    .line 225
    return-void

    .line 227
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 228
    const-string v0, "com.android.keyguard.KeyguardUpdateMonitor"

    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchCtor(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 229
    return-void
.end method

.method public static onNotifyKeyguardState(Ljava/lang/Object;ZZ)V
    .locals 1

    .line 326
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 327
    nop

    .line 330
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 327
    const-string p2, "com.android.systemui.statusbar.policy.KeyguardStateControllerImpl#notifyKeyguardState"

    const/4 v0, 0x0

    invoke-static {p2, p0, p1, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 333
    return-void
.end method

.method public static onOverScrollAmount(Ljava/lang/Object;F)F
    .locals 2

    .line 391
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isAnyEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 392
    return p1

    .line 394
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 395
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 396
    const-string v1, "com.android.systemui.qs.animator.PanelSplitOpenAnimator#setOverScrollAmount"

    invoke-static {v1, p0, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    .line 401
    const/4 p0, 0x0

    aget-object v1, v0, p0

    instance-of v1, v1, Ljava/lang/Float;

    if-eqz v1, :cond_1

    aget-object p0, v0, p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    :cond_1
    return p1
.end method

.method public static onPanelExpansionChanged(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 283
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 284
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "com.android.systemui.shade.SecPanelSplitHelper#onPanelExpansionChanged"

    invoke-static {v1, p0, p1, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 290
    return-void
.end method

.method public static onQSTileConstructed(Ljava/lang/Object;)V
    .locals 2

    .line 232
    if-nez p0, :cond_0

    .line 233
    return-void

    .line 235
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 236
    const-string v0, "com.android.systemui.qs.tileimpl.QSTileImpl"

    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchCtor(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 237
    return-void
.end method

.method public static onRootVisibility(Landroid/view/View;I)V
    .locals 2

    .line 263
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 264
    nop

    .line 267
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 264
    const-string v0, "com.android.systemui.samsung.quicksetting.view.SecQSPanelComposeRoot#setVisibility"

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 270
    return-void
.end method

.method public static onScreenshotMessage(Ljava/lang/Object;Landroid/os/Message;)Z
    .locals 3

    .line 378
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isAnyEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 381
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 383
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#handleMessage"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 382
    invoke-static {v0, p0, p1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    move-result-object p0

    .line 387
    if-eqz p0, :cond_1

    iget-boolean p1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->returnEarly:Z

    if-eqz p1, :cond_1

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 379
    :cond_2
    :goto_0
    return v1
.end method

.method public static onSetSlideFraction(Ljava/lang/Object;F)V
    .locals 2

    .line 293
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 294
    nop

    .line 297
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 294
    const-string v0, "com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter#setSlideFraction"

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 300
    return-void
.end method

.method public static onSetTileSpec(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 425
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 426
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "com.android.systemui.qs.tileimpl.QSTileImpl#setTileSpec"

    invoke-static {v1, p0, p1, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 432
    return-void
.end method

.method public static onShadeState(Ljava/lang/Object;I)V
    .locals 2

    .line 348
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 349
    nop

    .line 352
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 349
    const-string v0, "com.android.systemui.shade.ShadeExpansionStateManager#updateStateInternal"

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 355
    return-void
.end method

.method public static onStatusBarState(Ljava/lang/Object;IZ)V
    .locals 1

    .line 316
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 317
    nop

    .line 320
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 317
    const-string p2, "com.android.systemui.statusbar.StatusBarStateControllerImpl#setState"

    const/4 v0, 0x0

    invoke-static {p2, p0, p1, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 323
    return-void
.end method

.method public static onStatusBarTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 1

    .line 336
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isAnyEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 337
    return-void

    .line 339
    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 340
    const-string v0, "com.android.systemui.statusbar.phone.PhoneStatusBarView#onTouchEvent"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p0, p1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    .line 345
    return-void
.end method

.method public static onUpdatePanelVisibility(Ljava/lang/Object;)V
    .locals 3

    .line 273
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 274
    sget-object v0, Ldev/flexy/controlcenter/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "com.android.systemui.shade.SecPanelSplitHelper#updatePanelVisibility"

    invoke-static {v2, p0, v0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 280
    return-void
.end method

.method public static onUpdateZenMode(Ljava/lang/Object;I)V
    .locals 2

    .line 415
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 416
    nop

    .line 419
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 416
    const-string v0, "com.android.systemui.statusbar.policy.ZenModeControllerImpl#updateZenMode"

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 422
    return-void
.end method

.method public static onZenConfigChanged(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 405
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    .line 406
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "com.android.systemui.statusbar.policy.ZenModeControllerImpl#fireConfigChanged"

    invoke-static {v1, p0, p1, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    .line 412
    return-void
.end method

.method public static declared-synchronized registerCtorHook(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lde/robv/android/xposed/XC_MethodHook;",
            ")V"
        }
    .end annotation

    const-class v0, Ldev/flexy/controlcenter/NativeBridge;

    monitor-enter v0

    .line 36
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 40
    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->CTOR_HOOKS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 41
    if-nez v1, :cond_1

    .line 42
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 43
    sget-object v2, Ldev/flexy/controlcenter/NativeBridge;->CTOR_HOOKS:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    :cond_1
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    monitor-exit v0

    return-void

    .line 35
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 37
    :cond_2
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized registerMethodHook(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Lde/robv/android/xposed/XC_MethodHook;",
            ")V"
        }
    .end annotation

    const-class v0, Ldev/flexy/controlcenter/NativeBridge;

    monitor-enter v0

    .line 49
    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 53
    sget-object p1, Ldev/flexy/controlcenter/NativeBridge;->METHOD_HOOKS:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 54
    if-nez p1, :cond_1

    .line 55
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 56
    sget-object v1, Ldev/flexy/controlcenter/NativeBridge;->METHOD_HOOKS:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :cond_1
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    monitor-exit v0

    return-void

    .line 48
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 50
    :cond_2
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static syncSplitState()V
    .locals 3

    .line 132
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->root()Landroid/view/View;

    move-result-object v0

    .line 133
    sget v1, Ldev/flexy/controlcenter/NativeBridge;->realSplitState:I

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ControlCenter;->onSplitState(Landroid/view/View;I)V

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    goto :goto_0

    .line 134
    :catchall_0
    move-exception v0

    .line 135
    const-string v1, "ControlCenter"

    const-string v2, "NativeBridge syncSplitState failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    :goto_0
    return-void
.end method

.method public static onNotifListenerEvent(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

        # Always forward notif events to NotifCenter

    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1, p0, v0, v1}, Ldev/flexy/controlcenter/NativeBridge;->dispatchAfter(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static onTouchBefore(Ljava/lang/Object;Ljava/lang/String;Landroid/view/MotionEvent;)Ljava/lang/Boolean;
    .locals 3

    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isNotifCenterEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p0}, Ldev/flexy/controlcenter/NativeBridge;->ensureInitialized(Ljava/lang/Object;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v0, v2

    invoke-static {p1, p0, v0}, Ldev/flexy/controlcenter/NativeBridge;->dispatchBefore(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->returnEarly:Z

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    return-object v0

    :cond_1
    return-object v1
.end method


.method public static isNotifCenterEnabled()Z
    .locals 3

    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isEnabled()Z

    sget-object v0, Ldev/flexy/controlcenter/NativeBridge;->context:Landroid/content/Context;

    const/4 v1, 0x1

    if-nez v0, :cond_nc_ctx

    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    if-nez v0, :cond_nc_ctx

    return v1

    :cond_nc_ctx
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "unica_notif_center"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_nc_off

    return v1

    :cond_nc_off
    const/4 v0, 0x0

    return v0

    :catchall_0
    return v1
.end method

.method public static isAnyEnabled()Z
    .locals 1

    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_any_yes

    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->isNotifCenterEnabled()Z

    move-result v0

    if-eqz v0, :cond_any_no

    :cond_any_yes
    const/4 v0, 0x1

    return v0

    :cond_any_no
    const/4 v0, 0x0

    return v0
.end method
