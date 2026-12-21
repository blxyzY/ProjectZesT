.class Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;
.super Ljava/lang/Object;
.source "CustomSystemAppFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->confirmRemove(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

.field final synthetic val$appDir:Ljava/io/File;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Ljava/io/File;Landroid/content/Context;Ljava/lang/String;)V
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

    .line 309
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->val$appDir:Ljava/io/File;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 312
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->val$appDir:Ljava/io/File;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->-$$Nest$smdeleteRecursive(Ljava/io/File;)V

    .line 313
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->-$$Nest$mrefreshInstalledList(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;)V

    .line 314
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;->val$name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Removed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " (reboot to apply)"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 315
    return-void
.end method
