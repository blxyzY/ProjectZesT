.class public final synthetic Ldev/colorcc/Panel$Editor$68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Editor;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:[F


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;[F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$68;->f$0:Ldev/colorcc/Panel$Editor;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$68;->f$1:Landroid/view/View;

    iput-object p3, p0, Ldev/colorcc/Panel$Editor$68;->f$2:[F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$68;->f$0:Ldev/colorcc/Panel$Editor;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor$68;->f$1:Landroid/view/View;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$68;->f$2:[F

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel$Editor;->lambda$drop$44$dev-colorcc-Panel$Editor(Landroid/view/View;[F)V

    return-void
.end method
