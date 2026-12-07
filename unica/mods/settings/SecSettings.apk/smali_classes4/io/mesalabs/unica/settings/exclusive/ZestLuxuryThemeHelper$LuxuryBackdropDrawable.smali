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

.field private final bot:I

.field private final mid:I

.field private final orb1:I

.field private final orb2:I

.field private final orbPaint:Landroid/graphics/Paint;

.field private final top:I


# direct methods
.method public constructor <init>(IIIII)V
    .registers 8

    .line 259
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 256
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    .line 257
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orbPaint:Landroid/graphics/Paint;

    .line 260
    iput p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->top:I

    .line 261
    iput p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->mid:I

    .line 262
    iput p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bot:I

    .line 263
    iput p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1:I

    .line 264
    iput p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2:I

    .line 265
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 20

    .line 269
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 270
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    .line 271
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    .line 272
    const/4 v5, 0x0

    cmpg-float v6, v3, v5

    if-lez v6, :cond_be

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_1d

    goto/16 :goto_be

    .line 273
    :cond_1d
    iget-object v13, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    iget v5, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->top:I

    iget v6, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->mid:I

    iget v7, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bot:I

    filled-new-array {v5, v6, v7}, [I

    move-result-object v10

    const/4 v5, 0x3

    new-array v11, v5, [F

    fill-array-data v11, :array_c0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, v14

    move v9, v4

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 275
    iget-object v5, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 277
    iget v2, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1:I

    ushr-int/lit8 v2, v2, 0x18

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-lez v2, :cond_85

    .line 278
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v7, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v7

    .line 279
    iget-object v7, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orbPaint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/RadialGradient;

    const v8, 0x3f59999a    # 0.85f

    mul-float v14, v3, v8

    const v8, 0x3e0f5c29    # 0.14f

    mul-float v13, v4, v8

    iget v8, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb1:I

    filled-new-array {v8, v6}, [I

    move-result-object v12

    new-array v11, v5, [F

    fill-array-data v11, :array_ca

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v8, v15

    move v9, v14

    move v10, v13

    move-object/from16 v17, v11

    move v11, v2

    move v5, v13

    move-object/from16 v13, v17

    move v6, v14

    move-object/from16 v14, v16

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 281
    iget-object v7, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orbPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v5, v2, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 283
    :cond_85
    iget v2, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2:I

    ushr-int/lit8 v2, v2, 0x18

    if-lez v2, :cond_bd

    .line 284
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v5

    .line 285
    iget-object v5, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orbPaint:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v6

    const v6, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v6

    iget v6, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orb2:I

    const/4 v7, 0x0

    filled-new-array {v6, v7}, [I

    move-result-object v10

    const/4 v6, 0x2

    new-array v11, v6, [F

    fill-array-data v11, :array_d2

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v13

    move v7, v3

    move v8, v4

    move v9, v2

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 287
    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;->orbPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 289
    :cond_bd
    return-void

    .line 272
    :cond_be
    :goto_be
    return-void

    nop

    :array_c0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_ca
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_d2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .registers 2

    .line 293
    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 291
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 292
    return-void
.end method
