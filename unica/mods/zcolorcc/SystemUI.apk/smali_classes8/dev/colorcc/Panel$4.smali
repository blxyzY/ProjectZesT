.class Ldev/colorcc/Panel$4;
.super Landroid/media/session/MediaController$Callback;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 525
    iput-object p1, p0, Ldev/colorcc/Panel$4;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method

.method static synthetic lambda$onMetadataChanged$1(Ldev/colorcc/Panel;)V
    .locals 0

    .line 527
    invoke-static {p0}, Ldev/colorcc/Panel;->access$1500(Ldev/colorcc/Panel;)V

    return-void
.end method

.method static synthetic lambda$onPlaybackStateChanged$0(Ldev/colorcc/Panel;)V
    .locals 0

    .line 526
    invoke-static {p0}, Ldev/colorcc/Panel;->access$1500(Ldev/colorcc/Panel;)V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .locals 0

    .line 527
    iget-object p0, p0, Ldev/colorcc/Panel$4;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$4$1;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$4$1;-><init>(Ldev/colorcc/Panel;)V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .locals 0

    .line 526
    iget-object p0, p0, Ldev/colorcc/Panel$4;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$4$0;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$4$0;-><init>(Ldev/colorcc/Panel;)V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method
