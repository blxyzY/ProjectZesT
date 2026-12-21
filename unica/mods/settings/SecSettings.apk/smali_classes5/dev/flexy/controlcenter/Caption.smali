.class final Ldev/flexy/controlcenter/Caption;
.super Ljava/lang/Object;
.source "Caption.java"


# static fields
.field private static final GAP:F = 0.05f

.field private static final HDR_IN:I = 0x5

.field private static final HDR_OUT:I = 0x1

.field private static final HEADER_IN:F = 0.28f

.field private static final HEADER_OUT:F = 0.28f

.field private static final HOLD:F = 1.07f

.field private static final IDLE:I = 0x0

.field private static final SIZE:F = 14.66f

.field private static final TEXT_IN:F = 0.28f

.field private static final TEXT_OUT:F = 0.93f

.field private static final TEXT_SWAP:F = 0.28f

.field private static final TXT_HOLD:I = 0x3

.field private static final TXT_IN:I = 0x2

.field private static final TXT_OUT:I = 0x4

.field private static final WEIGHT:I = 0x1f4

.field private static dur:F

.field private static from:F

.field private static land:Z

.field private static lastDraw:J

.field private static pending:Ljava/lang/String;

.field private static phase:I

.field private static start:J

.field private static text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/Caption;->phase:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method private static advance(J)V
    .locals 12

    .line 98
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_6

    .line 99
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result v2

    .line 100
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I

    if-nez v3, :cond_0

    .line 101
    return-void

    .line 103
    :cond_0
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I

    const v4, 0x4e6e6b28    # 1.0E9f

    const/4 v5, 0x3

    const/high16 v6, 0x3f800000    # 1.0f

    if-ne v3, v5, :cond_2

    .line 104
    sget-wide v2, Ldev/flexy/controlcenter/Caption;->start:J

    sub-long v2, p0, v2

    long-to-float v2, v2

    div-float/2addr v2, v4

    const v3, 0x3f88f5c3    # 1.07f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    .line 105
    return-void

    .line 107
    :cond_1
    sget-wide v2, Ldev/flexy/controlcenter/Caption;->start:J

    const-wide/32 v4, 0x3fc6e7c0

    add-long/2addr v2, v4

    const/4 v4, 0x4

    const v5, 0x3f6e147b    # 0.93f

    invoke-static {v4, v5, v6, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 108
    goto :goto_1

    .line 110
    :cond_2
    cmpg-float v2, v2, v6

    if-gez v2, :cond_3

    .line 111
    return-void

    .line 113
    :cond_3
    sget-wide v2, Ldev/flexy/controlcenter/Caption;->start:J

    sget v7, Ldev/flexy/controlcenter/Caption;->dur:F

    mul-float/2addr v7, v4

    float-to-long v7, v7

    add-long/2addr v2, v7

    .line 114
    sget v4, Ldev/flexy/controlcenter/Caption;->phase:I

    const/4 v7, 0x2

    const/4 v8, 0x5

    const/4 v9, 0x0

    const v10, 0x3e8f5c29    # 0.28f

    const/4 v11, 0x0

    packed-switch v4, :pswitch_data_0

    .line 141
    :pswitch_0
    return-void

    .line 138
    :pswitch_1
    sput v0, Ldev/flexy/controlcenter/Caption;->phase:I

    .line 139
    return-void

    .line 128
    :pswitch_2
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    if-eqz v4, :cond_4

    .line 129
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    sput-object v4, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 130
    sput-object v9, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 131
    invoke-static {v7, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    goto :goto_1

    .line 133
    :cond_4
    sput-object v9, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 134
    invoke-static {v8, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 136
    goto :goto_1

    .line 125
    :pswitch_3
    invoke-static {v5, v11, v6, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 126
    goto :goto_1

    .line 116
    :pswitch_4
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    if-eqz v4, :cond_5

    .line 117
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    sput-object v4, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 118
    sput-object v9, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 119
    const-wide/32 v4, 0x2faf080

    add-long/2addr v2, v4

    invoke-static {v7, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    goto :goto_1

    .line 121
    :cond_5
    invoke-static {v8, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 123
    nop

    .line 98
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 144
    :cond_6
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method static declared-synchronized draw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;[Landroid/graphics/Canvas;F)V
    .locals 12

    const-class v0, Ldev/flexy/controlcenter/Caption;

    monitor-enter v0

    .line 196
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->now()J

    move-result-wide v1

    .line 197
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v3

    sput-boolean v3, Ldev/flexy/controlcenter/Caption;->land:Z

    .line 198
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I

    if-nez v3, :cond_0

    .line 199
    const-wide/16 p0, 0x0

    sput-wide p0, Ldev/flexy/controlcenter/Caption;->lastDraw:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    monitor-exit v0

    return-void

    .line 202
    :cond_0
    :try_start_1
    sput-wide v1, Ldev/flexy/controlcenter/Caption;->lastDraw:J

    .line 203
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->advance(J)V

    .line 204
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_1

    .line 205
    monitor-exit v0

    return-void

    .line 207
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 208
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->textAt(J)F

    move-result v1

    mul-float/2addr v1, p3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result p3

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v3, 0x0

    invoke-static {v3, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    sub-float/2addr v2, p3

    mul-float/2addr v1, v2

    .line 209
    sget-object v4, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 210
    sget-boolean p3, Ldev/flexy/controlcenter/Caption;->land:Z

    if-nez p3, :cond_4

    if-eqz v4, :cond_4

    const p3, 0x3b83126f    # 0.004f

    cmpg-float p3, v1, p3

    if-gez p3, :cond_2

    goto :goto_0

    .line 213
    :cond_2
    if-eqz p2, :cond_3

    array-length p3, p2

    const/16 v2, 0x9

    if-le p3, v2, :cond_3

    aget-object p3, p2, v2

    if-eqz p3, :cond_3

    aget-object p1, p2, v2

    :cond_3
    move-object v3, p1

    .line 214
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p1

    .line 215
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result p2

    .line 216
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result p3

    .line 217
    sub-float v10, p3, p2

    .line 218
    const/4 v2, -0x1

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    .line 219
    const v1, 0x416a8f5c    # 14.66f

    const/16 v2, 0x1f4

    invoke-virtual {p0, v1, v2, v9}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 220
    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 221
    add-float/2addr p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    div-float/2addr v1, p3

    sub-float v5, p2, v1

    .line 223
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->statusRowY()F

    move-result p2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridShift()F

    move-result p3

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    const p3, 0x40a33333    # 5.1f

    mul-float/2addr p1, p3

    add-float v6, p2, p1

    .line 224
    const/16 v8, 0x1f4

    const/4 v11, 0x1

    const v7, 0x416a8f5c    # 14.66f

    move-object v2, p0

    invoke-virtual/range {v2 .. v11}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 228
    goto :goto_1

    .line 211
    :cond_4
    :goto_0
    monitor-exit v0

    return-void

    .line 225
    :catchall_0
    move-exception p0

    .line 226
    :try_start_3
    const-string p1, "caption"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 227
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->reset()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 229
    :goto_1
    monitor-exit v0

    return-void

    .line 195
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static go(IFFJ)V
    .locals 0

    .line 66
    sput p0, Ldev/flexy/controlcenter/Caption;->phase:I

    .line 67
    sput-wide p3, Ldev/flexy/controlcenter/Caption;->start:J

    .line 68
    sput p1, Ldev/flexy/controlcenter/Caption;->dur:F

    .line 69
    sput p2, Ldev/flexy/controlcenter/Caption;->from:F

    .line 70
    return-void
.end method

.method static declared-synchronized header()F
    .locals 9

    const-class v0, Ldev/flexy/controlcenter/Caption;

    monitor-enter v0

    .line 174
    :try_start_0
    sget v1, Ldev/flexy/controlcenter/Caption;->phase:I

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_2

    sget-boolean v1, Ldev/flexy/controlcenter/Caption;->land:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->now()J

    move-result-wide v3

    .line 179
    sget-wide v5, Ldev/flexy/controlcenter/Caption;->lastDraw:J

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-eqz v1, :cond_1

    sget-wide v5, Ldev/flexy/controlcenter/Caption;->lastDraw:J

    sub-long v5, v3, v5

    const-wide/32 v7, 0x17d78400

    cmp-long v1, v5, v7

    if-lez v1, :cond_1

    .line 180
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    monitor-exit v0

    return v2

    .line 183
    :cond_1
    :try_start_1
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Caption;->advance(J)V

    .line 184
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Caption;->headerAt(J)F

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v1

    .line 175
    :cond_2
    :goto_0
    monitor-exit v0

    return v2

    .line 173
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static headerAt(J)F
    .locals 3

    .line 147
    sget v0, Ldev/flexy/controlcenter/Caption;->phase:I

    const/high16 v1, 0x3f800000    # 1.0f

    sparse-switch v0, :sswitch_data_0

    .line 155
    const/4 p0, 0x0

    return p0

    .line 153
    :sswitch_0
    sget v0, Ldev/flexy/controlcenter/Caption;->from:F

    sget v2, Ldev/flexy/controlcenter/Caption;->from:F

    sub-float/2addr v1, v2

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    return v0

    .line 151
    :sswitch_1
    sget v0, Ldev/flexy/controlcenter/Caption;->from:F

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0

    .line 149
    :sswitch_2
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x1 -> :sswitch_1
        0x5 -> :sswitch_0
    .end sparse-switch
.end method

.method private static now()J
    .locals 2

    .line 50
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method private static progress(J)F
    .locals 5

    .line 54
    sget v0, Ldev/flexy/controlcenter/Caption;->dur:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v0, :cond_0

    .line 55
    return v2

    .line 57
    :cond_0
    sget-wide v3, Ldev/flexy/controlcenter/Caption;->start:J

    sub-long/2addr p0, v3

    long-to-float p0, p0

    const p1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr p0, p1

    sget p1, Ldev/flexy/controlcenter/Caption;->dur:F

    div-float/2addr p0, p1

    .line 58
    cmpg-float p1, p0, v1

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    cmpl-float p1, p0, v2

    if-lez p1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move v1, p0

    :goto_0
    return v1
.end method

.method private static reset()V
    .locals 1

    .line 188
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/Caption;->phase:I

    .line 189
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 190
    sput-object v0, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 191
    return-void
.end method

.method static declared-synchronized show(Ljava/lang/String;)V
    .locals 5

    const-class v0, Ldev/flexy/controlcenter/Caption;

    monitor-enter v0

    .line 74
    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 77
    :cond_0
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->now()J

    move-result-wide v1

    .line 78
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->advance(J)V

    .line 79
    sput-object p0, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 80
    sget p0, Ldev/flexy/controlcenter/Caption;->phase:I

    const/4 v3, 0x1

    const v4, 0x3e8f5c29    # 0.28f

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 85
    :pswitch_1
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->headerAt(J)F

    move-result p0

    invoke-static {v3, v4, p0, v1, v2}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 86
    goto :goto_0

    .line 89
    :pswitch_2
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->textAt(J)F

    move-result p0

    const/4 v3, 0x4

    invoke-static {v3, v4, p0, v1, v2}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 90
    goto :goto_0

    .line 82
    :pswitch_3
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {v3, v4, p0, v1, v2}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    nop

    .line 95
    :goto_0
    monitor-exit v0

    return-void

    .line 73
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 75
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static smooth(F)F
    .locals 2

    .line 62
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private static textAt(J)F
    .locals 2

    .line 160
    sget v0, Ldev/flexy/controlcenter/Caption;->phase:I

    const/high16 v1, 0x3f800000    # 1.0f

    packed-switch v0, :pswitch_data_0

    .line 168
    const/4 p0, 0x0

    return p0

    .line 166
    :pswitch_0
    sget v0, Ldev/flexy/controlcenter/Caption;->from:F

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0

    .line 164
    :pswitch_1
    return v1

    .line 162
    :pswitch_2
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
