.class public final synthetic Ldev/colorcc/Panel$Editor$67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Editor;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$67;->f$0:Ldev/colorcc/Panel$Editor;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$67;->f$1:Landroid/view/View;

    iput p3, p0, Ldev/colorcc/Panel$Editor$67;->f$2:I

    iput p4, p0, Ldev/colorcc/Panel$Editor$67;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$67;->f$0:Ldev/colorcc/Panel$Editor;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor$67;->f$1:Landroid/view/View;

    iget v2, p0, Ldev/colorcc/Panel$Editor$67;->f$2:I

    iget p0, p0, Ldev/colorcc/Panel$Editor$67;->f$3:I

    invoke-virtual {v0, v1, v2, p0}, Ldev/colorcc/Panel$Editor;->lambda$new$22$dev-colorcc-Panel$Editor(Landroid/view/View;II)V

    return-void
.end method
