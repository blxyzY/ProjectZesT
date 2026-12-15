.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

.field final synthetic val$baseSummaryRes:Ljava/lang/String;

.field final synthetic val$enabledKey:Ljava/lang/String;

.field final synthetic val$p:Landroidx/preference/Preference;

.field final synthetic val$pluginId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 299
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$p:Landroidx/preference/Preference;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$enabledKey:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$pluginId:Ljava/lang/String;

    iput-object p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$baseSummaryRes:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 6

    .line 302
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$p:Landroidx/preference/Preference;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$enabledKey:Ljava/lang/String;

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$pluginId:Ljava/lang/String;

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;->val$baseSummaryRes:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mshowPluginDialog(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    const/4 p1, 0x1

    return p1
.end method
