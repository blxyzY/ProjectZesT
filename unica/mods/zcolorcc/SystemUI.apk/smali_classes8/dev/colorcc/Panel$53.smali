.class public final synthetic Ldev/colorcc/Panel$53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$53;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$53;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$53;->f$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$53;->f$1:Ljava/lang/Object;

    invoke-virtual {v0, p0, p1}, Ldev/colorcc/Panel;->lambda$wireTile$82$dev-colorcc-Panel(Ljava/lang/Object;Landroid/view/View;)Z

    move-result p0

    return p0
.end method
