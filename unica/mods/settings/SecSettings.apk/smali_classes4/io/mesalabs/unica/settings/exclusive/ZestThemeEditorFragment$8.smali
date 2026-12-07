.class Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;
.super Ljava/lang/Object;
.source "ZestThemeEditorFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->showHexInputDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$settingKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;)V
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

    .line 297
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$settingKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 300
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 301
    const-string p2, "#"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 303
    :cond_27
    :try_start_27
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    .line 304
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$settingKey:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 305
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$ctx:Landroid/content/Context;

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->-$$Nest$menableCustomAndRefresh(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;)V
    :try_end_40
    .catchall {:try_start_27 .. :try_end_40} :catchall_41

    .line 308
    goto :goto_4e

    .line 306
    :catchall_41
    move-exception p1

    .line 307
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;->val$ctx:Landroid/content/Context;

    const-string p2, "Invalid hex color (use #RRGGBB)"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 309
    :goto_4e
    return-void
.end method
