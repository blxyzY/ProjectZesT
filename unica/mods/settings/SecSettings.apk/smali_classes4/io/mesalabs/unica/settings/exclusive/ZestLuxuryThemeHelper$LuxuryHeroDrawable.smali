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

.field private final end:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private final mid:I

.field private final radius:F

.field private final rf:Landroid/graphics/RectF;

.field private final sheenPaint:Landroid/graphics/Paint;

.field private final start:I

.field private final strokePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(IIIIF)V
    .registers 8

    .line 304
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 299
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 300
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->sheenPaint:Landroid/graphics/Paint;

    .line 301
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    .line 302
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    .line 305
    iput p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->start:I

    .line 306
    iput p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->mid:I

    .line 307
    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->end:I

    .line 308
    iput p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->accent:I

    .line 309
    iput p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    .line 310
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 311
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40200000    # 2.5f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 312
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 316
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 317
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    .line 318
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    .line 319
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_e6

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_19

    goto/16 :goto_e6

    .line 320
    :cond_19
    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const/high16 v5, 0x3fc00000    # 1.5f

    add-float/2addr v4, v5

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    add-float/2addr v6, v5

    iget v7, v0, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    sub-float/2addr v7, v5

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float/2addr v0, v5

    invoke-virtual {v3, v4, v6, v7, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 321
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v7, v3, Landroid/graphics/RectF;->bottom:F

    iget v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->start:I

    iget v8, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->mid:I

    iget v9, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->end:I

    filled-new-array {v3, v8, v9}, [I

    move-result-object v8

    const/4 v3, 0x3

    new-array v9, v3, [F

    fill-array-data v9, :array_e8

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 323
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget-object v5, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 325
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->sheenPaint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v1

    add-float/2addr v4, v3

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v2

    add-float/2addr v5, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3f266666    # 0.65f

    mul-float v6, v1, v2

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->accent:I

    .line 326
    const/16 v2, 0x5f

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->-$$Nest$smwithAlpha(II)I

    move-result v1

    const/4 v2, 0x0

    filled-new-array {v1, v2}, [I

    move-result-object v7

    const/4 v1, 0x2

    new-array v8, v1, [F

    fill-array-data v8, :array_f2

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 325
    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 327
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 329
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    .line 330
    const/4 v1, -0x1

    const/16 v6, 0x5a

    invoke-static {v1, v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->-$$Nest$smwithAlpha(II)I

    move-result v6

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->accent:I

    const/16 v7, 0x6e

    invoke-static {v1, v7}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->-$$Nest$smwithAlpha(II)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 329
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 331
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->rf:Landroid/graphics/RectF;

    iget v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->radius:F

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 332
    return-void

    .line 319
    :cond_e6
    :goto_e6
    return-void

    nop

    :array_e8
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_f2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .registers 2

    .line 336
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 334
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 335
    return-void
.end method
