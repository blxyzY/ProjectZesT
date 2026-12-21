.class final Ldev/flexy/controlcenter/ScreenFit;
.super Ljava/lang/Object;
.source "ScreenFit.java"


# static fields
.field static final ADD_BELOW_GRID:F = 49.0f

.field static final CUTOUT_CLEAR:F = 6.0f

.field static final FRAME_W:F = 393.0f

.field static final GRID_H:F = 652.37f

.field static final GRID_W:F = 318.69f

.field static final PHONE_NEED_ABOVE_NAV:F = 638.2f

.field static final PHONE_NEED_H:F = 678.2f

.field static final SQUARE:F = 0.72f

.field static final SQUARE_SW_DP:F = 520.0f

.field static final TABLET_GRID_FRAC:F = 0.42f

.field static final TABLET_MAX_DP_PER_PT:F = 1.25f

.field static final TABLET_NEED_H:F = 806.0f

.field static final TABLET_RIGHT:F = 14.9f

.field static final TABLET_SW_DP:F = 600.0f

.field static final T_PAGES_DX:F = 27.0f

.field static final T_ROW1:F = 112.2f

.field static final T_STATUS_Y:F = 81.5f

.field static final WIDE_MIN_PT:F = 50.0f


# instance fields
.field columnX:F

.field frameH:F

.field frameW:F

.field frameX:F

.field frameY:F

.field landscape:Z

.field pt:F

.field tablet:Z

.field wide:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    const v0, 0x402fdf3b    # 2.748f

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    .line 114
    const/high16 v0, 0x44870000    # 1080.0f

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    .line 115
    const v0, 0x45124000    # 2340.0f

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameH:F

    return-void
.end method

.method static isTablet(IIF)Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 129
    if-lez p0, :cond_0

    if-lez p1, :cond_0

    const/4 v2, 0x0

    cmpg-float v2, p2, v2

    if-gtz v2, :cond_2

    :cond_0
    move v0, v1

    .line 133
    :cond_1
    :goto_0
    return v0

    .line 130
    :cond_2
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    .line 131
    div-float v3, v2, p2

    .line 132
    const/high16 v4, 0x44160000    # 600.0f

    cmpl-float v4, v3, v4

    if-gez v4, :cond_1

    .line 133
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v4

    const v4, 0x3f3851ec    # 0.72f

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_3

    const/high16 v2, 0x44020000    # 520.0f

    cmpl-float v2, v3, v2

    if-gez v2, :cond_1

    :cond_3
    move v0, v1

    goto :goto_0
.end method

.method private tabletFrame(IIIIFF)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    .line 208
    int-to-float v0, p2

    sub-float/2addr v0, p6

    invoke-static {v3, p3}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    const v1, 0x44498000    # 806.0f

    div-float/2addr v0, v1

    invoke-static {p5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 210
    mul-float v1, p5, v2

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    mul-float v0, p5, v2

    .line 211
    :cond_0
    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    .line 212
    const v1, 0x43c48000    # 393.0f

    mul-float/2addr v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    .line 213
    const/4 v1, 0x0

    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v2, p1, v2

    int-to-float v2, v2

    const v3, 0x416e6666    # 14.9f

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    iget v2, p0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameX:F

    .line 214
    return-void
.end method

.method private under(IIF)Z
    .locals 4

    .prologue
    .line 201
    const v0, 0x41a13333    # 20.15f

    iget v1, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    mul-float/2addr v0, v1

    .line 202
    iget v1, p0, Ldev/flexy/controlcenter/ScreenFit;->frameX:F

    iget v2, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    mul-float/2addr v2, p3

    add-float/2addr v1, v2

    .line 203
    int-to-float v2, p2

    sub-float v3, v1, v0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    int-to-float v2, p1

    add-float/2addr v0, v1

    cmpg-float v0, v2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method fit(IIFIIIII)V
    .locals 7

    .prologue
    .line 146
    if-lez p1, :cond_0

    if-gtz p2, :cond_1

    .line 197
    :cond_0
    :goto_0
    return-void

    .line 147
    :cond_1
    invoke-static {p1, p2, p3}, Ldev/flexy/controlcenter/ScreenFit;->isTablet(IIF)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ScreenFit;->tablet:Z

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ScreenFit;->wide:Z

    .line 149
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 150
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ScreenFit;->tablet:Z

    if-nez v1, :cond_4

    .line 151
    const/4 v1, 0x0

    iput v1, p0, Ldev/flexy/controlcenter/ScreenFit;->frameY:F

    .line 152
    int-to-float v1, p2

    iput v1, p0, Ldev/flexy/controlcenter/ScreenFit;->frameH:F

    .line 153
    if-le p1, p2, :cond_2

    .line 155
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/ScreenFit;->landscape:Z

    .line 156
    int-to-float v0, v0

    const v1, 0x43c48000    # 393.0f

    div-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    .line 157
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameX:F

    .line 158
    int-to-float v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    goto :goto_0

    .line 161
    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ScreenFit;->landscape:Z

    .line 162
    int-to-float v0, p1

    const v1, 0x43c48000    # 393.0f

    div-float v1, v0, v1

    .line 163
    int-to-float v0, p2

    const v2, 0x44298ccd    # 678.2f

    div-float/2addr v0, v2

    const/4 v2, 0x0

    .line 164
    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v2, p2, v2

    int-to-float v2, v2

    const v3, 0x441f8ccd    # 638.2f

    div-float/2addr v2, v3

    .line 163
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 165
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-lez v2, :cond_9

    cmpg-float v2, v0, v1

    if-gez v2, :cond_9

    .line 166
    :goto_1
    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    .line 167
    const v1, 0x43c48000    # 393.0f

    mul-float/2addr v1, v0

    .line 168
    int-to-float v2, p1

    sub-float/2addr v2, v1

    const/high16 v3, 0x3f000000    # 0.5f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_3

    .line 170
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameX:F

    .line 171
    int-to-float v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    goto :goto_0

    .line 173
    :cond_3
    iput v1, p0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    .line 174
    int-to-float v2, p1

    sub-float/2addr v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iput v2, p0, Ldev/flexy/controlcenter/ScreenFit;->frameX:F

    .line 175
    int-to-float v2, p1

    sub-float v1, v2, v1

    div-float/2addr v1, v0

    const/high16 v2, 0x42480000    # 50.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_0

    .line 176
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/ScreenFit;->wide:Z

    .line 177
    const/4 v1, 0x0

    invoke-static {v1, p5}, Ljava/lang/Math;->max(II)I

    move-result v1

    sub-int v1, p1, v1

    int-to-float v1, v1

    const v2, 0x419628f0

    mul-float/2addr v0, v2

    sub-float v0, v1, v0

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->columnX:F

    goto/16 :goto_0

    .line 182
    :cond_4
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/ScreenFit;->landscape:Z

    .line 183
    const v1, 0x3ed70a3d    # 0.42f

    int-to-float v0, v0

    mul-float/2addr v0, v1

    const v1, 0x439f5852    # 318.69f

    div-float v5, v0, v1

    .line 184
    const/4 v0, 0x0

    cmpl-float v0, p3, v0

    if-lez v0, :cond_5

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float/2addr v0, p3

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 187
    :cond_5
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p4

    move v4, p5

    .line 188
    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/ScreenFit;->tabletFrame(IIIIFF)V

    .line 189
    const v0, 0x41b2b853    # 22.340002f

    iget v1, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    mul-float/2addr v0, v1

    .line 190
    if-lez p8, :cond_7

    const v1, 0x424ca3d7    # 51.16f

    invoke-direct {p0, p6, p7, v1}, Ldev/flexy/controlcenter/ScreenFit;->under(IIF)Z

    move-result v1

    if-nez v1, :cond_6

    const v1, 0x43aaeb85    # 341.84f

    .line 191
    invoke-direct {p0, p6, p7, v1}, Ldev/flexy/controlcenter/ScreenFit;->under(IIF)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 192
    :cond_6
    const/4 v1, 0x0

    int-to-float v2, p8

    const/high16 v3, 0x40c00000    # 6.0f

    iget v4, p0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    sub-float v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 194
    :cond_7
    const/4 v0, 0x0

    cmpl-float v0, v6, v0

    if-lez v0, :cond_8

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/ScreenFit;->tabletFrame(IIIIFF)V

    .line 195
    :cond_8
    iput v6, p0, Ldev/flexy/controlcenter/ScreenFit;->frameY:F

    .line 196
    int-to-float v0, p2

    sub-float/2addr v0, v6

    iput v0, p0, Ldev/flexy/controlcenter/ScreenFit;->frameH:F

    goto/16 :goto_0

    :cond_9
    move v0, v1

    goto/16 :goto_1
.end method
