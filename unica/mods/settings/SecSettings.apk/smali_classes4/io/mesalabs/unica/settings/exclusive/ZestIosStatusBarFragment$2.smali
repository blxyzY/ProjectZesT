.class Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;
.super Ljava/lang/Object;
.source "ZestIosStatusBarFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindSlider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

.field final synthetic val$defVal:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$max:I

.field final synthetic val$min:I

.field final synthetic val$p:Landroidx/preference/Preference;

.field final synthetic val$suffix:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;Ljava/lang/String;IIILjava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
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

    .line 86
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$key:Ljava/lang/String;

    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$defVal:I

    iput p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$min:I

    iput p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$max:I

    iput-object p6, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$suffix:Ljava/lang/String;

    iput-object p7, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$p:Landroidx/preference/Preference;

    iput-object p8, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 9

    .line 89
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 90
    if-nez p1, :cond_a

    const/4 p1, 0x0

    return p1

    .line 91
    :cond_a
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$key:Ljava/lang/String;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$defVal:I

    invoke-static {p1, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$smreadSystemInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 92
    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$min:I

    if-ge v0, v1, :cond_18

    iget v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$min:I

    .line 93
    :cond_18
    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$max:I

    if-le v0, v1, :cond_1e

    iget v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$max:I

    .line 95
    :cond_1e
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 96
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, v1

    float-to-int v4, v4

    .line 99
    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v5, v1

    float-to-int v5, v5

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-virtual {v2, v4, v5, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 101
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 103
    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$suffix:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 108
    iget v5, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$max:I

    iget v6, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$min:I

    sub-int/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setMax(I)V

    .line 109
    iget v5, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$min:I

    sub-int/2addr v0, v5

    invoke-virtual {v4, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 110
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;

    invoke-direct {v0, p0, v1, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 123
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;->val$title:Ljava/lang/String;

    .line 126
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 127
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;

    invoke-direct {v1, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$2;Landroid/content/Context;)V

    .line 128
    const-string p1, "Reset"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 135
    const v0, 0x104000a

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 136
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 137
    return v3
.end method
