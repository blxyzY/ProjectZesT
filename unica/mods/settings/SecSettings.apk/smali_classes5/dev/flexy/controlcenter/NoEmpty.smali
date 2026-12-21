.class final Ldev/flexy/controlcenter/NoEmpty;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "NoEmpty.java"


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method private static hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    :try_start_0
    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NoEmpty;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NoEmpty;-><init>()V

    invoke-static {v0, p2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_38

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notification center: empty-space guard "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    :cond_38
    return-void

    :catchall_39
    move-exception v0

    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .registers 5

    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    const-string v1, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayoutController"

    const-string v2, "isBelowLastNotification"

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "onEmptySpaceClick"

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.android.systemui.shade.NotificationPanelViewController"

    const-string v1, "com.android.systemui.shade.PanelViewController"

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.android.systemui.shade.ShadeViewController"

    const-string v1, "com.android.systemui.shade.NotificationPanelViewControllerImpl"

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.transsion.systemui.controlcenter.ControlCenterController"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/NoEmpty;->scanAll(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    const-string v0, "com.transsion.systemui.controlcenter.QCPanelView"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/NoEmpty;->scanAll(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    const-string v1, "com.android.systemui.statusbar.notification.stack.TrNotificationStackScrollLayout"

    const-string v2, "dispatchDraw"

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "draw"

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Ldev/flexy/controlcenter/NcOpen;->install(Ljava/lang/ClassLoader;)V

    const-string v3, "onEmptySpaceClicked"

    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {p0, v0, v3}, Ldev/flexy/controlcenter/NoEmpty;->hook(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static scan(Ljava/lang/Class;)V
    .registers 9

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :cond_6
    :goto_6
    if-ge v2, v1, :cond_5b

    aget-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_6

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "emptyspace"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2e

    const-string v5, "gesturehandle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    :cond_2e
    new-instance v5, Ldev/flexy/controlcenter/NoEmpty;

    invoke-direct {v5}, Ldev/flexy/controlcenter/NoEmpty;-><init>()V

    invoke-static {v3, v5}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "notification center: empty-space guard (native) "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_6

    :cond_5b
    return-void
    :try_end_5c
    .catchall {:try_start_0 .. :try_end_5c} :catchall_5c

    :catchall_5c
    move-exception v0

    return-void
.end method

.method private static scanAll(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .registers 8

    :try_start_0
    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NoEmpty;->scan(Ljava/lang/Class;)V

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :cond_e
    :goto_e
    if-ge v3, v2, :cond_28

    aget-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v0, "com.transsion"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-static {v4}, Ldev/flexy/controlcenter/NoEmpty;->scan(Ljava/lang/Class;)V
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_29

    goto :goto_e

    :cond_28
    return-void

    :catchall_29
    move-exception v0

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5

    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->guardOpen()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    instance-of v1, v0, Ljava/lang/reflect/Method;

    if-eqz v1, :cond_24

    check-cast v0, Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_1c

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    goto :goto_24

    :cond_1c
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_24

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_25

    :cond_24
    :goto_24
    return-void

    :catchall_25
    move-exception v0

    return-void
.end method
