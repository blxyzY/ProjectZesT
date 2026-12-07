.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

.field final synthetic val$cr:Landroid/content/ContentResolver;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$curBadge:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentResolver;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 181
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$curBadge:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$cr:Landroid/content/ContentResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 184
    new-instance p1, Landroid/widget/EditText;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 185
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$curBadge:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$curBadge:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 187
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 188
    const-string v1, "Custom Hero Badge Text"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 189
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;

    invoke-direct {v1, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;Landroid/widget/EditText;)V

    .line 190
    const p1, 0x104000a

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 199
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 200
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 201
    const/4 p1, 0x1

    return p1
.end method
