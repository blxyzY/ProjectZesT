.class final Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeDialogClick;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BlurModeDialogClick"
.end annotation


# instance fields
.field final frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeDialogClick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeDialogClick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    const-string v1, "unica_cc_blur_mode"

    invoke-virtual {v0, v1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->writeGlobalInt(Ljava/lang/String;I)V

    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->updateBlurModeSummary()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
