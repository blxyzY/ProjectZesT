.class Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;
.super Ljava/lang/Object;
.source "RamMonitorPreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

.field final synthetic val$s:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;Ljava/lang/CharSequence;)V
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

    .line 201
    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

    iput-object p2, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->val$s:Ljava/lang/CharSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 204
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmRunning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmCleaning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 205
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroidx/preference/Preference;

    move-result-object v0

    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$2$1;->val$s:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 207
    :cond_2b
    return-void
.end method
