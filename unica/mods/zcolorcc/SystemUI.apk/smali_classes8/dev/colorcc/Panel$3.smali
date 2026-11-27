.class Ldev/colorcc/Panel$3;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ldev/colorcc/SideSlide$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 488
    iput-object p1, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply()V
    .locals 0

    .line 513
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1400(Ldev/colorcc/Panel;)V

    return-void
.end method

.method public drawn()Z
    .locals 0

    .line 507
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1100(Ldev/colorcc/Panel;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result p0

    return p0
.end method

.method public locked()Z
    .locals 0

    .line 509
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {p0}, Ldev/colorcc/Panel;->locked()Z

    move-result p0

    return p0
.end method

.method public onAway()V
    .locals 1

    .line 511
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$1300(Ldev/colorcc/Panel;F)V

    return-void
.end method

.method public onSlideIn()V
    .locals 1

    .line 510
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$1300(Ldev/colorcc/Panel;F)V

    return-void
.end method

.method public pieces()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/colorcc/SideSlide$Piece;",
            ">;"
        }
    .end annotation

    .line 490
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 491
    iget-object v1, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$900(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/colorcc/Panel$Body;

    iget-object v2, v2, Ldev/colorcc/Panel$Body;->piece:Ldev/colorcc/SideSlide$Piece;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 492
    :cond_0
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1000(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/colorcc/Panel$Body;

    iget-object v1, v1, Ldev/colorcc/Panel$Body;->piece:Ldev/colorcc/SideSlide$Piece;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method public rootHeight()I
    .locals 0

    .line 508
    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {p0}, Ldev/colorcc/Panel;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    return p0
.end method

.method public shown()Z
    .locals 4

    .line 498
    iget-object v0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1100(Ldev/colorcc/Panel;)Landroid/view/View;

    move-result-object v0

    .line 499
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 500
    :cond_0
    iget-object v1, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$1200(Ldev/colorcc/Panel;)[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 501
    iget-object v1, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {v1}, Ldev/colorcc/Panel;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 503
    iget-object v3, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$1200(Ldev/colorcc/Panel;)[I

    move-result-object v3

    aget v3, v3, v2

    if-ge v3, v1, :cond_1

    iget-object p0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1200(Ldev/colorcc/Panel;)[I

    move-result-object p0

    aget p0, p0, v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr p0, v0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v2
.end method

.method public visible()Z
    .locals 1

    .line 507
    iget-object v0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$000(Ldev/colorcc/Panel;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$3;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {v0}, Ldev/colorcc/Panel;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ldev/colorcc/Panel$3;->drawn()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
