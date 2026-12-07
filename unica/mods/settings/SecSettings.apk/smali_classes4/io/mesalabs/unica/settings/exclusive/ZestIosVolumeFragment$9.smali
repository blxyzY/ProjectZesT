.class Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;
.super Ljava/lang/Object;
.source "ZestIosVolumeFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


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

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$selected:Ljava/util/Set;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/util/List;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 302
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;->val$apps:Ljava/util/List;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;->val$selected:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .registers 4

    .line 305
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;->val$apps:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 p2, 0x1

    aget-object p1, p1, p2

    .line 306
    if-eqz p3, :cond_13

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;->val$selected:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 307
    :cond_13
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$9;->val$selected:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 308
    :goto_18
    return-void
.end method
