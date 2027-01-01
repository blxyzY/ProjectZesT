.class Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;
.super Ljava/lang/Object;
.source "RamMonitorPreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 198
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmRunning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmCleaning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2b

    .line 199
    :cond_11
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$mcomputeRamSummary(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 200
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v1, v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fputmCachedSummary(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;Ljava/lang/CharSequence;)V

    .line 201
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v1}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;

    invoke-direct {v2, p0, v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;-><init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 209
    return-void

    .line 198
    :cond_2b
    :goto_2b
    return-void
.end method
