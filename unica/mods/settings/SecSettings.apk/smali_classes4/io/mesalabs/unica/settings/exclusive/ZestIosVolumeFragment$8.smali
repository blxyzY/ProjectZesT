.class Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;
.super Ljava/lang/Object;
.source "ZestIosVolumeFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->showAppPickerDialog(Landroidx/preference/Preference;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$pref:Landroidx/preference/Preference;

.field final synthetic val$selected:Ljava/util/Set;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;Landroidx/preference/Preference;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 310
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$sp:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$selected:Ljava/util/Set;

    iput-object p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$pref:Landroidx/preference/Preference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 313
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$key:Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$selected:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 314
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$pref:Landroidx/preference/Preference;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->val$key:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mupdateAppPickerSummary(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroidx/preference/Preference;Ljava/lang/String;)V

    .line 315
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$8;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)V

    .line 316
    return-void
.end method
