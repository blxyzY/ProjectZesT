.class Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;
.super Ljava/lang/Object;
.source "ZestIosStatusBarFragment.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;Landroid/widget/TextView;Landroid/content/Context;)V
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

    .line 110
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->val$tv:Landroid/widget/TextView;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 6

    .line 113
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$min:I

    add-int/2addr p1, p2

    .line 114
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->val$tv:Landroid/widget/TextView;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$suffix:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    if-eqz p3, :cond_46

    .line 116
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->val$c:Landroid/content/Context;

    iget-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget-object p3, p3, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$key:Ljava/lang/String;

    invoke-static {p2, p3, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$smwriteSystemInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 117
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$p:Landroidx/preference/Preference;

    iget-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;

    iget-object p3, p3, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$suffix:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 119
    :cond_46
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 120
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 121
    return-void
.end method
