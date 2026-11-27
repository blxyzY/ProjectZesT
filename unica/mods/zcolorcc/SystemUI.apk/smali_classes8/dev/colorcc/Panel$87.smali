.class public final synthetic Ldev/colorcc/Panel$87;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Z

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;ZF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$87;->f$0:Ldev/colorcc/Panel;

    iput-boolean p2, p0, Ldev/colorcc/Panel$87;->f$1:Z

    iput p3, p0, Ldev/colorcc/Panel$87;->f$2:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$87;->f$0:Ldev/colorcc/Panel;

    iget-boolean v1, p0, Ldev/colorcc/Panel$87;->f$1:Z

    iget p0, p0, Ldev/colorcc/Panel$87;->f$2:F

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel;->lambda$applyBrightness$86$dev-colorcc-Panel(ZF)V

    return-void
.end method
