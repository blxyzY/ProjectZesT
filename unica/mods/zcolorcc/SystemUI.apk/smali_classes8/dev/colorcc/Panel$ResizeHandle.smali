.class final Ldev/colorcc/Panel$ResizeHandle;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ResizeHandle"
.end annotation


# instance fields
.field private final line:Landroid/graphics/Paint;

.field private final ring:Landroid/graphics/RectF;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 9123
    iput-object p1, p0, Ldev/colorcc/Panel$ResizeHandle;->this$0:Ldev/colorcc/Panel;

    .line 9124
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 9120
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Ldev/colorcc/Panel$ResizeHandle;->line:Landroid/graphics/Paint;

    .line 9121
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$ResizeHandle;->ring:Landroid/graphics/RectF;

    .line 9125
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p0, 0x40266666    # 2.6f

    .line 9126
    invoke-static {p1, p0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 9127
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 p0, -0x1

    .line 9128
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 9132
    invoke-virtual {p0}, Ldev/colorcc/Panel$ResizeHandle;->getWidth()I

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$ResizeHandle;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 9133
    iget-object v1, p0, Ldev/colorcc/Panel$ResizeHandle;->ring:Landroid/graphics/RectF;

    neg-float v2, v0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 9134
    iget-object v4, p0, Ldev/colorcc/Panel$ResizeHandle;->ring:Landroid/graphics/RectF;

    const/4 v7, 0x0

    iget-object v8, p0, Ldev/colorcc/Panel$ResizeHandle;->line:Landroid/graphics/Paint;

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x42940000    # 74.0f

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method
