.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->showPluginDialog(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

.field final synthetic val$baseSummaryRes:Ljava/lang/String;

.field final synthetic val$enabledKey:Ljava/lang/String;

.field final synthetic val$pref:Landroidx/preference/Preference;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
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

    .line 328
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->val$pref:Landroidx/preference/Preference;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->val$enabledKey:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->val$baseSummaryRes:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 331
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->val$pref:Landroidx/preference/Preference;

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->val$enabledKey:Ljava/lang/String;

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;->val$baseSummaryRes:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mupdatePluginSummary(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    return-void
.end method
