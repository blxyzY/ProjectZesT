.class final Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeClick;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BlurModeClick"
.end annotation


# instance fields
.field final frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeClick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .locals 1

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$BlurModeClick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->showBlurModeDialog()V

    const/4 v0, 0x1

    return v0
.end method
