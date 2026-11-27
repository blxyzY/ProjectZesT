.class public final synthetic Ldev/colorcc/Panel$44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$44;->f$0:Ldev/colorcc/Panel;

    iput p2, p0, Ldev/colorcc/Panel$44;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$44;->f$0:Ldev/colorcc/Panel;

    iget p0, p0, Ldev/colorcc/Panel$44;->f$1:I

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel;->lambda$followTiles$96$dev-colorcc-Panel(I)V

    return-void
.end method
