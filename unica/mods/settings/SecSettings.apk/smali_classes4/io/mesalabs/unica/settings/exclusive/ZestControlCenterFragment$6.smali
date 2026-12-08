.class Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->showAppPickerForKind(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$kind:Ljava/lang/String;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;)V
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

    .line 238
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$sp:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$kind:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$apps:Ljava/util/List;

    iput-object p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$ctx:Landroid/content/Context;

    iput-object p6, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 241
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 242
    const-string v0, "app."

    if-nez p2, :cond_21

    .line 243
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$kind:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    .line 245
    :cond_21
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$kind:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$apps:Ljava/util/List;

    const/4 v2, 0x1

    sub-int/2addr p2, v2

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    aget-object p2, p2, v2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 247
    :goto_43
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 248
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    .line 249
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;->val$label:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " updated"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 250
    return-void
.end method
