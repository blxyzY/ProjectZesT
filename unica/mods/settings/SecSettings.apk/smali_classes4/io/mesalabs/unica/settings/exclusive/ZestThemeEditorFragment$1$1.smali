.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1$1;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 112
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;->val$cr:Landroid/content/ContentResolver;

    const-string v1, "zest_exclusive_theme"

    invoke-static {v0, v1, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 113
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_custom_enabled"

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 114
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 115
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$mbindAll(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;)V

    .line 116
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 117
    return-void
.end method
