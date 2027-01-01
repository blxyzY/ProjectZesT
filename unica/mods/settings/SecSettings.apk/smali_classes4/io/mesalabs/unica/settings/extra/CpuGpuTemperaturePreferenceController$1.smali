.class Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;
.super Ljava/lang/Object;
.source "CpuGpuTemperaturePreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 135
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$fgetmRunning(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 136
    :cond_9
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$mcomputeSummary(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 137
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v1, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$fputmCachedSummary(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;Ljava/lang/CharSequence;)V

    .line 138
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v1}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;

    invoke-direct {v2, p0, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;-><init>(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 146
    return-void
.end method
