.class public final synthetic Ldev/colorcc/Panel$Player$17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Player;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Player;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Player$17;->f$0:Ldev/colorcc/Panel$Player;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Player$17;->f$0:Ldev/colorcc/Panel$Player;

    check-cast p1, Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Player;->lambda$new$16$dev-colorcc-Panel$Player(Landroid/media/session/MediaController$TransportControls;)V

    return-void
.end method
