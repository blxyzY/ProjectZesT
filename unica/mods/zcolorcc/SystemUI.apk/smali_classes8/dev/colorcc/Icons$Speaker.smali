.class final Ldev/colorcc/Icons$Speaker;
.super Landroid/graphics/drawable/Drawable;
.source "Icons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Icons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Speaker"
.end annotation


# instance fields
.field private final arc:Landroid/graphics/RectF;

.field private final body:Landroid/graphics/Path;

.field private color:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 95
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 90
    const-string v0, "M2,9v6h4l5,5V4L6,9H2z"

    invoke-static {v0}, Ldev/colorcc/Icons;->path(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Icons$Speaker;->body:Landroid/graphics/Path;

    .line 91
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    .line 92
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/colorcc/Icons$Speaker;->arc:Landroid/graphics/RectF;

    const/4 v1, -0x1

    .line 93
    iput v1, p0, Ldev/colorcc/Icons$Speaker;->color:I

    const p0, 0x3fe66666    # 1.8f

    .line 96
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 97
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 109
    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 110
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 111
    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 112
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v2, v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 113
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    iget v2, p0, Ldev/colorcc/Icons$Speaker;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 115
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->body:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 116
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 118
    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->getLevel()I

    move-result v1

    int-to-float v1, v1

    const v7, 0x461c4000    # 10000.0f

    div-float/2addr v1, v7

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr v1, v2

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v1, v8, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    cmpl-float v2, v1, v2

    if-lez v2, :cond_0

    .line 120
    iget-object v2, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    iget v3, p0, Ldev/colorcc/Icons$Speaker;->color:I

    ushr-int/lit8 v3, v3, 0x18

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v4, 0x41a80000    # 21.0f

    .line 121
    iget-object v5, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x41a80000    # 21.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 123
    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->getLevel()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v7

    const/high16 v7, 0x40400000    # 3.0f

    mul-float v9, v0, v7

    const/4 v0, 0x0

    move v10, v0

    :goto_0
    const/4 v0, 0x3

    if-ge v10, v0, :cond_1

    int-to-float v0, v10

    cmpl-float v1, v9, v0

    if-lez v1, :cond_1

    .line 126
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    iget v2, p0, Ldev/colorcc/Icons$Speaker;->color:I

    ushr-int/lit8 v2, v2, 0x18

    int-to-float v2, v2

    sub-float v3, v9, v0

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v0, v7

    add-float/2addr v0, v1

    .line 128
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->arc:Landroid/graphics/RectF;

    const/high16 v2, 0x41100000    # 9.0f

    sub-float v3, v2, v0

    const/high16 v4, 0x41400000    # 12.0f

    sub-float v5, v4, v0

    add-float/2addr v2, v0

    add-float/2addr v0, v4

    invoke-virtual {v1, v3, v5, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 129
    iget-object v1, p0, Ldev/colorcc/Icons$Speaker;->arc:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x3de00000    # -40.0f

    const/high16 v3, 0x42a00000    # 80.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 131
    :cond_1
    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 0

    const/16 p0, 0x48

    return p0
.end method

.method public getIntrinsicWidth()I
    .locals 0

    const/16 p0, 0x48

    return p0
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method protected onLevelChange(I)Z
    .locals 0

    .line 104
    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->invalidateSelf()V

    const/4 p0, 0x1

    return p0
.end method

.method public setAlpha(I)V
    .locals 2

    .line 140
    iget v0, p0, Ldev/colorcc/Icons$Speaker;->color:I

    const v1, 0xffffff

    and-int/2addr v0, v1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    iput p1, p0, Ldev/colorcc/Icons$Speaker;->color:I

    .line 141
    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 144
    iget-object v0, p0, Ldev/colorcc/Icons$Speaker;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->invalidateSelf()V

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 135
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    iput p1, p0, Ldev/colorcc/Icons$Speaker;->color:I

    .line 136
    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Icons$Speaker;->invalidateSelf()V

    return-void
.end method
