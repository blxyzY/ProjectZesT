.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;Landroid/widget/EditText;)V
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

    .line 190
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 193
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 194
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_16

    const-string p1, "Custom Theme"

    .line 195
    :cond_16
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_badge_text"

    invoke-static {p2, v0, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 196
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;->val$ctx:Landroid/content/Context;

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$menableCustomAndRefresh(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;)V

    .line 197
    return-void
.end method
