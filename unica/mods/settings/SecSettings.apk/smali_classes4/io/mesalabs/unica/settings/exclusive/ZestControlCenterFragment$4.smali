.class Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->showKindSelector()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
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
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 198
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$sfgetAPP_KINDS()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p2

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$sfgetAPP_LABELS()[Ljava/lang/String;

    move-result-object v1

    aget-object p2, v1, p2

    invoke-static {p1, v0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mshowAppPickerForKind(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    return-void
.end method
