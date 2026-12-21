.class Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$3;
.super Ljava/lang/Object;
.source "CustomSystemAppFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->installApk(Landroid/net/Uri;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Landroid/content/Context;)V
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

    .line 182
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$3;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 185
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$3;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->-$$Nest$smrebootDevice(Landroid/content/Context;)V

    .line 186
    return-void
.end method
