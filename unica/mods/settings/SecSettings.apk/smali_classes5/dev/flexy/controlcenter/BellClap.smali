.class final Ldev/flexy/controlcenter/BellClap;
.super Ljava/lang/Object;
.source "BellClap.java"


# static fields
.field static final CENTER:F = 0.927f

.field static final CLAP:[F

.field static final GAP:F = 0.844f

.field static final HALF:F = 0.18f

.field static final NUDGE:[F

.field static final SLASHED:F = 0.76f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const/16 v0, 0x53

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Ldev/flexy/controlcenter/BellClap;->CLAP:[F

    .line 38
    const/16 v0, 0x27

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Ldev/flexy/controlcenter/BellClap;->NUDGE:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x40200000    # 2.5f
        0x40c00000    # 6.0f
        0x41180000    # 9.5f
        0x41380000    # 11.5f
        0x41380000    # 11.5f
        0x41080000    # 8.5f
        0x40600000    # 3.5f
        -0x3ffae148    # -2.08f
        -0x3f175c29    # -7.27f
        -0x3ea23d71    # -13.86f
        -0x3e7170a4    # -17.82f
        -0x3e695c29    # -18.83f
        -0x3e7af5c3    # -16.63f
        -0x3ecb0a3d    # -11.31f
        -0x3f5851ec    # -5.24f
        0x3fca3d71    # 1.58f
        0x40d8a3d7    # 6.77f
        0x411dc28f    # 9.86f
        0x4121c28f    # 10.11f
        0x40f8f5c3    # 7.78f
        0x4059999a    # 3.4f
        -0x40466666    # -1.45f
        -0x3f3f0a3d    # -6.03f
        -0x3ee947ae    # -9.42f
        -0x3ecdeb85    # -11.13f
        -0x3edc0000    # -10.25f
        -0x3f0eb852    # -7.54f
        -0x3fb70a3d    # -3.14f
        0x3f9eb852    # 1.24f
        0x40a8f5c3    # 5.28f
        0x4103ae14    # 8.23f
        0x4117ae14    # 9.48f
        0x41163d71    # 9.39f
        0x40ef5c29    # 7.48f
        0x408d70a4    # 4.42f
        0x3f90a3d7    # 1.13f
        -0x3ff66666    # -2.15f
        -0x3f6f5c29    # -4.52f
        -0x3f43d70a    # -5.88f
        -0x3f3c7ae1    # -6.11f
        -0x3f5ccccd    # -5.1f
        -0x3fb47ae1    # -3.18f
        -0x40970a3d    # -0.91f
        0x3fa00000    # 1.25f
        0x404b851f    # 3.18f
        0x4090f5c3    # 4.53f
        0x409fae14    # 4.99f
        0x409fae14    # 4.99f
        0x4089eb85    # 4.31f
        0x404b851f    # 3.18f
        0x3fd9999a    # 1.7f
        0x3eae147b    # 0.34f
        -0x40b5c28f    # -0.79f
        -0x40347ae1    # -1.59f
        -0x4008f5c3    # -1.93f
        -0x4008f5c3    # -1.93f
        -0x40347ae1    # -1.59f
        -0x40970a3d    # -0.91f
        -0x41947ae1    # -0.23f
        0x3f11eb85    # 0.57f
        0x3fa00000    # 1.25f
        0x3fe8f5c3    # 1.82f
        0x400a3d71    # 2.16f
        0x401147ae    # 2.27f
        0x401147ae    # 2.27f
        0x400a3d71    # 2.16f
        0x3fe8f5c3    # 1.82f
        0x3fae147b    # 1.36f
        0x3f828f5c    # 1.02f
        0x3ee66666    # 0.45f
        0x0
        -0x41947ae1    # -0.23f
        -0x40ee147b    # -0.57f
        -0x40ee147b    # -0.57f
        -0x4119999a    # -0.45f
        -0x41947ae1    # -0.23f
        0x0
    .end array-data

    :array_1
    .array-data 4
        -0x80000000
        -0x3fc51eb8    # -2.92f
        -0x3f1e6666    # -7.05f
        -0x3ecfd70a    # -11.01f
        -0x3e9ae148    # -14.32f
        -0x3e7cb852    # -16.41f
        -0x3e780000    # -17.0f
        -0x3e74e148    # -17.39f
        -0x3e7a147b    # -16.74f
        -0x3e8a6666    # -15.35f
        -0x3ea970a4    # -13.41f
        -0x3ecca3d7    # -11.21f
        -0x3ef3d70a    # -8.76f
        -0x3f3e147b    # -6.06f
        -0x3f95c28f    # -3.66f
        -0x40251eb8    # -1.71f
        0x3e800000    # 0.25f
        0x40147ae1    # 2.32f
        0x405eb852    # 3.48f
        0x4090f5c3    # 4.53f
        0x40aeb852    # 5.46f
        0x40b6b852    # 5.71f
        0x40bb851f    # 5.86f
        0x40bc28f6    # 5.88f
        0x40b6147b    # 5.69f
        0x40a8a3d7    # 5.27f
        0x409051ec    # 4.51f
        0x407eb852    # 3.98f
        0x404e147b    # 3.22f
        0x40328f5c    # 2.79f
        0x4008f5c3    # 2.14f
        0x3fdc28f6    # 1.72f
        0x3f970a3d    # 1.18f
        0x3f23d70a    # 0.64f
        0x3ea8f5c3    # 0.33f
        0x3e800000    # 0.25f
        0x3e2e147b    # 0.17f
        -0x430a3d71    # -0.03f
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static nudge(Landroid/graphics/Canvas;FFFFIFFF)V
    .locals 19

    .line 95
    move-object/from16 v6, p0

    move/from16 v2, p1

    move/from16 v0, p4

    move/from16 v1, p7

    const/high16 v3, 0x40000000    # 2.0f

    sub-float v4, p2, v0

    mul-float/2addr v4, v3

    .line 96
    const v3, 0x3f581062    # 0.844f

    mul-float/2addr v3, v4

    add-float v7, v0, v3

    .line 97
    const/high16 v3, 0x40800000    # 4.0f

    move/from16 v5, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v8, v3

    .line 98
    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, v4

    .line 99
    float-to-double v9, v1

    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v9

    .line 100
    sget-object v11, Ldev/flexy/controlcenter/BellClap;->NUDGE:[F

    move/from16 v12, p6

    invoke-static {v11, v12}, Ldev/flexy/controlcenter/BellClap;->tab([FF)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v11

    .line 101
    const v13, 0x3f6d4fdf    # 0.927f

    mul-float/2addr v4, v13

    .line 102
    neg-float v13, v4

    float-to-double v13, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    sub-double v15, v15, v17

    mul-double/2addr v13, v15

    double-to-float v13, v13

    .line 103
    float-to-double v14, v4

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    sub-double/2addr v11, v9

    mul-double/2addr v14, v11

    double-to-float v4, v14

    .line 104
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 106
    neg-float v10, v1

    invoke-virtual {v6, v10, v2, v0}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 107
    invoke-virtual {v6, v13, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 108
    invoke-virtual {v6, v1, v2, v0}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 109
    sub-float v10, v2, v3

    add-float v11, v2, v3

    add-float/2addr v8, v0

    invoke-virtual {v6, v10, v7, v11, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 110
    const v0, 0x3f428f5c    # 0.76f

    cmpl-float v0, p8, v0

    if-ltz v0, :cond_0

    const-string v0, "bell.slash"

    goto :goto_0

    :cond_0
    const-string v0, "bell"

    :goto_0
    move-object v1, v0

    move-object/from16 v0, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 111
    invoke-virtual {v6, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 113
    invoke-virtual {v6, v10, v7, v11, v8}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 114
    return-void
.end method

.method static ring(Landroid/graphics/Canvas;FFFFIFF)V
    .locals 20

    .line 66
    move-object/from16 v6, p0

    move/from16 v7, p1

    move/from16 v8, p4

    move/from16 v9, p7

    const/high16 v0, 0x40000000    # 2.0f

    sub-float v1, p2, v8

    mul-float v10, v1, v0

    .line 67
    const v0, 0x3f581062    # 0.844f

    mul-float/2addr v0, v10

    add-float v11, v8, v0

    .line 68
    const/high16 v0, 0x40800000    # 4.0f

    move/from16 v12, p3

    invoke-static {v10, v12}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v13, v1, v0

    .line 69
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 70
    invoke-virtual {v6, v9, v7, v8}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 71
    sub-float v15, v7, v13

    sub-float v0, v8, v13

    add-float v5, v7, v13

    invoke-virtual {v6, v15, v0, v5, v11}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 72
    const-string v1, "bell"

    move-object/from16 v0, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move v12, v5

    move/from16 v5, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 73
    invoke-virtual {v6, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 75
    float-to-double v0, v9

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 76
    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/BellClap;->tab(F)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 77
    const v4, 0x3f6d4fdf    # 0.927f

    mul-float/2addr v10, v4

    .line 78
    neg-float v4, v10

    float-to-double v4, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v18

    sub-double v16, v16, v18

    mul-double v4, v4, v16

    double-to-float v4, v4

    .line 79
    move v5, v11

    float-to-double v10, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    sub-double/2addr v2, v0

    mul-double/2addr v10, v2

    double-to-float v0, v10

    .line 80
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 81
    invoke-virtual {v6, v4, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 82
    invoke-virtual {v6, v9, v7, v8}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 83
    add-float v0, v8, v13

    invoke-virtual {v6, v15, v5, v12, v0}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 84
    const-string v1, "bell"

    move-object/from16 v0, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 85
    invoke-virtual {v6, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 86
    return-void
.end method

.method private static tab(F)F
    .locals 1

    .line 117
    sget-object v0, Ldev/flexy/controlcenter/BellClap;->CLAP:[F

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/BellClap;->tab([FF)F

    move-result p0

    return p0
.end method

.method private static tab([FF)F
    .locals 3

    .line 121
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0

    .line 122
    :cond_0
    float-to-int v0, p1

    .line 123
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_1

    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    aget p0, p0, p1

    return p0

    .line 124
    :cond_1
    aget v1, p0, v0

    add-int/lit8 v2, v0, 0x1

    aget v2, p0, v2

    aget p0, p0, v0

    sub-float/2addr v2, p0

    int-to-float p0, v0

    sub-float/2addr p1, p0

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    return v1
.end method
