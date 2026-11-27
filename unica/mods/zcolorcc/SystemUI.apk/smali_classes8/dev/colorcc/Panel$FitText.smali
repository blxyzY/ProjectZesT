.class final Ldev/colorcc/Panel$FitText;
.super Landroid/widget/TextView;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FitText"
.end annotation


# static fields
.field private static final SMALLEST:F = 0.78f


# instance fields
.field private largest:F

.field private final probe:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 5807
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5803
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$FitText;->probe:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 8

    .line 5816
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getCompoundPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getCompoundPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 5817
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-eqz v1, :cond_3

    if-lez v0, :cond_3

    iget v1, p0, Ldev/colorcc/Panel$FitText;->largest:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    .line 5818
    iget-object v1, p0, Ldev/colorcc/Panel$FitText;->probe:Landroid/graphics/Paint;

    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    .line 5819
    iget-object v1, p0, Ldev/colorcc/Panel$FitText;->probe:Landroid/graphics/Paint;

    iget v3, p0, Ldev/colorcc/Panel$FitText;->largest:F

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 5820
    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5822
    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getMaxLines()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v5, :cond_0

    new-array v3, v5, [Ljava/lang/String;

    aput-object v1, v3, v4

    goto :goto_0

    :cond_0
    const-string v3, "\\s+"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    :goto_0
    array-length v1, v3

    move v5, v4

    :goto_1
    if-ge v5, v1, :cond_1

    aget-object v6, v3, v5

    .line 5823
    iget-object v7, p0, Ldev/colorcc/Panel$FitText;->probe:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    int-to-float v0, v0

    cmpg-float v1, v2, v0

    .line 5825
    iget v3, p0, Ldev/colorcc/Panel$FitText;->largest:F

    if-gtz v1, :cond_2

    goto :goto_2

    :cond_2
    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v3

    mul-float/2addr v3, v0

    div-float/2addr v3, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 5827
    :goto_2
    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getTextSize()F

    move-result v0

    cmpl-float v0, v3, v0

    if-eqz v0, :cond_3

    invoke-super {p0, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5829
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    return-void
.end method

.method public setTextSize(IF)V
    .locals 0

    .line 5811
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5812
    invoke-virtual {p0}, Ldev/colorcc/Panel$FitText;->getTextSize()F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$FitText;->largest:F

    return-void
.end method
