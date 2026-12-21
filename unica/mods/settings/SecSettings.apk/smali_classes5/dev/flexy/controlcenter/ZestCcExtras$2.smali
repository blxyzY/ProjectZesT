.class Ldev/flexy/controlcenter/ZestCcExtras$2;
.super Landroid/content/BroadcastReceiver;
.source "ZestCcExtras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ZestCcExtras;->ensureCloseReceiver(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 448
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 451
    if-nez p2, :cond_3

    return-void

    .line 452
    :cond_3
    const-string p1, "reason"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 453
    if-eqz p1, :cond_3b

    .line 454
    const-string p2, "recentapps"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    .line 455
    const-string p2, "homekey"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    .line 456
    const-string p2, "gestureNav"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    .line 457
    const-string p2, "fs_gesture"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    .line 458
    const-string p2, "assist"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    .line 459
    const-string p2, "dream"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5b

    .line 460
    :cond_3b
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNotifViewRef()Ljava/lang/ref/WeakReference;

    move-result-object p1

    .line 461
    if-eqz p1, :cond_48

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    goto :goto_49

    :cond_48
    const/4 p1, 0x0

    .line 462
    :goto_49
    invoke-static {p1}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$smisNotifCenterShown(Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_5b

    .line 463
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsMainHandler()Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Ldev/flexy/controlcenter/ZestCcExtras$2$1;

    invoke-direct {v0, p0, p1}, Ldev/flexy/controlcenter/ZestCcExtras$2$1;-><init>(Ldev/flexy/controlcenter/ZestCcExtras$2;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 471
    :cond_5b
    return-void
.end method
