.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final mAction:I

.field public final mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

.field public final mItem:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;->mItem:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;->mAction:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    # mAction: 0=disable, 1=enable, 2=confirmUninstall, 3=doUninstall, 4=restore
    iget p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;->mAction:I

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iget-object p0, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ActionClickListener;->mItem:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    if-nez p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p2, p0, v0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->setAppEnabled(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;Z)V

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-virtual {p2, p0, v0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->setAppEnabled(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;Z)V

    return-void

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    invoke-virtual {p2, p0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->confirmUninstall(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;)V

    return-void

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    invoke-virtual {p2, p0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->uninstallApp(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;)V

    return-void

    :cond_3
    invoke-virtual {p2, p0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->restoreApp(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;)V

    return-void
.end method
