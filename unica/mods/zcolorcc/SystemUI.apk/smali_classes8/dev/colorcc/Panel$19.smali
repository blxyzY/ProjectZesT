.class public final synthetic Ldev/colorcc/Panel$19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Landroid/widget/FrameLayout$LayoutParams;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;Landroid/widget/FrameLayout$LayoutParams;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$19;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$19;->f$1:Landroid/widget/FrameLayout$LayoutParams;

    iput p3, p0, Ldev/colorcc/Panel$19;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$19;->f$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$19;->f$1:Landroid/widget/FrameLayout$LayoutParams;

    iget p0, p0, Ldev/colorcc/Panel$19;->f$2:I

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel;->lambda$fitEditor$26$dev-colorcc-Panel(Landroid/widget/FrameLayout$LayoutParams;I)V

    return-void
.end method
