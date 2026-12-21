.class final Ldev/flexy/controlcenter/NcOpen;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "NcOpen.java"


# static fields
.field static cc:F

.field static hold:Z

.field static open:Z

.field static warned:Z


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method static apply(FZ)V
    .registers 5

    return-void

    sget-boolean v0, Ldev/flexy/controlcenter/NcOpen;->hold:Z

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    cmpl-float v1, p0, v1

    if-gtz v1, :cond_c

    const/4 v2, 0x0

    sput-boolean v2, Ldev/flexy/controlcenter/NcOpen;->hold:Z

    :cond_c
    return-void

    :cond_d
    sget v0, Ldev/flexy/controlcenter/NcOpen;->cc:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    return-void

    :cond_15
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 p0, 0x0

    :cond_1c
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_33

    sget-boolean v0, Ldev/flexy/controlcenter/NcOpen;->open:Z

    if-nez v0, :cond_2f

    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NcOpen;->open:Z

    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->root()Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ControlCenter;->onSplitState(Landroid/view/View;I)V

    :cond_2f
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/ControlCenter;->onExpansion(FZ)V

    return-void

    :cond_33
    sget-boolean v0, Ldev/flexy/controlcenter/NcOpen;->open:Z

    if-eqz v0, :cond_3d

    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NcOpen;->open:Z

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/ControlCenter;->onExpansion(FZ)V

    :cond_3d
    return-void
.end method

.method static hookOne(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/ClassLoader;)V
    .registers 7

    :try_start_0
    new-instance v0, Ldev/flexy/controlcenter/NcOpen;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NcOpen;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification center: native NC hook "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2c

    :catchall_2c
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .registers 9

    return-void

    :try_start_0
    const-string v0, "com.android.systemui.shade.NotificationPanelViewController"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    :goto_7
    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.android.systemui"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :cond_1b
    :goto_1b
    if-ge v4, v3, :cond_49

    aget-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_1b

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-gt v6, v7, :cond_1b

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "xpand"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1b

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    and-int/lit16 v7, v7, 0x400

    if-nez v7, :cond_1b

    invoke-static {v5, v0, p0}, Ldev/flexy/controlcenter/NcOpen;->hookOne(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/ClassLoader;)V

    goto :goto_1b

    :cond_49
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_7
    :try_end_4e
    .catchall {:try_start_0 .. :try_end_4e} :catchall_4f

    :cond_4e
    return-void

    :catchall_4f
    move-exception v0

    return-void
.end method

.method static noField(Ljava/lang/Object;)V
    .registers 3

    sget-boolean v0, Ldev/flexy/controlcenter/NcOpen;->warned:Z

    if-nez v0, :cond_23

    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NcOpen;->warned:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification center: native NC has no mExpandedFraction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    :cond_23
    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 7

    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ControlCenter"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3a

    const-string v1, "mExpandedFraction"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Float;

    if-nez v2, :cond_20

    invoke-static {v0}, Ldev/flexy/controlcenter/NcOpen;->noField(Ljava/lang/Object;)V

    goto :goto_3a

    :cond_20
    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const-string v2, "mTracking"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    instance-of v4, v2, Ljava/lang/Boolean;

    if-eqz v4, :cond_37

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :cond_37
    invoke-static {v1, v3}, Ldev/flexy/controlcenter/NcOpen;->apply(FZ)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    :cond_3a
    :goto_3a
    return-void

    :catchall_3b
    move-exception v0

    return-void
.end method
