.class Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;
.super Ljava/lang/Object;
.source "ZestAnimationFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSecureToggle(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;Ljava/lang/String;)V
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

    .line 74
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 6

    .line 77
    instance-of p1, p2, Ljava/lang/Boolean;

    const/4 v0, 0x0

    if-nez p1, :cond_6

    return v0

    .line 78
    :cond_6
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 79
    if-nez p1, :cond_f

    return v0

    .line 81
    :cond_f
    nop

    .line 82
    const/4 v1, 0x1

    :try_start_11
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;->val$key:Ljava/lang/String;

    .line 84
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_20

    move v0, v1

    .line 81
    :cond_20
    invoke-static {p1, v2, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_24

    goto :goto_25

    .line 86
    :catchall_24
    move-exception p1

    :goto_25
    nop

    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "com.sec.android.app.launcher"

    invoke-static {p1, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->restartPackage(Landroid/content/Context;Ljava/lang/String;)V

    .line 87
    return v1
.end method
