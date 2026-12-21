.class Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$4;
.super Ljava/lang/Object;
.source "BootSoundManagerFragment.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->playPreview()V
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

    .line 232
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 2

    .line 235
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->-$$Nest$mstopPreview(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    .line 236
    return-void
.end method
