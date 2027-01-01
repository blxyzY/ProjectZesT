.class Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2;
.super Ljava/lang/Object;
.source "ZestAnimationFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindStylePicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 6

    .line 98
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 99
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 100
    :cond_a
    nop

    .line 102
    :try_start_b
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "zlauncher_anim_style"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_16

    .line 103
    goto :goto_18

    :catchall_16
    move-exception v2

    move v2, v1

    .line 104
    :goto_18
    if-ltz v2, :cond_23

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->-$$Nest$sfgetSTYLE_LABELS()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    if-lt v2, v3, :cond_22

    goto :goto_23

    :cond_22
    move v1, v2

    .line 105
    :cond_23
    :goto_23
    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    .line 106
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 107
    if-eqz p1, :cond_2f

    goto :goto_31

    :cond_2f
    const-string p1, "Open & Close Style"

    :goto_31
    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->-$$Nest$sfgetSTYLE_LABELS()[Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2$1;

    invoke-direct {v3, p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$2;Landroid/content/Context;)V

    .line 108
    invoke-virtual {p1, v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 118
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 119
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 120
    const/4 p1, 0x1

    return p1
.end method
