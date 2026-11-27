.class public final synthetic Ldev/colorcc/Panel$Player$25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Player;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Player;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Player$25;->f$0:Ldev/colorcc/Panel$Player;

    iput p2, p0, Ldev/colorcc/Panel$Player$25;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Player$25;->f$0:Ldev/colorcc/Panel$Player;

    iget p0, p0, Ldev/colorcc/Panel$Player$25;->f$1:F

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$Player;->lambda$new$8$dev-colorcc-Panel$Player(F)V

    return-void
.end method
