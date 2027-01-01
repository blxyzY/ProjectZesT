.class Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;
.super Ljava/lang/Object;
.source "CpuGpuTemperaturePreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;

.field final synthetic val$s:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;Ljava/lang/CharSequence;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;

    iput-object p2, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;->val$s:Ljava/lang/CharSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 141
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$fgetmRunning(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 142
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->-$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;)Landroidx/preference/Preference;

    move-result-object v0

    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController$1$1;->val$s:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 144
    :cond_21
    return-void
.end method
