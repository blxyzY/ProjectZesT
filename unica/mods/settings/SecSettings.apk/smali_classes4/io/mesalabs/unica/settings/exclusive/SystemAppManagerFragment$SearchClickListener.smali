.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final mClear:Z

.field public final mEditText:Landroid/widget/EditText;

.field public final mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Landroid/widget/EditText;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mEditText:Landroid/widget/EditText;

    iput-boolean p3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mClear:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-boolean p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mClear:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    const-string p2, ""

    iput-object p2, p1, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->mSearchQuery:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iput-object p1, p2, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->mSearchQuery:Ljava/lang/String;

    :goto_0
    iget-object p0, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$SearchClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->refreshList()V

    return-void
.end method
