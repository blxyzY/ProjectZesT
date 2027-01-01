.class Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;
.super Ljava/lang/Object;
.source "ZestIosStatusBarFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;Landroid/content/Context;)V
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

    .line 128
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 131
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;->val$c:Landroid/content/Context;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$key:Ljava/lang/String;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$defVal:I

    invoke-static {p1, p2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$smwriteSystemInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 132
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$mrefreshSummaries(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V

    .line 133
    return-void
.end method
