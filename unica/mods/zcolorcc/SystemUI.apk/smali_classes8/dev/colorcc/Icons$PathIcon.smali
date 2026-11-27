.class final Ldev/colorcc/Icons$PathIcon;
.super Landroid/graphics/drawable/Drawable;
.source "Icons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Icons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PathIcon"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/graphics/Path;)V
    .locals 2

    .line 152
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 150
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/colorcc/Icons$PathIcon;->paint:Landroid/graphics/Paint;

    .line 153
    iput-object p1, p0, Ldev/colorcc/Icons$PathIcon;->path:Landroid/graphics/Path;

    const/4 p0, -0x1

    .line 154
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 161
    invoke-virtual {p0}, Ldev/colorcc/Icons$PathIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 162
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 163
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 164
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 165
    iget-object v0, p0, Ldev/colorcc/Icons$PathIcon;->path:Landroid/graphics/Path;

    iget-object p0, p0, Ldev/colorcc/Icons$PathIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 166
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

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

.method public setAlpha(I)V
    .locals 1

    .line 174
    iget-object v0, p0, Ldev/colorcc/Icons$PathIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Ldev/colorcc/Icons$PathIcon;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 175
    iget-object v0, p0, Ldev/colorcc/Icons$PathIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Ldev/colorcc/Icons$PathIcon;->invalidateSelf()V

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 170
    iget-object v0, p0, Ldev/colorcc/Icons$PathIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Icons$PathIcon;->invalidateSelf()V

    return-void
.end method
