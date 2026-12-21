.class Ldev/flexy/controlcenter/Privacy$4;
.super Ljava/lang/Object;
.source "Privacy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Privacy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 234
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 235
    if-eqz v0, :cond_0

    .line 236
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$700()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 237
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$700()Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x41a

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 239
    :cond_0
    return-void
.end method
