.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 283
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v2, v2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-static {v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mputString(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$p:Landroidx/preference/Preference;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$labels:[Ljava/lang/String;

    aget-object p2, v1, p2

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 285
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 286
    return-void
.end method
