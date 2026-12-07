.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;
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


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/ContentResolver;)V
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

    .line 130
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;->val$cr:Landroid/content/ContentResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 4

    .line 133
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 134
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "zest_theme_custom_enabled"

    invoke-static {p2, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 135
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 136
    const/4 p1, 0x1

    return p1
.end method
