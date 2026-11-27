.class Ldev/colorcc/Panel$Sheet$2;
.super Landroid/view/ViewOutlineProvider;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Sheet;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Sheet;

.field final synthetic val$this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Sheet;Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3528
    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet$2;->val$this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 8

    .line 3530
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-static {v1}, Ldev/colorcc/Panel$Sheet;->access$5800(Ldev/colorcc/Panel$Sheet;)F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-static {v2}, Ldev/colorcc/Panel$Sheet;->access$5900(Ldev/colorcc/Panel$Sheet;)F

    move-result v2

    sub-float/2addr p1, v2

    div-float/2addr p1, v1

    .line 3531
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-static {v2}, Ldev/colorcc/Panel$Sheet;->access$5800(Ldev/colorcc/Panel$Sheet;)F

    move-result v2

    add-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-static {v0}, Ldev/colorcc/Panel$Sheet;->access$5900(Ldev/colorcc/Panel$Sheet;)F

    move-result v0

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget-object p1, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    .line 3532
    invoke-static {p1}, Ldev/colorcc/Panel$Sheet;->access$6000(Ldev/colorcc/Panel$Sheet;)F

    move-result p1

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-static {v0}, Ldev/colorcc/Panel$Sheet;->access$5800(Ldev/colorcc/Panel$Sheet;)F

    move-result v0

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$2;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-static {p0}, Ldev/colorcc/Panel$Sheet;->access$5900(Ldev/colorcc/Panel$Sheet;)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    div-float/2addr p0, v1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    move-object v2, p2

    .line 3531
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
