.class public final synthetic Ldev/colorcc/Panel$117;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:F

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;FIII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$117;->f$0:Ldev/colorcc/Panel;

    iput p2, p0, Ldev/colorcc/Panel$117;->f$1:F

    iput p3, p0, Ldev/colorcc/Panel$117;->f$2:I

    iput p4, p0, Ldev/colorcc/Panel$117;->f$3:I

    iput p5, p0, Ldev/colorcc/Panel$117;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$117;->f$0:Ldev/colorcc/Panel;

    iget v1, p0, Ldev/colorcc/Panel$117;->f$1:F

    iget v2, p0, Ldev/colorcc/Panel$117;->f$2:I

    iget v3, p0, Ldev/colorcc/Panel$117;->f$3:I

    iget p0, p0, Ldev/colorcc/Panel$117;->f$4:I

    invoke-virtual {v0, v1, v2, v3, p0}, Ldev/colorcc/Panel;->lambda$readControlsInBackground$48$dev-colorcc-Panel(FIII)V

    return-void
.end method
