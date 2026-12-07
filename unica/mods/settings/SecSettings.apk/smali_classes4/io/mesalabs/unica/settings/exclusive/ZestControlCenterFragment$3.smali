.class Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

.field final synthetic val$defVal:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$labels:[Ljava/lang/String;

.field final synthetic val$p:Landroidx/preference/Preference;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Landroidx/preference/Preference;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$key:Ljava/lang/String;

    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$defVal:I

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$labels:[Ljava/lang/String;

    iput-object p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$title:Ljava/lang/String;

    iput-object p6, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$p:Landroidx/preference/Preference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    .line 143
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 144
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 145
    const/4 v1, 0x1

    if-eqz p1, :cond_44

    if-nez v0, :cond_12

    goto :goto_44

    .line 146
    :cond_12
    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$key:Ljava/lang/String;

    iget v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$defVal:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 147
    if-ltz v2, :cond_21

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$labels:[Ljava/lang/String;

    array-length v3, v3

    if-lt v2, v3, :cond_23

    :cond_21
    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$defVal:I

    .line 148
    :cond_23
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$title:Ljava/lang/String;

    .line 149
    invoke-virtual {v3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->val$labels:[Ljava/lang/String;

    new-instance v4, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3$1;

    invoke-direct {v4, p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;Landroid/content/SharedPreferences;)V

    .line 150
    invoke-virtual {p1, v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 159
    const/high16 v0, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 160
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 161
    return v1

    .line 145
    :cond_44
    :goto_44
    return v1
.end method
