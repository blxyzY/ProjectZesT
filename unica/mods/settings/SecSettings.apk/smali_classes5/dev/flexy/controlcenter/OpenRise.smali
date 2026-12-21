.class final Ldev/flexy/controlcenter/OpenRise;
.super Ljava/lang/Object;
.source "OpenRise.java"


# static fields
.field static final CLOSE:F = 72.0f

.field static final CLOSE_POW:F = 1.3f

.field static final FOLLOW:F = 0.1f

.field static final FOLLOW_SPREAD:F = 0.04f

.field static final KV:F = 0.266f

.field static final MAX:F = 0.0712f

.field private static final N:I = 0x9

.field static final P0:F = 0.3f

.field static final PULL:F = 120.0f

.field static final PULL_C:F = 1.8f

.field static final RESPONSE:F = 0.48f

.field static final TAU_DOWN:F = 0.03f

.field static final TAU_UP:F = 0.047f

.field static final TAU_V:F = 0.029f

.field static final TOP:F = -24.0f

.field private static final V:[F

.field static final V0:F = 0.0166f

.field private static final X:[F

.field static final ZETA:F = 0.57f

.field private static closing:Z

.field private static lastNs:J

.field private static lastOut:F

.field private static lastProg:F

.field private static lastT:F

.field private static live:Z

.field private static moving:Z

.field private static open:Z

.field private static rows:I

.field private static s:F

.field private static vf:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    const/16 v0, 0x9

    new-array v1, v0, [F

    sput-object v1, Ldev/flexy/controlcenter/OpenRise;->X:[F

    .line 52
    new-array v0, v0, [F

    sput-object v0, Ldev/flexy/controlcenter/OpenRise;->V:[F

    .line 53
    const/4 v0, 0x1

    sput v0, Ldev/flexy/controlcenter/OpenRise;->rows:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dx(Ldev/flexy/controlcenter/CCView;FF)F
    .locals 0

    .line 72
    const/4 p0, 0x0

    return p0
.end method

.method static dy(Ldev/flexy/controlcenter/CCView;FFIF)F
    .locals 2

    .line 87
    const/16 p1, 0x8

    if-gez p3, :cond_0

    .line 88
    goto :goto_0

    .line 90
    :cond_0
    shr-int/lit8 v0, p3, 0x4

    const/4 v1, 0x7

    :try_start_0
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 91
    and-int/lit8 p3, p3, 0xf

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p3, 0x1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Ldev/flexy/controlcenter/OpenRise;->rows:I

    move p1, v0

    .line 93
    :goto_0
    invoke-static {p0, p2, p4}, Ldev/flexy/controlcenter/OpenRise;->step(Ldev/flexy/controlcenter/CCView;FF)V

    .line 94
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    invoke-static {p1, p4}, Ldev/flexy/controlcenter/OpenRise;->out(IF)F

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float/2addr p0, p1

    return p0

    .line 95
    :catchall_0
    move-exception p0

    .line 96
    const/4 p0, 0x0

    return p0
.end method

.method private static frac(I)F
    .locals 2

    .line 101
    const/16 v0, 0x8

    if-ge p0, v0, :cond_1

    sget v0, Ldev/flexy/controlcenter/OpenRise;->rows:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    sget v0, Ldev/flexy/controlcenter/OpenRise;->rows:I

    sub-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    sget v0, Ldev/flexy/controlcenter/OpenRise;->rows:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p0, v0

    return p0

    .line 101
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static lift(F)F
    .locals 4

    .line 106
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 107
    sub-float/2addr v0, p0

    float-to-double v0, v0

    const-wide v2, 0x3ff4ccccc0000000L    # 1.2999999523162842

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    const/high16 v0, -0x3d700000    # -72.0f

    mul-float/2addr p0, v0

    return p0
.end method

.method private static out(IF)F
    .locals 1

    .line 111
    sget-object v0, Ldev/flexy/controlcenter/OpenRise;->X:[F

    aget p0, v0, p0

    sget-boolean v0, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ldev/flexy/controlcenter/OpenRise;->lift(F)F

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-float/2addr p0, p1

    return p0
.end method

.method private static pull(F)F
    .locals 3

    .line 116
    const v0, 0x3e99999a    # 0.3f

    cmpg-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v1, :cond_0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p0, v0

    sub-float/2addr v2, p0

    const/high16 p0, -0x3e400000    # -24.0f

    mul-float/2addr v2, p0

    return v2

    .line 117
    :cond_0
    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    sub-float/2addr p0, v0

    const v0, 0x3f333333    # 0.7f

    div-float/2addr p0, v0

    .line 118
    const v0, 0x3fe66666    # 1.8f

    mul-float/2addr p0, v0

    add-float/2addr p0, v2

    div-float p0, v2, p0

    sub-float/2addr v2, p0

    const/high16 p0, 0x42f00000    # 120.0f

    mul-float/2addr v2, p0

    return v2
.end method

.method private static reset(FFJ)V
    .locals 5

    .line 122
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x9

    const/high16 v3, -0x3e400000    # -24.0f

    const/4 v4, 0x0

    if-ge v1, v2, :cond_0

    .line 123
    sget-object v2, Ldev/flexy/controlcenter/OpenRise;->X:[F

    aput v3, v2, v1

    .line 124
    sget-object v2, Ldev/flexy/controlcenter/OpenRise;->V:[F

    aput v4, v2, v1

    .line 122
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 126
    :cond_0
    cmpl-float v1, p0, v4

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    sput-boolean v1, Ldev/flexy/controlcenter/OpenRise;->live:Z

    .line 127
    sput-boolean v0, Ldev/flexy/controlcenter/OpenRise;->open:Z

    .line 128
    sput-boolean v0, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    .line 129
    sget-boolean v0, Ldev/flexy/controlcenter/OpenRise;->live:Z

    sput-boolean v0, Ldev/flexy/controlcenter/OpenRise;->moving:Z

    .line 130
    sput-wide p2, Ldev/flexy/controlcenter/OpenRise;->lastNs:J

    .line 131
    sput p0, Ldev/flexy/controlcenter/OpenRise;->lastProg:F

    .line 132
    sput p1, Ldev/flexy/controlcenter/OpenRise;->lastT:F

    .line 133
    sput v3, Ldev/flexy/controlcenter/OpenRise;->lastOut:F

    .line 134
    sput v4, Ldev/flexy/controlcenter/OpenRise;->s:F

    .line 135
    sput v4, Ldev/flexy/controlcenter/OpenRise;->vf:F

    .line 136
    return-void
.end method

.method static scale(F)F
    .locals 0

    .line 68
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private static step(Ldev/flexy/controlcenter/CCView;FF)V
    .locals 23

    .line 139
    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 140
    sget-boolean v4, Ldev/flexy/controlcenter/OpenRise;->live:Z

    if-eqz v4, :cond_18

    const/4 v4, 0x0

    cmpg-float v5, v1, v4

    if-lez v5, :cond_18

    const v5, 0x3d4ccccd    # 0.05f

    add-float v6, v0, v5

    sget v7, Ldev/flexy/controlcenter/OpenRise;->lastT:F

    cmpg-float v6, v6, v7

    if-gez v6, :cond_0

    goto/16 :goto_10

    .line 145
    :cond_0
    sget-wide v6, Ldev/flexy/controlcenter/OpenRise;->lastNs:J

    sub-long v6, v2, v6

    long-to-float v6, v6

    const v7, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v6, v7

    .line 146
    const v7, 0x3b83126f    # 0.004f

    cmpg-float v8, v6, v7

    if-gez v8, :cond_1

    return-void

    .line 147
    :cond_1
    sput-wide v2, Ldev/flexy/controlcenter/OpenRise;->lastNs:J

    .line 148
    sput v0, Ldev/flexy/controlcenter/OpenRise;->lastT:F

    .line 149
    const v0, 0x3dcccccd    # 0.1f

    cmpl-float v2, v6, v0

    if-lez v2, :cond_2

    move v6, v0

    .line 150
    :cond_2
    sget-boolean v2, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    .line 151
    sget-boolean v3, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    .line 152
    const v8, 0x3f7fbe77    # 0.999f

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v2, :cond_3

    .line 153
    sput-boolean v10, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    goto :goto_1

    .line 154
    :cond_3
    sget v11, Ldev/flexy/controlcenter/OpenRise;->lastProg:F

    const v12, 0x38d1b717    # 1.0E-4f

    sub-float/2addr v11, v12

    cmpg-float v11, v1, v11

    if-ltz v11, :cond_5

    sget-boolean v11, Ldev/flexy/controlcenter/OpenRise;->open:Z

    if-eqz v11, :cond_4

    cmpg-float v11, v1, v8

    if-gez v11, :cond_4

    sget v11, Ldev/flexy/controlcenter/OpenRise;->lastProg:F

    cmpg-float v11, v1, v11

    if-gtz v11, :cond_4

    goto :goto_0

    .line 156
    :cond_4
    sget v11, Ldev/flexy/controlcenter/OpenRise;->lastProg:F

    add-float/2addr v11, v12

    cmpl-float v11, v1, v11

    if-lez v11, :cond_6

    .line 157
    sput-boolean v10, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    goto :goto_1

    .line 155
    :cond_5
    :goto_0
    sput-boolean v9, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    .line 159
    :cond_6
    :goto_1
    sget-boolean v11, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    const/16 v12, 0x9

    if-eq v11, v3, :cond_8

    .line 161
    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/OpenRise;->lift(F)F

    move-result v3

    .line 162
    move v11, v10

    :goto_2
    if-ge v11, v12, :cond_8

    sget-object v13, Ldev/flexy/controlcenter/OpenRise;->X:[F

    aget v14, v13, v11

    sget-boolean v15, Ldev/flexy/controlcenter/OpenRise;->closing:Z

    if-eqz v15, :cond_7

    neg-float v15, v3

    goto :goto_3

    :cond_7
    move v15, v3

    :goto_3
    add-float/2addr v14, v15

    aput v14, v13, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 164
    :cond_8
    if-eqz v2, :cond_9

    sget-boolean v3, Ldev/flexy/controlcenter/OpenRise;->open:Z

    if-eqz v3, :cond_9

    move v3, v9

    goto :goto_4

    :cond_9
    move v3, v10

    .line 165
    :goto_4
    div-float v7, v6, v7

    float-to-double v13, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v13

    double-to-int v7, v13

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 166
    int-to-float v11, v7

    div-float v11, v6, v11

    .line 167
    nop

    .line 168
    move v14, v9

    move v13, v10

    :goto_5
    const/high16 v15, 0x3f800000    # 1.0f

    if-ge v13, v12, :cond_e

    .line 169
    sget-object v16, Ldev/flexy/controlcenter/OpenRise;->X:[F

    aget v16, v16, v13

    .line 170
    sget-object v17, Ldev/flexy/controlcenter/OpenRise;->V:[F

    aget v17, v17, v13

    .line 174
    if-eqz v2, :cond_b

    .line 175
    if-eqz v3, :cond_a

    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/OpenRise;->lift(F)F

    move-result v18

    goto :goto_6

    :cond_a
    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/OpenRise;->pull(F)F

    move-result v18

    .line 176
    :goto_6
    const v19, 0x3d23d70a    # 0.04f

    invoke-static {v13}, Ldev/flexy/controlcenter/OpenRise;->frac(I)F

    move-result v20

    mul-float v20, v20, v19

    add-float v12, v20, v0

    float-to-double v9, v12

    const-wide v21, 0x401921fb54442d18L    # 6.283185307179586

    div-double v9, v21, v9

    double-to-float v9, v9

    .line 177
    goto :goto_7

    .line 179
    :cond_b
    nop

    .line 180
    nop

    .line 181
    const v9, 0x41517084

    const v15, 0x3f11eb85    # 0.57f

    move/from16 v18, v4

    .line 183
    :goto_7
    const/4 v10, 0x0

    :goto_8
    if-ge v10, v7, :cond_c

    .line 184
    mul-float v12, v9, v9

    sub-float v21, v18, v16

    mul-float v12, v12, v21

    const/high16 v21, 0x40000000    # 2.0f

    mul-float v21, v21, v15

    mul-float v21, v21, v9

    mul-float v21, v21, v17

    sub-float v12, v12, v21

    .line 185
    mul-float/2addr v12, v11

    add-float v17, v17, v12

    .line 186
    mul-float v12, v17, v11

    add-float v16, v16, v12

    .line 183
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 188
    :cond_c
    sub-float v9, v16, v18

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v5

    if-gez v9, :cond_d

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v9, v9, v10

    if-gez v9, :cond_d

    if-nez v2, :cond_d

    .line 189
    nop

    .line 190
    move/from16 v17, v4

    goto :goto_9

    .line 192
    :cond_d
    move/from16 v18, v16

    const/4 v14, 0x0

    .line 194
    :goto_9
    sget-object v9, Ldev/flexy/controlcenter/OpenRise;->X:[F

    aput v18, v9, v13

    .line 195
    sget-object v9, Ldev/flexy/controlcenter/OpenRise;->V:[F

    aput v17, v9, v13

    .line 168
    add-int/lit8 v13, v13, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v12, 0x9

    goto/16 :goto_5

    .line 197
    :cond_e
    if-nez v2, :cond_f

    cmpl-float v3, v1, v8

    if-ltz v3, :cond_f

    const/4 v3, 0x1

    sput-boolean v3, Ldev/flexy/controlcenter/OpenRise;->open:Z

    goto :goto_a

    :cond_f
    const/4 v3, 0x1

    .line 198
    :goto_a
    const v5, 0x3a83126f    # 0.001f

    cmpg-float v7, v1, v5

    if-gtz v7, :cond_10

    const/4 v7, 0x0

    sput-boolean v7, Ldev/flexy/controlcenter/OpenRise;->open:Z

    goto :goto_b

    :cond_10
    const/4 v7, 0x0

    .line 200
    :goto_b
    invoke-static {v7, v1}, Ldev/flexy/controlcenter/OpenRise;->out(IF)F

    move-result v8

    .line 201
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v10

    invoke-static {v0, v10}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v9, v0

    .line 202
    cmpl-float v0, v9, v15

    if-lez v0, :cond_11

    sget v0, Ldev/flexy/controlcenter/OpenRise;->lastOut:F

    sub-float v0, v8, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    div-float/2addr v0, v9

    div-float/2addr v0, v6

    goto :goto_c

    :cond_11
    move v0, v4

    .line 203
    :goto_c
    sput v8, Ldev/flexy/controlcenter/OpenRise;->lastOut:F

    .line 204
    const/high16 v8, 0x41a00000    # 20.0f

    cmpl-float v8, v0, v8

    if-lez v8, :cond_12

    move v0, v4

    .line 205
    :cond_12
    sget v8, Ldev/flexy/controlcenter/OpenRise;->vf:F

    sget v9, Ldev/flexy/controlcenter/OpenRise;->vf:F

    sub-float/2addr v0, v9

    neg-float v6, v6

    const v9, 0x3ced9168    # 0.029f

    div-float v9, v6, v9

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-double v9, v11, v9

    double-to-float v9, v9

    mul-float/2addr v0, v9

    add-float/2addr v8, v0

    sput v8, Ldev/flexy/controlcenter/OpenRise;->vf:F

    .line 206
    sget v0, Ldev/flexy/controlcenter/OpenRise;->vf:F

    const v8, 0x3c87fcb9    # 0.0166f

    sub-float/2addr v0, v8

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v8, 0x3e883127    # 0.266f

    mul-float/2addr v0, v8

    const v8, 0x3d91d14e    # 0.0712f

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 207
    sget v8, Ldev/flexy/controlcenter/OpenRise;->s:F

    cmpl-float v8, v0, v8

    if-lez v8, :cond_13

    const v8, 0x3d408312    # 0.047f

    goto :goto_d

    :cond_13
    const v8, 0x3cf5c28f    # 0.03f

    .line 208
    :goto_d
    sget v9, Ldev/flexy/controlcenter/OpenRise;->s:F

    sget v10, Ldev/flexy/controlcenter/OpenRise;->s:F

    sub-float v10, v0, v10

    div-float/2addr v6, v8

    float-to-double v7, v6

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    sub-double/2addr v11, v6

    double-to-float v6, v11

    mul-float/2addr v10, v6

    add-float/2addr v9, v10

    sput v9, Ldev/flexy/controlcenter/OpenRise;->s:F

    .line 209
    cmpl-float v0, v0, v4

    if-nez v0, :cond_14

    sget v0, Ldev/flexy/controlcenter/OpenRise;->s:F

    const v6, 0x399d4952    # 3.0E-4f

    cmpg-float v0, v0, v6

    if-gez v0, :cond_14

    .line 210
    sput v4, Ldev/flexy/controlcenter/OpenRise;->s:F

    .line 211
    sget v0, Ldev/flexy/controlcenter/OpenRise;->vf:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_14

    sput v4, Ldev/flexy/controlcenter/OpenRise;->vf:F

    .line 213
    :cond_14
    sput v1, Ldev/flexy/controlcenter/OpenRise;->lastProg:F

    .line 214
    if-eqz v14, :cond_16

    sget v0, Ldev/flexy/controlcenter/OpenRise;->s:F

    cmpl-float v0, v0, v4

    if-nez v0, :cond_16

    if-eqz v2, :cond_15

    goto :goto_e

    :cond_15
    const/4 v9, 0x0

    goto :goto_f

    :cond_16
    :goto_e
    move v9, v3

    :goto_f
    sput-boolean v9, Ldev/flexy/controlcenter/OpenRise;->moving:Z

    .line 215
    sget-boolean v0, Ldev/flexy/controlcenter/OpenRise;->moving:Z

    if-eqz v0, :cond_17

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 216
    :cond_17
    return-void

    .line 141
    :cond_18
    :goto_10
    invoke-static {v1, v0, v2, v3}, Ldev/flexy/controlcenter/OpenRise;->reset(FFJ)V

    .line 142
    sget-boolean v0, Ldev/flexy/controlcenter/OpenRise;->live:Z

    if-eqz v0, :cond_19

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 143
    :cond_19
    return-void
.end method

.method static stretch(F)F
    .locals 1

    .line 77
    sget v0, Ldev/flexy/controlcenter/OpenRise;->s:F

    add-float/2addr p0, v0

    return p0
.end method
