.class Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$1;
.super Ljava/lang/Object;
.source "ZestIosStatusBarFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindBatteryPctToggle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 68
    instance-of p1, p2, Ljava/lang/Boolean;

    const/4 v0, 0x0

    if-nez p1, :cond_6

    return v0

    .line 69
    :cond_6
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 70
    if-nez p1, :cond_f

    return v0

    .line 71
    :cond_f
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 73
    :try_start_15
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zlauncher_show_battery_pct"

    invoke-static {v0, v1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_1f

    goto :goto_20

    .line 74
    :catchall_1f
    move-exception v0

    :goto_20
    nop

    .line 76
    :try_start_21
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    if-eqz p2, :cond_pix_off

    const/4 p2, 0x0

    goto :goto_pix_set

    :cond_pix_off
    const/4 p2, 0x1

    :goto_pix_set
    const-string v0, "pix_icon_only"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_2b

    goto :goto_2c

    .line 77
    :catchall_2b
    move-exception p1

    :goto_2c
    nop

    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "com.android.systemui"

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->restartPackage(Landroid/content/Context;Ljava/lang/String;)V

    .line 78
    const/4 p1, 0x1

    return p1
.end method
