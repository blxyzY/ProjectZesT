.class public final Ldev/flexy/controlcenter/Entry;
.super Ljava/lang/Object;
.source "Entry.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Entry$CachedField;
    }
.end annotation


# static fields
.field private static final COMPOSE_ROOT:Ldev/flexy/controlcenter/Entry$CachedField;

.field private static final CURRENT_STATE:Ldev/flexy/controlcenter/Entry$CachedField;

.field private static final FRACTION:Ldev/flexy/controlcenter/Entry$CachedField;

.field static final PANEL:Ljava/lang/String; = "com.android.systemui.samsung.quicksetting.SecQSPanelCompose"

.field static final ROOT:Ljava/lang/String; = "com.android.systemui.samsung.quicksetting.view.SecQSPanelComposeRoot"

.field private static final TRACKING:Ldev/flexy/controlcenter/Entry$CachedField;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 279
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "composeRoot"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Entry;->COMPOSE_ROOT:Ldev/flexy/controlcenter/Entry$CachedField;

    .line 280
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "currentState"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Entry;->CURRENT_STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    .line 281
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "fraction"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Entry;->FRACTION:Ldev/flexy/controlcenter/Entry$CachedField;

    .line 282
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "tracking"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Entry;->TRACKING:Ldev/flexy/controlcenter/Entry$CachedField;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static count(Ljava/util/Set;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set",
            "<*>;)I"
        }
    .end annotation

    .prologue
    .line 371
    if-nez p0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    goto :goto_0
.end method

.method private static counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .locals 2

    .prologue
    .line 376
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ""

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 377
    return-void

    .line 376
    :cond_0
    const-string v0, ", "

    goto :goto_0
.end method

.method static synthetic lambda$handleLoadPackage$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 71
    .line 73
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    const-string v1, "statusBarKeyguardViewManager"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 74
    if-eqz v0, :cond_1

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "canHandleBackPressed"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 75
    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 74
    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    :cond_0
    :goto_0
    return-void

    .line 78
    :cond_1
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->onBack()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 80
    :catchall_0
    move-exception v0

    .line 81
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 93
    .line 95
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->rootOf(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 96
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 97
    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->install(Landroid/view/ViewGroup;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    :cond_0
    return-void

    .line 100
    :catchall_0
    move-exception v0

    .line 101
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$2(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 128
    .line 130
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->onRootVisibility(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    return-void

    .line 132
    :catchall_0
    move-exception v0

    .line 133
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$3(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 147
    .line 149
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/PanelSwitch;->setHelper(Ljava/lang/Object;)V

    .line 150
    sget-object v0, Ldev/flexy/controlcenter/Entry;->COMPOSE_ROOT:Ldev/flexy/controlcenter/Entry$CachedField;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 152
    if-nez v0, :cond_0

    sget-boolean v1, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-eqz v1, :cond_0

    .line 153
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->root(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 155
    :cond_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/View;

    :goto_0
    sget-object v1, Ldev/flexy/controlcenter/Entry;->CURRENT_STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    iget-object v2, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    const/4 v3, 0x1

    .line 156
    invoke-virtual {v1, v2, v3}, Ldev/flexy/controlcenter/Entry$CachedField;->getInt(Ljava/lang/Object;I)I

    move-result v1

    .line 155
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ControlCenter;->onSplitState(Landroid/view/View;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    return-void

    .line 155
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 158
    :catchall_0
    move-exception v0

    .line 159
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$4(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 163
    .line 166
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/PanelSwitch;->setHelper(Ljava/lang/Object;)V

    .line 167
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 168
    :goto_0
    if-nez v0, :cond_1

    .line 179
    :goto_1
    return-void

    .line 167
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 171
    :cond_1
    sget-boolean v1, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v1}, Ldev/flexy/controlcenter/LegacyQs;->sync(Ljava/lang/Object;)V

    .line 174
    :cond_2
    sget-object v1, Ldev/flexy/controlcenter/Entry;->FRACTION:Ldev/flexy/controlcenter/Entry$CachedField;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v2}, Ldev/flexy/controlcenter/Entry$CachedField;->getFloat(Ljava/lang/Object;F)F

    move-result v1

    sget-object v2, Ldev/flexy/controlcenter/Entry;->TRACKING:Ldev/flexy/controlcenter/Entry$CachedField;

    const/4 v3, 0x1

    .line 175
    invoke-virtual {v2, v0, v3}, Ldev/flexy/controlcenter/Entry$CachedField;->getBoolean(Ljava/lang/Object;Z)Z

    move-result v0

    .line 174
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ControlCenter;->onExpansion(FZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 177
    :catchall_0
    move-exception v0

    .line 178
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$5(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 191
    .line 193
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_0

    .line 194
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/LegacyQs;->adapterSlid:Z

    .line 195
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->onSlide(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    :cond_0
    return-void

    .line 198
    :catchall_0
    move-exception v0

    .line 199
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$6(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 223
    .line 225
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->headerHidden(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 231
    :cond_0
    return-void

    .line 229
    :catchall_0
    move-exception v0

    .line 230
    throw v0
.end method

.method static synthetic lambda$handleLoadPackage$7(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 241
    sget-object v0, Ldev/flexy/controlcenter/Launch;->TILES:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    iget-object v2, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$handleLoadPackage$8(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 251
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    return-void
.end method

.method private static rootOf(Ljava/lang/Object;)Landroid/view/View;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 261
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object v2, v0

    :goto_0
    if-eqz v2, :cond_1

    .line 263
    :try_start_0
    const-string v0, "mView"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 264
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 265
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 266
    instance-of v3, v0, Landroid/view/View;

    if-eqz v3, :cond_0

    check-cast v0, Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    :goto_1
    return-object v0

    .line 268
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 269
    goto :goto_1

    .line 267
    :catch_1
    move-exception v0

    .line 261
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    move-object v2, v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 272
    goto :goto_1
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 26
    const-string v0, "com.android.systemui"

    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 257
    :cond_0
    :goto_0
    return-void

    .line 27
    :cond_1
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->processName:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v0, "com.android.systemui"

    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->processName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 28
    :cond_2
    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v2}, Ldev/flexy/controlcenter/Env;->ok(Ljava/lang/ClassLoader;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 29
    const-string v0, "Control Center 3.85 in System UI"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 31
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    :try_start_0
    invoke-static {v2}, Ldev/flexy/controlcenter/Sys;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    :goto_1
    :try_start_1
    invoke-static {v2}, Ldev/flexy/controlcenter/CCHost;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 46
    :goto_2
    :try_start_2
    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 52
    :goto_3
    :try_start_3
    invoke-static {v2}, Ldev/flexy/controlcenter/ShotGate;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    .line 57
    :goto_4
    :try_start_4
    invoke-static {v2}, Ldev/flexy/controlcenter/Features;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    .line 61
    :goto_5
    invoke-static {v2}, Ldev/flexy/controlcenter/QsQuiet;->installHooks(Ljava/lang/ClassLoader;)V

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->installHooks(Ljava/lang/ClassLoader;)V

    .line 67
    :try_start_5
    const-string v0, "com.android.systemui.back.domain.interactor.BackActionInteractor"

    const/4 v4, 0x0

    invoke-static {v0, v4, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 69
    const-string v4, "onBackRequested"

    const-string v5, "back"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v6

    .line 70
    invoke-static {v5, v6}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v5

    .line 69
    invoke-static {v0, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 83
    const-string v4, "back"

    invoke-static {v3, v4, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_5

    .line 88
    :goto_6
    const/4 v0, 0x0

    .line 90
    :try_start_6
    const-string v4, "com.android.systemui.samsung.quicksetting.SecQSPanelCompose"

    const/4 v5, 0x0

    invoke-static {v4, v5, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 91
    const-string v5, "attachComposeView"

    const-string v6, "attach"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v7

    .line 92
    invoke-static {v6, v7}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v6

    .line 91
    invoke-static {v4, v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v4

    invoke-static {v4}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v1

    .line 104
    const-string v4, "panel"

    invoke-static {v3, v4, v1}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_6} :catch_d
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_6

    .line 111
    :goto_7
    if-nez v1, :cond_4

    .line 115
    invoke-static {v2}, Ldev/flexy/controlcenter/LegacyQs;->installHooks(Ljava/lang/ClassLoader;)I

    move-result v1

    .line 116
    if-gez v1, :cond_3

    .line 117
    const-string v1, "no quick settings panel (com.android.systemui.samsung.quicksetting.SecQSPanelCompose.attachComposeView, nor SecPanelSplitHelper.qsScrollView), nothing replaced"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 35
    :catch_0
    move-exception v0

    .line 36
    const-string v4, "sys hooks"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 41
    :catch_1
    move-exception v0

    .line 42
    const-string v4, "host hooks"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    .line 47
    :catch_2
    move-exception v0

    .line 48
    const-string v4, "blur hooks"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 53
    :catch_3
    move-exception v0

    .line 54
    const-string v4, "shot hooks"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 58
    :catch_4
    move-exception v0

    .line 59
    const-string v4, "feature hooks"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5

    .line 84
    :catch_5
    move-exception v0

    .line 85
    const-string v4, "back hooks"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 107
    :catch_6
    move-exception v0

    .line 108
    const-string v1, "no quick settings panel (com.android.systemui.samsung.quicksetting.SecQSPanelCompose), nothing replaced"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 121
    :cond_3
    const-string v0, "legacy panel"

    invoke-static {v3, v0, v1}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 125
    :cond_4
    :try_start_7
    const-string v0, "com.android.systemui.samsung.quicksetting.view.SecQSPanelComposeRoot"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 126
    const-string v1, "setVisibility"

    const-string v4, "root visibility"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    .line 127
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v4

    .line 126
    invoke-static {v0, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 135
    const-string v1, "root"

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_7

    .line 141
    :goto_8
    :try_start_8
    const-string v0, "com.android.systemui.shade.SecPanelSplitHelper"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 145
    const-string v1, "updatePanelVisibility"

    const-string v4, "split state"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    .line 146
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v4

    .line 145
    invoke-static {v0, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 161
    const-string v1, "onPanelExpansionChanged"

    const-string v4, "expansion"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$5;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    .line 162
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v4

    .line 161
    invoke-static {v0, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 180
    const-string v1, "expansion"

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_8

    .line 186
    :goto_9
    :try_start_9
    const-string v0, "com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 189
    const-string v1, "setSlideFraction"

    const-string v4, "slide"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$6;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    .line 190
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v4

    .line 189
    invoke-static {v0, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 201
    if-nez v0, :cond_5

    .line 204
    invoke-static {v2}, Ldev/flexy/controlcenter/LegacyQs;->hookSlide(Ljava/lang/ClassLoader;)I

    move-result v0

    .line 209
    :goto_a
    const-string v1, "slide"

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_9

    .line 219
    :goto_b
    :try_start_a
    const-string v0, "com.android.systemui.qs.SecQuickStatusBarHeader"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 221
    const-string v1, "onInterceptTouchEvent"

    const-string v4, "header touch"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$7;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    .line 222
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v4

    .line 221
    invoke-static {v0, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 232
    const-string v1, "header"

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_a

    .line 239
    :goto_c
    :try_start_b
    const-string v0, "com.android.systemui.qs.external.CustomTile"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 240
    const-string v1, "custom tile"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$8;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v4

    invoke-static {v1, v4}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 242
    const-string v1, "tile"

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_b

    .line 248
    :goto_d
    :try_start_c
    const-string v0, "com.android.systemui.statusbar.phone.ActivityStarterImpl"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 250
    const-string v1, "starter"

    invoke-static {}, Ldev/flexy/controlcenter/Entry$$Lambda$9;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    .line 251
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    .line 250
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Entry;->count(Ljava/util/Set;)I

    move-result v0

    .line 252
    const-string v1, "starter"

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_c

    .line 256
    :goto_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shade hooks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 136
    :catch_7
    move-exception v0

    .line 137
    const-string v1, "root hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_8

    .line 181
    :catch_8
    move-exception v0

    .line 182
    const-string v1, "expansion hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_9

    .line 207
    :cond_5
    :try_start_d
    invoke-static {v2}, Ldev/flexy/controlcenter/LegacyQs;->hookSlideFallback(Ljava/lang/ClassLoader;)I
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_9

    goto/16 :goto_a

    .line 210
    :catch_9
    move-exception v0

    .line 211
    invoke-static {v2}, Ldev/flexy/controlcenter/LegacyQs;->hookSlide(Ljava/lang/ClassLoader;)I

    move-result v1

    .line 212
    if-lez v1, :cond_6

    const-string v0, "slide"

    invoke-static {v3, v0, v1}, Ldev/flexy/controlcenter/Entry;->counted(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    goto/16 :goto_b

    .line 213
    :cond_6
    const-string v1, "slide hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_b

    .line 233
    :catch_a
    move-exception v0

    .line 234
    const-string v1, "header hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_c

    .line 243
    :catch_b
    move-exception v0

    .line 244
    const-string v1, "custom tiles"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_d

    .line 253
    :catch_c
    move-exception v0

    .line 254
    const-string v1, "no activity starter, apps open directly"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e

    .line 105
    :catch_d
    move-exception v0

    goto/16 :goto_7
.end method
