.class public final synthetic Ldev/colorcc/Panel$49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$49;->f$0:Ldev/colorcc/Panel;

    iput p2, p0, Ldev/colorcc/Panel$49;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$49;->f$0:Ldev/colorcc/Panel;

    iget p0, p0, Ldev/colorcc/Panel$49;->f$1:F

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel;->lambda$onShadeExpansion$45$dev-colorcc-Panel(F)V

    return-void
.end method
