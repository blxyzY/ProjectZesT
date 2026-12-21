.class final Ldev/flexy/controlcenter/PopOver;
.super Ljava/lang/Object;
.source "PopOver.java"


# static fields
.field private static final FRAME:[Ljava/lang/Object;

.field private static final LISTENER:Ljava/lang/String; = "com.android.systemui.shade.PanelPopOverManager$popOverInsetsListener$1"

.field private static final LOC:[I

.field private static final MANAGER:Ljava/lang/String; = "com.android.systemui.shade.PanelPopOverManager"

.field private static final NO_ARGS:[Ljava/lang/Object;

.field private static final VIEWS:[Ljava/lang/String;

.field private static manager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static need:Ljava/lang/reflect/Method;

.field private static on:Z

.field private static setInsets:Ljava/lang/reflect/Method;

.field private static setInsetsFor:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private static touchFailed:Z

.field private static views:[Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 45
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "blurView"

    aput-object v1, v0, v3

    const-string v1, "blur"

    aput-object v1, v0, v4

    const-string v1, "background"

    aput-object v1, v0, v5

    const/4 v1, 0x3

    const-string v2, "largeShadowView"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "smallShadowView"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->VIEWS:[Ljava/lang/String;

    .line 48
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->FRAME:[Ljava/lang/Object;

    .line 49
    new-array v0, v3, [Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->NO_ARGS:[Ljava/lang/Object;

    .line 51
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->manager:Ljava/lang/ref/WeakReference;

    .line 151
    new-array v0, v5, [I

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->LOC:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    return-void
.end method

.method static apply(Z)V
    .locals 5

    .prologue
    .line 199
    sget-object v2, Ldev/flexy/controlcenter/PopOver;->views:[Ljava/lang/reflect/Field;

    .line 200
    sget-object v0, Ldev/flexy/controlcenter/PopOver;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 201
    if-eqz v2, :cond_0

    if-nez v3, :cond_1

    .line 212
    :cond_0
    return-void

    .line 202
    :cond_1
    if-eqz p0, :cond_2

    sget-boolean v0, Ldev/flexy/controlcenter/PopOver;->on:Z

    if-eqz v0, :cond_0

    .line 203
    :cond_2
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, v2

    if-ge v1, v0, :cond_0

    .line 204
    aget-object v0, v2, v1

    if-nez v0, :cond_4

    .line 203
    :cond_3
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 206
    :cond_4
    :try_start_0
    aget-object v0, v2, v1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 207
    instance-of v4, v0, Landroid/view/View;

    if-eqz v4, :cond_3

    check-cast v0, Landroid/view/View;

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 208
    :catch_0
    move-exception v0

    .line 209
    const/4 v0, 0x0

    aput-object v0, v2, v1

    goto :goto_1
.end method

.method static card([F)Z
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 159
    sget-object v0, Ldev/flexy/controlcenter/PopOver;->views:[Ljava/lang/reflect/Field;

    .line 160
    sget-object v3, Ldev/flexy/controlcenter/PopOver;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 161
    if-eqz v0, :cond_0

    if-eqz v3, :cond_0

    aget-object v4, v0, v1

    if-nez v4, :cond_1

    :cond_0
    move v0, v1

    .line 174
    :goto_0
    return v0

    .line 163
    :cond_1
    const/4 v4, 0x0

    :try_start_0
    aget-object v0, v0, v4

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 164
    instance-of v3, v0, Landroid/view/View;

    if-nez v3, :cond_2

    move v0, v1

    goto :goto_0

    .line 165
    :cond_2
    check-cast v0, Landroid/view/View;

    .line 166
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gtz v3, :cond_4

    :cond_3
    move v0, v1

    goto :goto_0

    .line 167
    :cond_4
    sget-object v3, Ldev/flexy/controlcenter/PopOver;->LOC:[I

    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 168
    const/4 v3, 0x0

    sget-object v4, Ldev/flexy/controlcenter/PopOver;->LOC:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v5

    sub-float/2addr v4, v5

    aput v4, p0, v3

    .line 169
    const/4 v3, 0x1

    sget-object v4, Ldev/flexy/controlcenter/PopOver;->LOC:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-float v4, v4

    aput v4, p0, v3

    .line 170
    const/4 v3, 0x2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    aput v4, p0, v3

    .line 171
    const/4 v3, 0x3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    aput v0, p0, v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v2

    .line 172
    goto :goto_0

    .line 173
    :catch_0
    move-exception v0

    move v0, v1

    .line 174
    goto :goto_0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 66
    :try_start_0
    const-string v0, "com.android.systemui.shade.PanelPopOverManager"

    const/4 v2, 0x0

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 72
    :try_start_1
    const-string v0, "getNeedToPopOver"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->need:Ljava/lang/reflect/Method;

    .line 73
    sget-object v0, Ldev/flexy/controlcenter/PopOver;->need:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 77
    :goto_0
    sget-object v0, Ldev/flexy/controlcenter/PopOver;->VIEWS:[Ljava/lang/String;

    array-length v0, v0

    new-array v5, v0, [Ljava/lang/reflect/Field;

    move v0, v1

    move v2, v1

    .line 79
    :goto_1
    sget-object v6, Ldev/flexy/controlcenter/PopOver;->VIEWS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v0, v6, :cond_0

    .line 81
    :try_start_2
    sget-object v6, Ldev/flexy/controlcenter/PopOver;->VIEWS:[Ljava/lang/String;

    aget-object v6, v6, v0

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    aput-object v6, v5, v0

    .line 82
    aget-object v6, v5, v0

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 83
    add-int/lit8 v2, v2, 0x1

    .line 79
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 67
    :catch_0
    move-exception v0

    .line 68
    const-string v0, "pop-over: no com.android.systemui.shade.PanelPopOverManager (nothing to do)"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 123
    :goto_3
    return-void

    .line 74
    :catch_1
    move-exception v0

    .line 75
    sput-object v8, Ldev/flexy/controlcenter/PopOver;->need:Ljava/lang/reflect/Method;

    goto :goto_0

    .line 84
    :catch_2
    move-exception v6

    .line 85
    aput-object v8, v5, v0

    goto :goto_2

    .line 88
    :cond_0
    sput-object v5, Ldev/flexy/controlcenter/PopOver;->views:[Ljava/lang/reflect/Field;

    .line 91
    :try_start_3
    const-string v0, "pop-over manager"

    invoke-static {}, Ldev/flexy/controlcenter/PopOver$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    invoke-static {v0, v5}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v0

    invoke-static {v4, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    move v1, v3

    .line 99
    :goto_4
    :try_start_4
    const-string v0, "setTouchableArea"

    const-string v3, "pop-over area"

    invoke-static {}, Ldev/flexy/controlcenter/PopOver$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    invoke-static {v3, v5}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v3

    invoke-static {v4, v0, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    .line 106
    add-int/lit8 v0, v1, 0x1

    .line 112
    :goto_5
    :try_start_5
    const-string v1, "com.android.systemui.shade.PanelPopOverManager$popOverInsetsListener$1"

    const/4 v3, 0x0

    invoke-static {v1, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 113
    const-string v3, "onComputeInternalInsets"

    const-string v4, "pop-over insets"

    invoke-static {}, Ldev/flexy/controlcenter/PopOver$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v5

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_5

    .line 117
    add-int/lit8 v0, v0, 0x1

    .line 121
    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pop-over: hooks "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", card views "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/PopOver;->VIEWS:[Ljava/lang/String;

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 122
    sget-object v0, Ldev/flexy/controlcenter/PopOver;->need:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    const-string v0, ""

    :goto_7
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_3

    .line 94
    :catch_3
    move-exception v0

    .line 95
    const-string v3, "pop-over: constructor"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 107
    :catch_4
    move-exception v0

    .line 108
    const-string v3, "pop-over: touchable area"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_5

    .line 118
    :catch_5
    move-exception v1

    .line 119
    const-string v3, "pop-over: insets listener"

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 122
    :cond_1
    const-string v0, ", no getNeedToPopOver"

    goto :goto_7
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 92
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->manager:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 101
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/PopOver;->manager:Ljava/lang/ref/WeakReference;

    .line 102
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PopOver;->on:Z

    .line 103
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->covering()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-nez v0, :cond_2

    .line 105
    :cond_1
    :goto_0
    return-void

    .line 104
    :cond_2
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/PopOver;->wholeWindow(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method static synthetic lambda$installHooks$2(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 115
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->covering()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/PopOver;->wholeWindow(Ljava/lang/Object;)Z

    .line 116
    :cond_0
    return-void
.end method

.method static on()Z
    .locals 1

    .prologue
    .line 147
    sget-boolean v0, Ldev/flexy/controlcenter/PopOver;->on:Z

    return v0
.end method

.method static refresh()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 180
    sget-object v0, Ldev/flexy/controlcenter/PopOver;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 181
    sget-object v1, Ldev/flexy/controlcenter/PopOver;->need:Ljava/lang/reflect/Method;

    .line 182
    if-eqz v0, :cond_0

    if-nez v1, :cond_1

    .line 183
    :cond_0
    sput-boolean v4, Ldev/flexy/controlcenter/PopOver;->on:Z

    .line 191
    :goto_0
    return-void

    .line 187
    :cond_1
    :try_start_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v3, Ldev/flexy/controlcenter/PopOver;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/PopOver;->on:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 188
    :catch_0
    move-exception v0

    .line 189
    sput-boolean v4, Ldev/flexy/controlcenter/PopOver;->on:Z

    goto :goto_0
.end method

.method private static wholeWindow(Ljava/lang/Object;)Z
    .locals 7

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 127
    if-eqz p0, :cond_0

    sget-boolean v2, Ldev/flexy/controlcenter/PopOver;->touchFailed:Z

    if-eqz v2, :cond_1

    :cond_0
    move v0, v1

    .line 141
    :goto_0
    return v0

    .line 129
    :cond_1
    :try_start_0
    sget-object v2, Ldev/flexy/controlcenter/PopOver;->setInsets:Ljava/lang/reflect/Method;

    .line 130
    if-eqz v2, :cond_2

    sget-object v3, Ldev/flexy/controlcenter/PopOver;->setInsetsFor:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v3, v4, :cond_3

    .line 131
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setTouchableInsets"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 132
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 133
    sput-object v2, Ldev/flexy/controlcenter/PopOver;->setInsets:Ljava/lang/reflect/Method;

    .line 134
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/PopOver;->setInsetsFor:Ljava/lang/Class;

    .line 136
    :cond_3
    sget-object v3, Ldev/flexy/controlcenter/PopOver;->FRAME:[Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 138
    :catch_0
    move-exception v2

    .line 139
    sput-boolean v0, Ldev/flexy/controlcenter/PopOver;->touchFailed:Z

    .line 140
    const-string v0, "pop-over: the whole window touchable"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 141
    goto :goto_0
.end method
