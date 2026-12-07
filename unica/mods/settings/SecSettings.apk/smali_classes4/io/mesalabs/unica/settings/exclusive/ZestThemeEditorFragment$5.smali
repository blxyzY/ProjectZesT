.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;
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


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/ContentResolver;Landroid/content/Context;)V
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

    .line 209
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 5

    .line 212
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_exclusive_theme"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 213
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_custom_enabled"

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 214
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_accent"

    const v2, -0xc74208

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 215
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_bg_top"

    const v2, -0xf8e1ca

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 216
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_bg_bottom"

    const v2, -0xfcf4ea

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 217
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_glow_alpha"

    const/16 v2, 0x46

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 218
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_badge_text"

    const-string v2, "Custom Theme"

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 219
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$mbindAll(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;)V

    .line 220
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 221
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;->val$ctx:Landroid/content/Context;

    const-string v0, "Theme reset to default"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 222
    const/4 p1, 0x1

    return p1
.end method
