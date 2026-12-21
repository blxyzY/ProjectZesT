.class Ldev/flexy/controlcenter/ZestCcExtras$3;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "ZestCcExtras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ZestCcExtras;->ensureTorchCallback(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 837
    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTorchModeChanged(Ljava/lang/String;Z)V
    .registers 4

    .line 840
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsBackCamId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsBackCamId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 841
    :cond_10
    invoke-static {p2}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfputsTorchOn(Z)V

    .line 842
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNotifViewRef()Ljava/lang/ref/WeakReference;

    move-result-object p1

    .line 843
    if-eqz p1, :cond_20

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    .line 844
    :goto_21
    if-eqz p1, :cond_26

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    .line 846
    :cond_26
    return-void
.end method
