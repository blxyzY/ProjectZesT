.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindList(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

.field final synthetic val$def:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$labels:[Ljava/lang/String;

.field final synthetic val$p:Landroidx/preference/Preference;

.field final synthetic val$values:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroidx/preference/Preference;[Ljava/lang/String;)V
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

    .line 265
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$def:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    iput-object p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$p:Landroidx/preference/Preference;

    iput-object p6, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$labels:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    .line 268
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 269
    const/4 v0, 0x1

    if-nez p1, :cond_a

    return v0

    .line 270
    :cond_a
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mreadPrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$key:Ljava/lang/String;

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$def:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 271
    nop

    .line 272
    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_30

    .line 273
    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 274
    nop

    .line 275
    move v2, v3

    goto :goto_30

    .line 272
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 278
    :cond_30
    :goto_30
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$p:Landroidx/preference/Preference;

    .line 279
    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$labels:[Ljava/lang/String;

    new-instance v3, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;

    invoke-direct {v3, p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;)V

    .line 280
    invoke-virtual {p1, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 288
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 289
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 290
    return v0
.end method
