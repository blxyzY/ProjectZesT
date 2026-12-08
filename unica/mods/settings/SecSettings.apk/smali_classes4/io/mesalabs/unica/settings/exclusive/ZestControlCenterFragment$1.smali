.class Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V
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

    .line 127
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    .line 130
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 131
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 132
    if-eqz p1, :cond_36

    if-eqz v0, :cond_36

    .line 134
    :try_start_10
    new-instance v1, Landroid/content/Intent;

    const-string v2, "dev.flexy.controlcenter.HAPTIC_TRY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 135
    const-string v2, "style"

    const-string v3, "haptic_style"

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 136
    const-string v2, "strength"

    const-string v3, "haptic_strength"

    const/16 v4, 0x64

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 137
    invoke-virtual {p1, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_33
    .catchall {:try_start_10 .. :try_end_33} :catchall_34

    goto :goto_35

    .line 138
    :catchall_34
    move-exception p1

    :goto_35
    nop

    .line 140
    :cond_36
    const/4 p1, 0x1

    return p1
.end method
