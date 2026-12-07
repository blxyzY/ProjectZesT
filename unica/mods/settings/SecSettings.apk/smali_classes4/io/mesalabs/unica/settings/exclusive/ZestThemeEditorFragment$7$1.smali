.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 270
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 273
    if-nez p2, :cond_1a

    .line 274
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$title:Ljava/lang/String;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$settingKey:Ljava/lang/String;

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget v2, v2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$curColor:I

    invoke-static {p1, p2, v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$mshowHexInputDialog(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_3a

    .line 276
    :cond_1a
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$settingKey:Ljava/lang/String;

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$sfgetSWATCH_COLORS()[I

    move-result-object v1

    aget p2, v1, p2

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 277
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object p1, p1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;->val$ctx:Landroid/content/Context;

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$menableCustomAndRefresh(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;)V

    .line 279
    :goto_3a
    return-void
.end method
