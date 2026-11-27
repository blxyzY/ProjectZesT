.class public final synthetic Ldev/colorcc/Panel$22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Ldev/colorcc/Panel$Bound;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;Ldev/colorcc/Panel$Bound;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$22;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$22;->f$1:Ldev/colorcc/Panel$Bound;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$22;->f$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$22;->f$1:Ldev/colorcc/Panel$Bound;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel;->lambda$unbindTiles$77$dev-colorcc-Panel(Ldev/colorcc/Panel$Bound;)V

    return-void
.end method
