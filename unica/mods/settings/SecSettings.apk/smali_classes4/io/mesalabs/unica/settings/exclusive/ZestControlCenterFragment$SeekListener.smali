.class final Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SeekListener"
.end annotation


# instance fields
.field final frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

.field final key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;->frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p2, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;->frag:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$SeekListener;->key:Ljava/lang/String;

    invoke-virtual {v2, p2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->writeGlobalInt(Ljava/lang/String;I)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_0
    return v1
.end method
