.class Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;
.super Ljava/lang/Object;
.source "ZestAnimationFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->bindSpeedPicker()V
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

    .line 140
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 6

    .line 143
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 144
    if-nez p1, :cond_a

    const/4 p1, 0x0

    return p1

    .line 145
    :cond_a
    nop

    .line 147
    const/4 v0, 0x2

    :try_start_c
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "zlauncher_speed_preset"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_17

    .line 148
    goto :goto_19

    :catchall_17
    move-exception v1

    move v1, v0

    .line 149
    :goto_19
    if-ltz v1, :cond_24

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->-$$Nest$sfgetSPEED_LABELS()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-lt v1, v2, :cond_23

    goto :goto_24

    :cond_23
    move v0, v1

    .line 150
    :cond_24
    :goto_24
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 151
    const-string v2, "Animation Speed"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment;->-$$Nest$sfgetSPEED_LABELS()[Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;

    invoke-direct {v3, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestAnimationFragment$3;Landroid/content/Context;)V

    .line 152
    invoke-virtual {v1, v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 162
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 163
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 164
    const/4 p1, 0x1

    return p1
.end method
