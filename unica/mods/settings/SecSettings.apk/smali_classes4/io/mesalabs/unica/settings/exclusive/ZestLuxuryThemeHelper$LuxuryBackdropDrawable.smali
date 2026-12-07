.class public final Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ZestLuxuryThemeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LuxuryBackdropDrawable"
.end annotation


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final botColor:I

.field private final midColor:I

.field private final orb1Color:I

.field private final orb1Paint:Landroid/graphics/Paint;

.field private final orb2Color:I

.field private final orb2Paint:Landroid/graphics/Paint;

.field private final topColor:I


# direct methods
.method public constructor <init>(IIIII)V
    .registers 8

    .line 176
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 172
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    .line 173
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1Paint:Landroid/graphics/Paint;

    .line 174
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2Paint:Landroid/graphics/Paint;

    .line 177
    iput p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->topColor:I

    .line 178
    iput p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->midColor:I

    .line 179
    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->botColor:I

    .line 180
    iput p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1Color:I

    .line 181
    iput p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2Color:I

    .line 182
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 4

    .line 217
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 219
    :cond_b
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 220
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1Paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 221
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2Paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 222
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 226
    const/4 v0, -0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 19

    .line 186
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 187
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 188
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 189
    if-lez v1, :cond_a6

    if-gtz v2, :cond_13

    goto/16 :goto_a6

    .line 191
    :cond_13
    iget-object v3, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    int-to-float v13, v1

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float v7, v13, v4

    int-to-float v14, v2

    iget v4, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->topColor:I

    iget v5, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->midColor:I

    iget v6, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->botColor:I

    filled-new-array {v4, v5, v6}, [I

    move-result-object v9

    const/4 v15, 0x3

    new-array v10, v15, [F

    fill-array-data v10, :array_a8

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v12

    move v8, v14

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 198
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f1eb852    # 0.62f

    mul-float v8, v3, v4

    .line 199
    iget-object v3, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1Paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RadialGradient;

    const v5, 0x3f6147ae    # 0.88f

    mul-float v6, v13, v5

    const v5, 0x3e0f5c29    # 0.14f

    mul-float v7, v14, v5

    iget v5, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1Color:I

    iget v9, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1Color:I

    const v12, 0xffffff

    and-int/2addr v9, v12

    const/high16 v10, 0x10000000

    or-int/2addr v9, v10

    const/4 v11, 0x0

    filled-new-array {v5, v9, v11}, [I

    move-result-object v9

    new-array v10, v15, [F

    fill-array-data v10, :array_b2

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v4

    move v15, v11

    move-object/from16 v11, v16

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 206
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f147ae1    # 0.58f

    mul-float v6, v1, v2

    .line 207
    iget-object v1, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2Paint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    const v3, 0x3df5c28f    # 0.12f

    mul-float v4, v13, v3

    const v3, 0x3f47ae14    # 0.78f

    mul-float v5, v14, v3

    iget v3, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2Color:I

    iget v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2Color:I

    and-int/2addr v0, v12

    const/high16 v7, 0xc000000

    or-int/2addr v0, v7

    filled-new-array {v3, v0, v15}, [I

    move-result-object v7

    const/4 v0, 0x3

    new-array v8, v0, [F

    fill-array-data v8, :array_bc

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 213
    return-void

    .line 189
    :cond_a6
    :goto_a6
    return-void

    nop

    :array_a8
    .array-data 4
        0x0
        0x3ef5c28f    # 0.48f
        0x3f800000    # 1.0f
    .end array-data

    :array_b2
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_bc
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .registers 3

    .line 224
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 225
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
