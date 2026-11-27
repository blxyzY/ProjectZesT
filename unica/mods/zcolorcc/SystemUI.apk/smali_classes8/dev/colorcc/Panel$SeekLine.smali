.class final Ldev/colorcc/Panel$SeekLine;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SeekLine"
.end annotation


# instance fields
.field private final bar:Landroid/graphics/RectF;

.field breathing:Z

.field dragging:Z

.field private final fill:Landroid/graphics/Paint;

.field from:F

.field glow:Z

.field private final halo:Landroid/graphics/Paint;

.field private lastFrameMs:J

.field listener:Ldev/colorcc/Slider$Listener;

.field private lit:I

.field name:Ljava/lang/String;

.field private phase:F

.field readout:Landroid/widget/TextView;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field to:F

.field private final track:Landroid/graphics/Paint;

.field private final trail:Landroid/graphics/RectF;

.field unit:Ljava/lang/String;

.field private value:F


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 4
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

    .line 7223
    iput-object p1, p0, Ldev/colorcc/Panel$SeekLine;->this$0:Ldev/colorcc/Panel;

    .line 7224
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 7215
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Ldev/colorcc/Panel$SeekLine;->track:Landroid/graphics/Paint;

    .line 7216
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/colorcc/Panel$SeekLine;->fill:Landroid/graphics/Paint;

    .line 7217
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/colorcc/Panel$SeekLine;->halo:Landroid/graphics/Paint;

    .line 7218
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    .line 7219
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$SeekLine;->trail:Landroid/graphics/RectF;

    const/4 v0, -0x1

    .line 7221
    iput v0, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    .line 7235
    const-string v3, "%"

    iput-object v3, p0, Ldev/colorcc/Panel$SeekLine;->unit:Ljava/lang/String;

    const v3, 0x40ffffff    # 7.9999995f

    .line 7225
    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 7226
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 7227
    new-instance p2, Landroid/graphics/BlurMaskFilter;

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p2, v0, v1}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 p2, 0x0

    .line 7228
    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "playback_position"

    invoke-virtual {p1, v0, p2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$SeekLine;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private follow(Landroid/view/MotionEvent;Z)V
    .locals 2

    .line 7313
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 v0, 0x1

    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$SeekLine;->value:F

    .line 7314
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$SeekLine;->showValue(F)V

    .line 7315
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->invalidate()V

    .line 7316
    iget-object p1, p0, Ldev/colorcc/Panel$SeekLine;->listener:Ldev/colorcc/Slider$Listener;

    if-eqz p1, :cond_0

    iget p0, p0, Ldev/colorcc/Panel$SeekLine;->value:F

    invoke-interface {p1, p0, p2}, Ldev/colorcc/Slider$Listener;->onChange(FZ)V

    :cond_0
    return-void
.end method

.method private showValue(F)V
    .locals 4

    .line 7246
    iget-object v0, p0, Ldev/colorcc/Panel$SeekLine;->readout:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldev/colorcc/Panel$SeekLine;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldev/colorcc/Panel$SeekLine;->from:F

    iget v3, p0, Ldev/colorcc/Panel$SeekLine;->to:F

    sub-float/2addr v3, v2

    mul-float/2addr p1, v3

    add-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object p0, p0, Ldev/colorcc/Panel$SeekLine;->unit:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method light(I)V
    .locals 1

    .line 7250
    iget v0, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    if-ne p1, v0, :cond_0

    return-void

    .line 7251
    :cond_0
    iput p1, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    .line 7252
    iget-object v0, p0, Ldev/colorcc/Panel$SeekLine;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 7253
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 7257
    iget-object v0, p0, Ldev/colorcc/Panel$SeekLine;->this$0:Ldev/colorcc/Panel;

    iget-boolean v1, p0, Ldev/colorcc/Panel$SeekLine;->dragging:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x41000000    # 8.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x40a00000    # 5.0f

    :goto_0
    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    int-to-float v0, v0

    .line 7258
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 7259
    iget-object v3, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    div-float v2, v0, v2

    sub-float v4, v1, v2

    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float v6, v1, v2

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 7260
    iget-object v3, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->track:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 7261
    iget-boolean v3, p0, Ldev/colorcc/Panel$SeekLine;->glow:Z

    .line 7268
    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    if-nez v3, :cond_2

    .line 7262
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v3, p0, Ldev/colorcc/Panel$SeekLine;->value:F

    mul-float/2addr v1, v3

    iput v1, v4, Landroid/graphics/RectF;->right:F

    .line 7263
    iget-object v1, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v1, v0

    if-lez v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget-object p0, p0, Ldev/colorcc/Panel$SeekLine;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void

    :cond_2
    const v3, 0x4019999a    # 2.4f

    mul-float/2addr v3, v0

    .line 7268
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget v6, p0, Ldev/colorcc/Panel$SeekLine;->value:F

    mul-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v4, Landroid/graphics/RectF;->right:F

    .line 7269
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 7270
    iget-wide v5, p0, Ldev/colorcc/Panel$SeekLine;->lastFrameMs:J

    const-wide/16 v8, 0x0

    cmp-long v10, v5, v8

    const v11, 0x3d4ccccd    # 0.05f

    if-nez v10, :cond_3

    move v5, v7

    goto :goto_1

    :cond_3
    sub-long v5, v3, v5

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    invoke-static {v11, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 7271
    :goto_1
    iput-wide v3, p0, Ldev/colorcc/Panel$SeekLine;->lastFrameMs:J

    .line 7272
    iget-boolean v3, p0, Ldev/colorcc/Panel$SeekLine;->breathing:Z

    if-eqz v3, :cond_4

    iget v4, p0, Ldev/colorcc/Panel$SeekLine;->phase:F

    const v6, 0x401851ec    # 2.38f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    const v5, 0x40c90fdb

    rem-float/2addr v4, v5

    iput v4, p0, Ldev/colorcc/Panel$SeekLine;->phase:F

    :cond_4
    if-eqz v3, :cond_5

    .line 7273
    iget v3, p0, Ldev/colorcc/Panel$SeekLine;->phase:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3e19999a    # 0.15f

    mul-float/2addr v3, v4

    add-float/2addr v3, v11

    goto :goto_2

    :cond_5
    move v3, v7

    :goto_2
    const v4, 0x3f4ccccd    # 0.8f

    add-float/2addr v3, v4

    .line 7274
    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->halo:Landroid/graphics/Paint;

    const v5, 0x42e58000    # 114.75f

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v6, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v6

    iget v10, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    invoke-static {v10}, Landroid/graphics/Color;->green(I)I

    move-result v10

    iget v11, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v11

    invoke-static {v5, v6, v10, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 7275
    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->trail:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    iget-object v6, p0, Ldev/colorcc/Panel$SeekLine;->this$0:Ldev/colorcc/Panel;

    const/high16 v10, 0x428c0000    # 70.0f

    invoke-static {v6, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v6, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v7, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget-object v10, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v4, v5, v6, v7, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 7276
    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->trail:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/colorcc/Panel$SeekLine;->halo:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 7278
    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->halo:Landroid/graphics/Paint;

    const v5, 0x43658000    # 229.5f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v5, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    invoke-static {v5}, Landroid/graphics/Color;->red(I)I

    move-result v5

    add-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x2

    iget v6, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    .line 7279
    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v6

    add-int/lit16 v6, v6, 0xff

    div-int/lit8 v6, v6, 0x2

    iget v7, p0, Ldev/colorcc/Panel$SeekLine;->lit:I

    invoke-static {v7}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    add-int/lit16 v7, v7, 0xff

    div-int/lit8 v7, v7, 0x2

    .line 7278
    invoke-static {v3, v5, v6, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 7280
    iget-object v3, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    const v4, 0x3f733333    # 0.95f

    mul-float/2addr v0, v4

    iget-object v4, p0, Ldev/colorcc/Panel$SeekLine;->halo:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 7281
    iget-object v0, p0, Ldev/colorcc/Panel$SeekLine;->bar:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/colorcc/Panel$SeekLine;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 7283
    iget-boolean p1, p0, Ldev/colorcc/Panel$SeekLine;->breathing:Z

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->postInvalidateOnAnimation()V

    return-void

    .line 7284
    :cond_6
    iput-wide v8, p0, Ldev/colorcc/Panel$SeekLine;->lastFrameMs:J

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 7288
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7289
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    return v1

    .line 7304
    :cond_1
    iput-boolean v1, p0, Ldev/colorcc/Panel$SeekLine;->dragging:Z

    .line 7305
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->invalidate()V

    return v2

    .line 7296
    :cond_2
    invoke-direct {p0, p1, v1}, Ldev/colorcc/Panel$SeekLine;->follow(Landroid/view/MotionEvent;Z)V

    return v2

    .line 7299
    :cond_3
    invoke-direct {p0, p1, v2}, Ldev/colorcc/Panel$SeekLine;->follow(Landroid/view/MotionEvent;Z)V

    .line 7300
    iput-boolean v1, p0, Ldev/colorcc/Panel$SeekLine;->dragging:Z

    .line 7301
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->invalidate()V

    return v2

    .line 7291
    :cond_4
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 7292
    iput-boolean v2, p0, Ldev/colorcc/Panel$SeekLine;->dragging:Z

    .line 7293
    invoke-direct {p0, p1, v1}, Ldev/colorcc/Panel$SeekLine;->follow(Landroid/view/MotionEvent;Z)V

    return v2
.end method

.method set(F)V
    .locals 1

    .line 7238
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    .line 7239
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$SeekLine;->showValue(F)V

    .line 7240
    iget v0, p0, Ldev/colorcc/Panel$SeekLine;->value:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 7241
    :cond_0
    iput p1, p0, Ldev/colorcc/Panel$SeekLine;->value:F

    .line 7242
    invoke-virtual {p0}, Ldev/colorcc/Panel$SeekLine;->invalidate()V

    return-void
.end method
