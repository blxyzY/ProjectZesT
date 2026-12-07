.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindRgbSeek(Landroid/content/Context;Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

.field final synthetic val$channel:I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$sb:Landroidx/preference/SeekBarPreference;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;ILandroidx/preference/SeekBarPreference;)V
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

    .line 236
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$ctx:Landroid/content/Context;

    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$channel:I

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$sb:Landroidx/preference/SeekBarPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 7

    .line 239
    instance-of p1, p2, Ljava/lang/Integer;

    if-eqz p1, :cond_b

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    .line 240
    :goto_c
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$ctx:Landroid/content/Context;

    invoke-static {p2}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomAccent(Landroid/content/Context;)I

    move-result p2

    .line 241
    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 242
    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 243
    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    .line 244
    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$channel:I

    const/4 v3, 0x1

    if-nez v2, :cond_25

    move v0, p1

    goto :goto_2c

    .line 245
    :cond_25
    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$channel:I

    if-ne v2, v3, :cond_2b

    move v1, p1

    goto :goto_2c

    .line 246
    :cond_2b
    move p2, p1

    .line 247
    :goto_2c
    invoke-static {v0, v1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    .line 248
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zest_theme_accent"

    invoke-static {v0, v1, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 249
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zest_theme_custom_enabled"

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 250
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->val$sb:Landroidx/preference/SeekBarPreference;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 251
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    const-string v0, "zest_theme_accent_hex"

    invoke-virtual {p1, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    .line 252
    if-eqz p1, :cond_60

    invoke-static {p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$smtoHex(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 253
    :cond_60
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-virtual {p1, v1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    .line 254
    instance-of p2, p1, Landroidx/preference/TwoStatePreference;

    if-eqz p2, :cond_6f

    check-cast p1, Landroidx/preference/TwoStatePreference;

    invoke-virtual {p1, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 255
    :cond_6f
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 256
    return v3
.end method
