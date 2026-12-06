.class public final Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$ItemClick;
.super Ljava/lang/Object;
.source "FontManagerFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final mFrag:Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;

.field public final mKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$ItemClick;->mFrag:Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$ItemClick;->mKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroidx/preference/Preference;)Z
    .locals 2

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$ItemClick;->mFrag:Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$ItemClick;->mKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->handleClick(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method
