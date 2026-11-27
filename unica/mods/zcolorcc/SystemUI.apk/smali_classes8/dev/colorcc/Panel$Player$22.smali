.class public final synthetic Ldev/colorcc/Panel$Player$22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(FJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldev/colorcc/Panel$Player$22;->f$0:F

    iput-wide p2, p0, Ldev/colorcc/Panel$Player$22;->f$1:J

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget v0, p0, Ldev/colorcc/Panel$Player$22;->f$0:F

    iget-wide v1, p0, Ldev/colorcc/Panel$Player$22;->f$1:J

    check-cast p1, Landroid/media/session/MediaController$TransportControls;

    invoke-static {v0, v1, v2, p1}, Ldev/colorcc/Panel$Player;->lambda$new$5(FJLandroid/media/session/MediaController$TransportControls;)V

    return-void
.end method
