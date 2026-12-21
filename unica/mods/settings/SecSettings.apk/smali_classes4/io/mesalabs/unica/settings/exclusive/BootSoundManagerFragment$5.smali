.class Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$5;
.super Ljava/lang/Object;
.source "BootSoundManagerFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->confirmReset()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 262
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 265
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->-$$Nest$mresetBootSound(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    .line 266
    return-void
.end method
