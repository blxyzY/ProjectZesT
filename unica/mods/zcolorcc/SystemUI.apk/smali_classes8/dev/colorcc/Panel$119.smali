.class public final synthetic Ldev/colorcc/Panel$119;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$119;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$119;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Ldev/colorcc/Panel$119;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$119;->f$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$119;->f$1:Ljava/lang/Object;

    iget-object p0, p0, Ldev/colorcc/Panel$119;->f$2:Landroid/view/View;

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel;->lambda$wireTile$80$dev-colorcc-Panel(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method
