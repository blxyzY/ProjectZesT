.class Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;
.super Ljava/lang/Object;
.source "ZestAnimationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;

.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 152
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 156
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;->val$c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zlauncher_speed_preset"

    invoke-static {v0, v1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_d

    .line 157
    :catchall_c
    move-exception p2

    :goto_d
    nop

    .line 158
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-static {p2}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->-$$Nest$mupdateSpeedSummary(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;)V

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;->val$c:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher"

    invoke-static {p2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->restartPackage(Landroid/content/Context;Ljava/lang/String;)V

    .line 159
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 160
    return-void
.end method
