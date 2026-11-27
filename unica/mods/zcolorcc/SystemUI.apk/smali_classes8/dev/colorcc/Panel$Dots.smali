.class final Ldev/colorcc/Panel$Dots;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Dots"
.end annotation


# instance fields
.field private final back:Ldev/colorcc/Glass;

.field private count:I

.field private final paint:Landroid/graphics/Paint;

.field private final pill:Landroid/graphics/RectF;

.field private position:F

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 6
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

    .line 9704
    iput-object p1, p0, Ldev/colorcc/Panel$Dots;->this$0:Ldev/colorcc/Panel;

    .line 9705
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 9697
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/colorcc/Panel$Dots;->paint:Landroid/graphics/Paint;

    .line 9698
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Dots;->pill:Landroid/graphics/RectF;

    .line 9700
    new-instance v0, Ldev/colorcc/Glass;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v1, -0x40800000    # -1.0f

    const v2, 0x1affffff

    const v3, 0x1affffff

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    iput-object v0, p0, Ldev/colorcc/Panel$Dots;->back:Ldev/colorcc/Glass;

    .line 9701
    iput p2, p0, Ldev/colorcc/Panel$Dots;->count:I

    .line 9708
    invoke-virtual {v0, p0}, Ldev/colorcc/Glass;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 9720
    iget v0, p0, Ldev/colorcc/Panel$Dots;->count:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    .line 9721
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Dots;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    int-to-float v0, v0

    .line 9722
    iget-object v1, p0, Ldev/colorcc/Panel$Dots;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    int-to-float v1, v1

    .line 9723
    invoke-virtual {p0}, Ldev/colorcc/Panel$Dots;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 9724
    invoke-virtual {p0}, Ldev/colorcc/Panel$Dots;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget v5, p0, Ldev/colorcc/Panel$Dots;->count:I

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v5, v1

    div-float/2addr v5, v3

    sub-float/2addr v4, v5

    .line 9725
    iget-object v5, p0, Ldev/colorcc/Panel$Dots;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    .line 9726
    iget-object v6, p0, Ldev/colorcc/Panel$Dots;->back:Ldev/colorcc/Glass;

    sub-float v7, v4, v0

    int-to-float v5, v5

    sub-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v8, p0, Ldev/colorcc/Panel$Dots;->count:I

    add-int/lit8 v8, v8, -0x1

    int-to-float v8, v8

    mul-float/2addr v8, v1

    add-float/2addr v8, v4

    add-float/2addr v8, v0

    add-float/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {p0}, Ldev/colorcc/Panel$Dots;->getHeight()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v9, v5, v8}, Ldev/colorcc/Glass;->setBounds(IIII)V

    .line 9727
    iget-object v5, p0, Ldev/colorcc/Panel$Dots;->back:Ldev/colorcc/Glass;

    invoke-virtual {v5, p1}, Ldev/colorcc/Glass;->draw(Landroid/graphics/Canvas;)V

    .line 9728
    iget-object v5, p0, Ldev/colorcc/Panel$Dots;->paint:Landroid/graphics/Paint;

    const v6, 0x66ffffff

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 9729
    :goto_0
    iget v5, p0, Ldev/colorcc/Panel$Dots;->count:I

    if-ge v9, v5, :cond_1

    int-to-float v5, v9

    mul-float/2addr v5, v1

    add-float/2addr v5, v4

    iget-object v6, p0, Ldev/colorcc/Panel$Dots;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v2, v0, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v5, v6

    .line 9730
    iget v7, p0, Ldev/colorcc/Panel$Dots;->position:F

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v7, 0x0

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-int v8, v5

    int-to-float v8, v8

    sub-float/2addr v5, v8

    mul-float/2addr v5, v3

    .line 9733
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    add-float/2addr v3, v8

    mul-float/2addr v3, v1

    add-float/2addr v3, v4

    sub-float/2addr v5, v6

    .line 9734
    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v8, v5

    mul-float/2addr v8, v1

    add-float/2addr v4, v8

    .line 9735
    iget-object v1, p0, Ldev/colorcc/Panel$Dots;->pill:Landroid/graphics/RectF;

    sub-float/2addr v4, v0

    sub-float v5, v2, v0

    add-float/2addr v3, v0

    add-float/2addr v2, v0

    invoke-virtual {v1, v4, v5, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 9736
    iget-object v1, p0, Ldev/colorcc/Panel$Dots;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 9737
    iget-object v1, p0, Ldev/colorcc/Panel$Dots;->pill:Landroid/graphics/RectF;

    iget-object p0, p0, Ldev/colorcc/Panel$Dots;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method set(IF)V
    .locals 2

    .line 9712
    iget v0, p0, Ldev/colorcc/Panel$Dots;->count:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Ldev/colorcc/Panel$Dots;->position:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    return-void

    .line 9713
    :cond_0
    iput p1, p0, Ldev/colorcc/Panel$Dots;->count:I

    .line 9714
    iput p2, p0, Ldev/colorcc/Panel$Dots;->position:F

    .line 9715
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Page "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " of "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Dots;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 9716
    invoke-virtual {p0}, Ldev/colorcc/Panel$Dots;->invalidate()V

    return-void
.end method
