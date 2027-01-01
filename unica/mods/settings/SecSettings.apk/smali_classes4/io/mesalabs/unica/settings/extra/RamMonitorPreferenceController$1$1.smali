.class Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;
.super Ljava/lang/Object;
.source "RamMonitorPreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

.field final synthetic val$count:I

.field final synthetic val$freed:J

.field final synthetic val$updated:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;Ljava/lang/CharSequence;JI)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    iput-object p2, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$updated:Ljava/lang/CharSequence;

    iput-wide p3, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$freed:J

    iput p5, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$count:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 163
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fputmCleaning(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;Z)V

    .line 164
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 165
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmPreference(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroidx/preference/Preference;

    move-result-object v0

    iget-object v2, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$updated:Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 167
    :cond_1f
    iget-wide v2, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$freed:J

    const-wide/32 v4, 0x100000

    cmp-long v0, v2, v4

    if-ltz v0, :cond_4a

    .line 168
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    # getter for: Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;
    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->access$200(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;

    move-result-object v0

    iget-wide v2, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$freed:J

    invoke-static {v0, v2, v3}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RAM cleaned: freed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_65

    .line 169
    :cond_4a
    iget v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->val$count:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RAM cleaned ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " background apps stopped)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 170
    :goto_65
    iget-object v2, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;->this$1:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;

    iget-object v2, v2, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    # getter for: Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;
    invoke-static {v2}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->access$300(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 171
    return-void
.end method
