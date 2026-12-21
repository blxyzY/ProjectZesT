.class Ldev/flexy/controlcenter/PopNotif$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PopNotif.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PopNotif;->installHooks(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 207
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .prologue
    .line 215
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$002(Z)Z

    .line 217
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$100()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$200()Z

    move-result v0

    if-nez v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 218
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$400()F

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$302(F)F

    .line 219
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$500()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 224
    :cond_0
    :goto_0
    return-void

    .line 221
    :catch_0
    move-exception v0

    .line 222
    const-string v1, "after reset"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/PopNotif;->access$600(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .prologue
    .line 210
    const/4 v0, 0x1

    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$002(Z)Z

    .line 211
    return-void
.end method
