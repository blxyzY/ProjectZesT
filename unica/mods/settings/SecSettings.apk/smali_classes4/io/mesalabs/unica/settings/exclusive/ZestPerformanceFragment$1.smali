.class Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;
.super Ljava/lang/Object;
.source "ZestPerformanceFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 35
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$fgetmPolling(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 36
    :cond_9
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$mupdateLiveMonitors(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    .line 37
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 38
    return-void
.end method
