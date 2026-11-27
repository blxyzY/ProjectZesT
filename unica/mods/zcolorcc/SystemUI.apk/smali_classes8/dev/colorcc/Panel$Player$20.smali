.class public final synthetic Ldev/colorcc/Panel$Player$20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/media/session/PlaybackState$CustomAction;


# direct methods
.method public synthetic constructor <init>(Landroid/media/session/PlaybackState$CustomAction;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Player$20;->f$0:Landroid/media/session/PlaybackState$CustomAction;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Player$20;->f$0:Landroid/media/session/PlaybackState$CustomAction;

    check-cast p1, Landroid/media/session/MediaController$TransportControls;

    invoke-static {p0, p1}, Ldev/colorcc/Panel$Player;->lambda$showActions$20(Landroid/media/session/PlaybackState$CustomAction;Landroid/media/session/MediaController$TransportControls;)V

    return-void
.end method
