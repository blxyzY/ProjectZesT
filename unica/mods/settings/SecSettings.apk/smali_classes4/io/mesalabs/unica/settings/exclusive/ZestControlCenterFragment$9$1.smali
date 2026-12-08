.class Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

.field final synthetic val$s:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;Landroid/content/SharedPreferences;)V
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

    .line 318
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->val$s:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 321
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->val$s:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;->val$key:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 322
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;->val$p:Landroidx/preference/Preference;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;->val$labels:[Ljava/lang/String;

    aget-object p2, v1, p2

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 323
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {p2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    .line 324
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 325
    return-void
.end method
