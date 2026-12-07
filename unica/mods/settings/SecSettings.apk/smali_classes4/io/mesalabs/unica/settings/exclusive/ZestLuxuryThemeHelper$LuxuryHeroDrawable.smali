.class public final Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ZestLuxuryThemeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LuxuryHeroDrawable"
.end annotation


# instance fields
.field private final accent:I

.field private final c0:I

.field private final c1:I

.field private final c2:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private final radius:F

.field private final rect:Landroid/graphics/RectF;

.field private final sheenPaint:Landroid/graphics/Paint;

.field private final strokePaint:Landroid/graphics/Paint;

.field private final strokeWidth:F


# direct methods
.method public constructor <init>(IIIIFF)V
    .registers 9

    .line 237
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 232
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 233
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->sheenPaint:Landroid/graphics/Paint;

    .line 234
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    .line 235
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rect:Landroid/graphics/RectF;

    .line 238
    iput p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->c0:I

    .line 239
    iput p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->c1:I

    .line 240
    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->c2:I

    .line 241
    iput p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->accent:I

    .line 242
    iput p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    .line 243
    iput p6, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokeWidth:F

    .line 244
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 245
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 246
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 282
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 283
    :cond_9
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 284
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 285
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 286
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 290
    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 15

    .line 250
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 251
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    .line 252
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v9, v1

    .line 253
    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-lez v2, :cond_ab

    cmpg-float v1, v9, v1

    if-gtz v1, :cond_18

    goto/16 :goto_ab

    .line 255
    :cond_18
    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokeWidth:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 256
    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rect:Landroid/graphics/RectF;

    iget v3, p1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    iget v4, p1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    add-float/2addr v4, v1

    iget v5, p1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float/2addr v5, v1

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    sub-float/2addr p1, v1

    invoke-virtual {v2, v3, v4, v5, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 258
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->c0:I

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->c1:I

    iget v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->c2:I

    filled-new-array {v1, v2, v3}, [I

    move-result-object v6

    const/4 v11, 0x3

    new-array v7, v11, [F

    fill-array-data v7, :array_ac

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v10

    move v4, v0

    move v5, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 265
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->sheenPaint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const v1, 0x3f59999a    # 0.85f

    mul-float v2, v0, v1

    const v1, 0x3e19999a    # 0.15f

    mul-float v3, v9, v1

    .line 266
    invoke-static {v0, v9}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v4, v1

    const v1, 0x38ffffff

    const v5, 0x12ffffff

    const v10, 0xffffff

    filled-new-array {v1, v5, v10}, [I

    move-result-object v5

    new-array v6, v11, [F

    fill-array-data v6, :array_b6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 265
    invoke-virtual {p1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 272
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->accent:I

    and-int/2addr v1, v10

    const/high16 v2, -0x56000000

    or-int/2addr v1, v2

    const v2, 0x33ffffff

    const v3, -0x77000001

    filled-new-array {v3, v1, v2}, [I

    move-result-object v6

    new-array v7, v11, [F

    fill-array-data v7, :array_c0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v12

    move v4, v0

    move v5, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 278
    return-void

    .line 253
    :cond_ab
    :goto_ab
    return-void

    :array_ac
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_b6
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_c0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .registers 3

    .line 288
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 289
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
