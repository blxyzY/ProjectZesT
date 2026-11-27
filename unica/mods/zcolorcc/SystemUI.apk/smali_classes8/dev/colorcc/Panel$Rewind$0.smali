.class public final synthetic Ldev/colorcc/Panel$Rewind$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Rewind;

.field public final synthetic f$1:F

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Rewind;FF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Rewind$0;->f$0:Ldev/colorcc/Panel$Rewind;

    iput p2, p0, Ldev/colorcc/Panel$Rewind$0;->f$1:F

    iput p3, p0, Ldev/colorcc/Panel$Rewind$0;->f$2:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind$0;->f$0:Ldev/colorcc/Panel$Rewind;

    iget v1, p0, Ldev/colorcc/Panel$Rewind$0;->f$1:F

    iget p0, p0, Ldev/colorcc/Panel$Rewind$0;->f$2:F

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel$Rewind;->lambda$onAnimationUpdate$0$dev-colorcc-Panel$Rewind(FF)V

    return-void
.end method
