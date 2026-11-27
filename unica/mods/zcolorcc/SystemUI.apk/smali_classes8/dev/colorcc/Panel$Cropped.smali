.class final Ldev/colorcc/Panel$Cropped;
.super Landroid/graphics/drawable/Drawable;
.source "Panel.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cropped"
.end annotation


# instance fields
.field private final box:[I

.field private final inner:Landroid/graphics/drawable/Drawable;

.field private final size:I

.field private tint:I


# direct methods
.method constructor <init>(Landroid/graphics/drawable/Drawable;[II)V
    .locals 1

    .line 5845
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, -0x1

    .line 5843
    iput v0, p0, Ldev/colorcc/Panel$Cropped;->tint:I

    .line 5846
    iput-object p1, p0, Ldev/colorcc/Panel$Cropped;->inner:Landroid/graphics/drawable/Drawable;

    .line 5847
    iput-object p2, p0, Ldev/colorcc/Panel$Cropped;->box:[I

    .line 5848
    iput p3, p0, Ldev/colorcc/Panel$Cropped;->size:I

    const/4 p2, 0x0

    .line 5849
    invoke-virtual {p1, p2, p2, p3, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 5850
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 5857
    invoke-virtual {p0}, Ldev/colorcc/Panel$Cropped;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 5858
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Ldev/colorcc/Panel$Cropped;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Ldev/colorcc/Panel$Cropped;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 5860
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget-object v4, p0, Ldev/colorcc/Panel$Cropped;->box:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-float v4, v4

    mul-float/2addr v4, v1

    sub-float v7, v3, v4

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget-object v4, p0, Ldev/colorcc/Panel$Cropped;->box:[I

    const/4 v12, 0x1

    aget v4, v4, v12

    int-to-float v4, v4

    mul-float/2addr v4, v2

    sub-float v8, v3, v4

    .line 5861
    iget v3, p0, Ldev/colorcc/Panel$Cropped;->size:I

    int-to-float v4, v3

    mul-float/2addr v4, v1

    add-float v9, v7, v4

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float v10, v8, v3

    const/4 v11, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    .line 5862
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 5863
    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {v6, v4, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 5864
    invoke-virtual {v6, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 5865
    iget-object v0, p0, Ldev/colorcc/Panel$Cropped;->box:[I

    aget v1, v0, v5

    neg-int v1, v1

    int-to-float v1, v1

    aget v0, v0, v12

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v6, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 5866
    iget-object v0, p0, Ldev/colorcc/Panel$Cropped;->inner:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 5867
    invoke-virtual {v6, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 5870
    iget p0, p0, Ldev/colorcc/Panel$Cropped;->tint:I

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v6, p0, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 5871
    invoke-virtual {v6, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 2

    .line 5854
    iget-object p0, p0, Ldev/colorcc/Panel$Cropped;->box:[I

    const/4 v0, 0x3

    aget v0, p0, v0

    const/4 v1, 0x1

    aget p0, p0, v1

    sub-int/2addr v0, p0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 2

    .line 5853
    iget-object p0, p0, Ldev/colorcc/Panel$Cropped;->box:[I

    const/4 v0, 0x2

    aget v0, p0, v0

    const/4 v1, 0x0

    aget p0, p0, v1

    sub-int/2addr v0, p0

    return v0
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 5882
    invoke-virtual {p0}, Ldev/colorcc/Panel$Cropped;->invalidateSelf()V

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 5883
    invoke-virtual {p0, p2, p3, p4}, Ldev/colorcc/Panel$Cropped;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 5879
    iget-object p0, p0, Ldev/colorcc/Panel$Cropped;->inner:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 5880
    iget-object p0, p0, Ldev/colorcc/Panel$Cropped;->inner:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    .line 5875
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    :goto_0
    iput p1, p0, Ldev/colorcc/Panel$Cropped;->tint:I

    .line 5876
    invoke-virtual {p0}, Ldev/colorcc/Panel$Cropped;->invalidateSelf()V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 5884
    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$Cropped;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method
