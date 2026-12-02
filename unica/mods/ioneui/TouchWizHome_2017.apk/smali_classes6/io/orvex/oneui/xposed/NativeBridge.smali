.class public final Lio/orvex/oneui/xposed/NativeBridge;
.super Ljava/lang/Object;
.source "NativeBridge.java"

# static fields
.field private static final EMPTY_ARGS:[Ljava/lang/Object;
.field private static final HOOKS:Ljava/util/concurrent/ConcurrentHashMap;
.field private static volatile appContext:Landroid/content/Context;
.field private static volatile initialized:Z
.field private static volatile settingsVersion:J

# direct methods
.method static constructor <clinit>()V
    .locals 1
    const/4 v0, 0x0
    new-array v0, v0, [Ljava/lang/Object;
    sput-object v0, Lio/orvex/oneui/xposed/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lio/orvex/oneui/xposed/NativeBridge;->HOOKS:Ljava/util/concurrent/ConcurrentHashMap;
    return-void
.end method

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static initLauncher(Landroid/app/Application;)V
    .locals 3
    sget-boolean v0, Lio/orvex/oneui/xposed/NativeBridge;->initialized:Z
    if-eqz v0, :cond_0
    return-void
    :cond_0
    const/4 v0, 0x1
    sput-boolean v0, Lio/orvex/oneui/xposed/NativeBridge;->initialized:Z
    :try_start_0
    sput-object p0, Lio/orvex/oneui/xposed/NativeBridge;->appContext:Landroid/content/Context;
    invoke-static {p0}, Lio/orvex/oneui/xposed/NativeBridge;->seedDefaultsIfMissing(Landroid/content/Context;)V
    invoke-static {p0}, Lio/orvex/oneui/xposed/NativeBridge;->registerSettingsObserver(Landroid/content/Context;)V
    invoke-virtual {p0}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiHomeHooks;->install(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    return-void
    :catchall_0
    move-exception v0
    const-string v1, "iOneUi"
    const-string v2, "initLauncher failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method private static addHook(Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    .locals 5
    if-eqz p0, :cond_4
    if-nez p1, :cond_0
    goto :goto_1
    :cond_0
    sget-object v0, Lio/orvex/oneui/xposed/NativeBridge;->HOOKS:Ljava/util/concurrent/ConcurrentHashMap;
    monitor-enter v0
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/ArrayList;
    new-instance v2, Ljava/util/ArrayList;
    if-eqz v1, :cond_1
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    goto :goto_0
    :cond_1
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :goto_0
    # Insert sorted by descending priority
    const/4 v3, 0x0
    :loop
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v3, v4, :cond_3
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lio/orvex/oneui/xposed/shim/XC_MethodHook;
    iget v4, v4, Lio/orvex/oneui/xposed/shim/XC_MethodHook;->priority:I
    iget v1, p1, Lio/orvex/oneui/xposed/shim/XC_MethodHook;->priority:I
    if-le v1, v4, :cond_2
    goto :cond_3
    :cond_2
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :cond_3
    invoke-virtual {v2, v3, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    invoke-virtual {v0, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    monitor-exit v0
    return-void
    :catchall_0
    move-exception v1
    monitor-exit v0
    throw v1
    :cond_4
    :goto_1
    return-void
.end method

.method public static registerCtorHook(Ljava/lang/Class;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    .locals 2
    if-eqz p0, :cond_0
    if-nez p1, :cond_1
    :cond_0
    return-void
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, "#<init>"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0, p1}, Lio/orvex/oneui/xposed/NativeBridge;->addHook(Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    return-void
.end method

.method public static registerMethodHook(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    .locals 2
    if-eqz p0, :cond_0
    if-eqz p1, :cond_0
    if-nez p2, :cond_1
    :cond_0
    return-void
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, "#"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0, p2}, Lio/orvex/oneui/xposed/NativeBridge;->addHook(Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    return-void
.end method

.method public static registerMemberHook(Ljava/lang/reflect/Member;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    .locals 2
    if-eqz p0, :cond_0
    if-nez p1, :cond_1
    :cond_0
    return-void
    :cond_1
    instance-of v0, p0, Ljava/lang/reflect/Constructor;
    if-eqz v0, :cond_2
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;
    move-result-object v0
    invoke-static {v0, p1}, Lio/orvex/oneui/xposed/NativeBridge;->registerCtorHook(Ljava/lang/Class;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    return-void
    :cond_2
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;
    move-result-object v0
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1, p1}, Lio/orvex/oneui/xposed/NativeBridge;->registerMethodHook(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)V
    return-void
.end method

.method public static beforeCall(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .locals 5
    sget-object v0, Lio/orvex/oneui/xposed/NativeBridge;->HOOKS:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-eqz v0, :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :cond_0
    goto :goto_2
    :cond_0
    new-instance v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    invoke-direct {v1}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;-><init>()V
    iput-object p1, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;
    if-nez p2, :cond_1
    sget-object p2, Lio/orvex/oneui/xposed/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;
    :cond_1
    iput-object p2, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;
    iput-object v0, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->hooks:Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lio/orvex/oneui/xposed/shim/XC_MethodHook;
    :try_start_0
    invoke-virtual {v4, v1}, Lio/orvex/oneui/xposed/shim/XC_MethodHook;->callBefore(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :next
    :catchall_0
    move-exception v4
    :next
    iget-boolean v4, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->returnEarly:Z
    if-eqz v4, :cond_next
    return-object v1
    :cond_next
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :cond_2
    return-object v1
    :cond_3
    :goto_2
    const/4 v0, 0x0
    return-object v0
.end method

.method public static afterCall(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    if-nez p0, :cond_0
    return-object p1
    :cond_0
    invoke-virtual {p0, p1}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->setInitialResult(Ljava/lang/Object;)V
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->hooks:Ljava/util/List;
    if-eqz v0, :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -0x1
    :loop
    if-ltz v1, :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lio/orvex/oneui/xposed/shim/XC_MethodHook;
    :try_start_0
    invoke-virtual {v2, p0}, Lio/orvex/oneui/xposed/shim/XC_MethodHook;->callAfter(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catchall_0
    add-int/lit8 v1, v1, -0x1
    goto :loop
    :cond_1
    invoke-virtual {p0}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public static afterCtor(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 4
    sget-object v0, Lio/orvex/oneui/xposed/NativeBridge;->HOOKS:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-eqz v0, :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :cond_0
    goto :goto_1
    :cond_0
    new-instance v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    invoke-direct {v1}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;-><init>()V
    iput-object p1, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;
    if-nez p2, :cond_1
    sget-object p2, Lio/orvex/oneui/xposed/NativeBridge;->EMPTY_ARGS:[Ljava/lang/Object;
    :cond_1
    iput-object p2, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;
    iput-object v0, v1, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->hooks:Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v2
    add-int/lit8 v2, v2, -0x1
    :loop
    if-ltz v2, :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lio/orvex/oneui/xposed/shim/XC_MethodHook;
    :try_start_0
    invoke-virtual {v3, v1}, Lio/orvex/oneui/xposed/shim/XC_MethodHook;->callAfter(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catchall_0
    add-int/lit8 v2, v2, -0x1
    goto :loop
    :cond_2
    :goto_1
    return-void
.end method

.method public static bumpSettingsVersion()V
    .locals 4
    sget-wide v0, Lio/orvex/oneui/xposed/NativeBridge;->settingsVersion:J
    const-wide/16 v2, 0x1
    add-long/2addr v0, v2
    sput-wide v0, Lio/orvex/oneui/xposed/NativeBridge;->settingsVersion:J
    return-void
.end method

.method public static getSettingsVersion()J
    .locals 2
    sget-wide v0, Lio/orvex/oneui/xposed/NativeBridge;->settingsVersion:J
    return-wide v0
.end method

.method private static registerSettingsObserver(Landroid/content/Context;)V
    .locals 4
    if-nez p0, :cond_0
    return-void
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    if-eqz v0, :cond_1
    new-instance v1, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v2, Lio/orvex/oneui/xposed/NativeBridge$1;
    invoke-direct {v2, v1}, Lio/orvex/oneui/xposed/NativeBridge$1;-><init>(Landroid/os/Handler;)V
    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;
    const/4 v3, 0x1
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :cond_1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catchall_0
    return-void
.end method

.method public static getSystemBoolean(Ljava/lang/String;Z)Z
    .locals 3
    sget-object v0, Lio/orvex/oneui/xposed/NativeBridge;->appContext:Landroid/content/Context;
    if-eqz v0, :cond_2
    if-nez p0, :cond_0
    goto :goto_1
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "ioneui_"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :cond_1
    const/4 v0, 0x1
    goto :goto_0
    :cond_1
    const/4 v0, 0x0
    :goto_0
    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catchall_0
    :cond_2
    :goto_1
    return p1
.end method

.method public static getSystemInt(Ljava/lang/String;I)I
    .locals 3
    sget-object v0, Lio/orvex/oneui/xposed/NativeBridge;->appContext:Landroid/content/Context;
    if-eqz v0, :cond_1
    if-nez p0, :cond_0
    goto :goto_0
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "ioneui_"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catchall_0
    :cond_1
    :goto_0
    return p1
.end method

.method private static seedDefaultsIfMissing(Landroid/content/Context;)V
    .locals 3
    if-nez p0, :cond_0
    return-void
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    if-eqz v0, :cond_1
    const-string v1, "ioneui_spring_seeded_v4"
    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-nez v2, :cond_1
    const/4 v2, 0x1
    const-string v1, "ioneui_spring_seeded_v4"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_module_enabled"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_open"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_close"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_genie"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_droplet"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_app_blur"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_app_tilt_enabled"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_app_tilt_open"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_app_tilt_close"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_frame_pacing_enabled"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_thermal_pacing"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_high_refresh_pacing"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_anim_blur_opt"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_anim_retarget"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_anim_time_dilate"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/4 v2, 0x0
    const-string v1, "ioneui_ba31k_enabled"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_app_genie_droplet"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_app_genie_trajectory"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_anim_spring_coalesce"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0xc8
    const-string v1, "ioneui_app_tilt_reference_strength"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x5f
    const-string v1, "ioneui_app_genie_open_speed"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x5a
    const-string v1, "ioneui_app_genie_close_speed"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x168
    const-string v1, "ioneui_home_icon_open_duration"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x190
    const-string v1, "ioneui_home_icon_close_duration"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x17c
    const-string v1, "ioneui_wallpaper_open_duration"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x1a4
    const-string v1, "ioneui_wallpaper_close_duration"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x64
    const-string v1, "ioneui_ba31k_speed"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_open_speed"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_close_speed"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_stiffness"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const-string v1, "ioneui_ba31k_bounce"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x58
    const-string v1, "ioneui_ba31k_damping"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    const/16 v2, 0x25
    const-string v1, "ioneui_no_target_close_end_scale"
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    invoke-static {}, Lio/orvex/oneui/xposed/NativeBridge;->bumpSettingsVersion()V
    :cond_1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catchall_0
    return-void
.end method
