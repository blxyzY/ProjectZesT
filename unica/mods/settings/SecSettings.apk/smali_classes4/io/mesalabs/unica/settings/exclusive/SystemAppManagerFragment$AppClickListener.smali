.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

.field public final mItem:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;->mItem:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroidx/preference/Preference;)Z
    .locals 1

    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iget-object p0, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;->mItem:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    invoke-virtual {p1, p0}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->showAppActionDialog(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;)V

    const/4 p0, 0x1

    return p0
.end method
