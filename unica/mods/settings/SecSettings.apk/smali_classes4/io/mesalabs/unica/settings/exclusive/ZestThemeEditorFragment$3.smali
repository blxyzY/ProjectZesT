.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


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

.field final synthetic val$sb:Landroidx/preference/SeekBarPreference;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/ContentResolver;Landroidx/preference/SeekBarPreference;)V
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

    .line 163
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->val$cr:Landroid/content/ContentResolver;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->val$sb:Landroidx/preference/SeekBarPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 166
    instance-of p1, p2, Ljava/lang/Integer;

    if-eqz p1, :cond_b

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_d

    :cond_b
    const/16 p1, 0x46

    .line 167
    :goto_d
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_glow_alpha"

    invoke-static {p2, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 168
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_custom_enabled"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 169
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->val$sb:Landroidx/preference/SeekBarPreference;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 170
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 171
    return v1
.end method
