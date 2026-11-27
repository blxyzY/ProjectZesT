.class final Ldev/colorcc/SideSlide;
.super Ljava/lang/Object;
.source "SideSlide.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/colorcc/SideSlide$Host;,
        Ldev/colorcc/SideSlide$Piece;
    }
.end annotation


# static fields
.field private static final FADE:F = 1.5f

.field private static final FOLLOW:[F

.field private static final HOLD_NS:J = 0x59682f00L

.field static final LEAD_S:F = 0.03f

.field private static final SETTLE:[F

.field private static final SIDE_AT:F = 0.0f

.field private static final TAIL:[F

.field private static final WAIT_NS:J = 0x47868c00L


# instance fields
.field away:Z

.field dir:F

.field private final host:Ldev/colorcc/SideSlide$Host;

.field private introDone:Z

.field private lastFraction:F

.field private lastNs:J

.field private lockSlideLogged:Z

.field private open:Z

.field private page:F

.field private final pieces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/colorcc/SideSlide$Piece;",
            ">;"
        }
    .end annotation
.end field

.field private posted:Z

.field private qsSettledNs:J

.field private qsSideNext:Z

.field private qsWaitUntil:J

.field private qsWanted:Z

.field running:Z

.field private speed:F

.field private tail:F

.field private tailSpeed:F

.field target:F

.field private final xv:[F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x3eae147b    # 0.34f

    const v1, 0x3e19999a    # 0.15f

    .line 51
    invoke-static {v0, v1}, Ldev/colorcc/Logic$Spring;->of(FF)[F

    move-result-object v0

    sput-object v0, Ldev/colorcc/SideSlide;->SETTLE:[F

    const v0, 0x3e75c28f    # 0.24f

    const v2, 0x3eb33333    # 0.35f

    .line 56
    invoke-static {v0, v2}, Ldev/colorcc/Logic$Spring;->of(FF)[F

    move-result-object v0

    sput-object v0, Ldev/colorcc/SideSlide;->TAIL:[F

    const/4 v0, 0x0

    .line 58
    invoke-static {v1, v0}, Ldev/colorcc/Logic$Spring;->of(FF)[F

    move-result-object v0

    sput-object v0, Ldev/colorcc/SideSlide;->FOLLOW:[F

    return-void
.end method

.method constructor <init>(Ldev/colorcc/SideSlide$Host;)V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    const/4 v0, 0x2

    .line 70
    new-array v0, v0, [F

    iput-object v0, p0, Ldev/colorcc/SideSlide;->xv:[F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 72
    iput v0, p0, Ldev/colorcc/SideSlide;->page:F

    .line 75
    iput v0, p0, Ldev/colorcc/SideSlide;->tail:F

    .line 93
    iput v0, p0, Ldev/colorcc/SideSlide;->dir:F

    .line 96
    iput-object p1, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    return-void
.end method

.method static alphaAt(F)F
    .locals 1

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 347
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private build(F)V
    .locals 2

    .line 257
    iget-object v0, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 258
    iget-object v0, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    iget-object v1, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v1}, Ldev/colorcc/SideSlide$Host;->pieces()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 259
    invoke-static {}, Ldev/colorcc/Hook;->isReversed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    iput v0, p0, Ldev/colorcc/SideSlide;->dir:F

    .line 260
    iput p1, p0, Ldev/colorcc/SideSlide;->page:F

    const/4 v0, 0x0

    .line 261
    iput v0, p0, Ldev/colorcc/SideSlide;->speed:F

    .line 262
    iput p1, p0, Ldev/colorcc/SideSlide;->tail:F

    .line 263
    iput v0, p0, Ldev/colorcc/SideSlide;->tailSpeed:F

    .line 264
    iget-object p0, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/colorcc/SideSlide$Piece;

    iput p1, v0, Ldev/colorcc/SideSlide$Piece;->x:F

    goto :goto_1

    :cond_1
    return-void
.end method

.method private post()V
    .locals 1

    .line 127
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->posted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 128
    iput-boolean v0, p0, Ldev/colorcc/SideSlide;->posted:Z

    .line 129
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method private qsBack(J)V
    .locals 0

    .line 231
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->away:Z

    if-eqz p1, :cond_0

    const-string p1, " after landing"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const-string p2, "slide back"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 233
    iput p1, p0, Ldev/colorcc/SideSlide;->target:F

    const-wide/16 p1, 0x0

    .line 234
    iput-wide p1, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    .line 236
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->away:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p1}, Ldev/colorcc/SideSlide$Host;->onSlideIn()V

    :cond_1
    const/4 p1, 0x0

    .line 237
    iput-boolean p1, p0, Ldev/colorcc/SideSlide;->away:Z

    return-void
.end method

.method private qsIn(J)Z
    .locals 4

    .line 209
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->running:Z

    const-wide/16 v0, 0x0

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    .line 210
    iput p2, p0, Ldev/colorcc/SideSlide;->target:F

    .line 211
    iput-wide v0, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    .line 212
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->away:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p1}, Ldev/colorcc/SideSlide$Host;->onSlideIn()V

    .line 213
    :cond_0
    iput-boolean v2, p0, Ldev/colorcc/SideSlide;->away:Z

    return v3

    .line 216
    :cond_1
    iget-object p1, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p1}, Ldev/colorcc/SideSlide$Host;->shown()Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    .line 218
    :cond_2
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->qsSideNext:Z

    if-nez p1, :cond_3

    return v3

    :cond_3
    const/4 p1, 0x0

    .line 219
    invoke-direct {p0, p1}, Ldev/colorcc/SideSlide;->build(F)V

    .line 220
    const-string p1, "slide in"

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 221
    iput p2, p0, Ldev/colorcc/SideSlide;->target:F

    .line 222
    iput-wide v0, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    .line 223
    iput-boolean v2, p0, Ldev/colorcc/SideSlide;->away:Z

    .line 224
    iput-boolean v3, p0, Ldev/colorcc/SideSlide;->running:Z

    .line 225
    iget-object p1, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p1}, Ldev/colorcc/SideSlide$Host;->onSlideIn()V

    .line 226
    iget-object p0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p0}, Ldev/colorcc/SideSlide$Host;->apply()V

    return v3
.end method

.method private qsOut(J)V
    .locals 2

    const-wide/16 p1, 0x0

    .line 241
    iput-wide p1, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    .line 242
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-eqz v0, :cond_0

    const-string v0, " while running"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v0}, Ldev/colorcc/SideSlide$Host;->visible()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    const-string v0, " skipped, panel not showing"

    :goto_0
    const-string v1, "slide out"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 243
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 244
    iput v1, p0, Ldev/colorcc/SideSlide;->target:F

    .line 245
    iput-wide p1, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    return-void

    .line 248
    :cond_2
    iget-object v0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v0}, Ldev/colorcc/SideSlide$Host;->visible()Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    const/high16 v0, 0x3f800000    # 1.0f

    .line 249
    invoke-direct {p0, v0}, Ldev/colorcc/SideSlide;->build(F)V

    .line 250
    iput v1, p0, Ldev/colorcc/SideSlide;->target:F

    .line 251
    iput-wide p1, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    const/4 p1, 0x0

    .line 252
    iput-boolean p1, p0, Ldev/colorcc/SideSlide;->away:Z

    const/4 p1, 0x1

    .line 253
    iput-boolean p1, p0, Ldev/colorcc/SideSlide;->running:Z

    return-void
.end method

.method private step(JF)Z
    .locals 10

    .line 290
    iget v0, p0, Ldev/colorcc/SideSlide;->target:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v0}, Ldev/colorcc/SideSlide$Host;->drawn()Z

    move-result v0

    if-nez v0, :cond_2

    .line 293
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->away:Z

    if-nez p1, :cond_1

    .line 295
    iget p1, p0, Ldev/colorcc/SideSlide;->page:F

    const p2, 0x3dcccccd    # 0.1f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "slide out cut at "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Ldev/colorcc/SideSlide;->page:F

    const/high16 p3, 0x42c80000    # 100.0f

    mul-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "%: Samsung hid its page"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 296
    :cond_0
    iget-object p0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p0}, Ldev/colorcc/SideSlide$Host;->onAway()V

    :cond_1
    return v1

    .line 301
    :cond_2
    invoke-static {}, Ldev/colorcc/PageSwipe;->following()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 302
    invoke-static {}, Ldev/colorcc/PageSwipe;->shown()F

    move-result v2

    goto :goto_0

    :cond_3
    iget v2, p0, Ldev/colorcc/SideSlide;->target:F

    :goto_0
    if-eqz v0, :cond_4

    .line 303
    sget-object v0, Ldev/colorcc/SideSlide;->FOLLOW:[F

    goto :goto_1

    :cond_4
    sget-object v0, Ldev/colorcc/SideSlide;->SETTLE:[F

    .line 304
    :goto_1
    iget-object v3, p0, Ldev/colorcc/SideSlide;->xv:[F

    iget v4, p0, Ldev/colorcc/SideSlide;->page:F

    aput v4, v3, v1

    .line 305
    iget v4, p0, Ldev/colorcc/SideSlide;->speed:F

    const/4 v5, 0x1

    aput v4, v3, v5

    .line 306
    aget v4, v0, v1

    aget v0, v0, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v0, v6

    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v0, v7

    invoke-static {v3, v2, v4, v0, p3}, Ldev/colorcc/SpringStep;->step([FFFFF)V

    .line 307
    iget-object v0, p0, Ldev/colorcc/SideSlide;->xv:[F

    aget v3, v0, v1

    iput v3, p0, Ldev/colorcc/SideSlide;->page:F

    .line 308
    aget v4, v0, v5

    iput v4, p0, Ldev/colorcc/SideSlide;->speed:F

    .line 309
    iget v4, p0, Ldev/colorcc/SideSlide;->tail:F

    aput v4, v0, v1

    .line 310
    iget v4, p0, Ldev/colorcc/SideSlide;->tailSpeed:F

    aput v4, v0, v5

    .line 311
    sget-object v4, Ldev/colorcc/SideSlide;->TAIL:[F

    aget v7, v4, v1

    aget v4, v4, v5

    mul-float/2addr v4, v6

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float/2addr v4, v6

    invoke-static {v0, v3, v7, v4, p3}, Ldev/colorcc/SpringStep;->step([FFFFF)V

    .line 312
    iget-object p3, p0, Ldev/colorcc/SideSlide;->xv:[F

    aget v0, p3, v1

    iput v0, p0, Ldev/colorcc/SideSlide;->tail:F

    .line 313
    aget p3, p3, v5

    iput p3, p0, Ldev/colorcc/SideSlide;->tailSpeed:F

    .line 314
    iget p3, p0, Ldev/colorcc/SideSlide;->page:F

    sub-float/2addr v2, p3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const v0, 0x3a83126f    # 0.001f

    cmpl-float p3, p3, v0

    if-gtz p3, :cond_6

    iget p3, p0, Ldev/colorcc/SideSlide;->speed:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float p3, p3, v2

    if-gtz p3, :cond_6

    iget p3, p0, Ldev/colorcc/SideSlide;->page:F

    iget v3, p0, Ldev/colorcc/SideSlide;->tail:F

    sub-float/2addr p3, v3

    .line 315
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p3, p3, v0

    if-gtz p3, :cond_6

    iget p3, p0, Ldev/colorcc/SideSlide;->tailSpeed:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p3, p3, v2

    if-lez p3, :cond_5

    goto :goto_2

    :cond_5
    move p3, v1

    goto :goto_3

    :cond_6
    :goto_2
    move p3, v5

    .line 316
    :goto_3
    iget-object v0, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/colorcc/SideSlide$Piece;

    iget v3, p0, Ldev/colorcc/SideSlide;->page:F

    iput v3, v2, Ldev/colorcc/SideSlide$Piece;->x:F

    goto :goto_4

    .line 317
    :cond_7
    iget-object v0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v0}, Ldev/colorcc/SideSlide$Host;->apply()V

    if-eqz p3, :cond_8

    return v5

    .line 319
    :cond_8
    iget p3, p0, Ldev/colorcc/SideSlide;->target:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p3, p3, v0

    if-nez p3, :cond_9

    return v1

    .line 320
    :cond_9
    iget-wide v2, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    const-wide/16 v6, 0x0

    cmp-long p3, v2, v6

    if-nez p3, :cond_a

    .line 321
    iput-wide p1, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    .line 322
    iput-boolean v5, p0, Ldev/colorcc/SideSlide;->away:Z

    .line 323
    iget-object p3, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p3}, Ldev/colorcc/SideSlide$Host;->onAway()V

    .line 325
    :cond_a
    iget-wide v2, p0, Ldev/colorcc/SideSlide;->qsSettledNs:J

    sub-long/2addr p1, v2

    const-wide/32 v2, 0x59682f00

    cmp-long p0, p1, v2

    if-gez p0, :cond_b

    return v5

    :cond_b
    return v1
.end method

.method private track(J)V
    .locals 12

    .line 152
    const-string v0, "currentState"

    invoke-static {v0}, Ldev/colorcc/Hook;->splitField(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    if-eqz v4, :cond_1

    .line 154
    invoke-static {}, Ldev/colorcc/Hook;->slideDirection()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    if-eqz v4, :cond_2

    .line 157
    iget-object v6, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v6}, Ldev/colorcc/SideSlide$Host;->locked()Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, v2

    goto :goto_2

    :cond_2
    move v6, v1

    :goto_2
    if-eqz v4, :cond_4

    if-eqz v6, :cond_3

    .line 158
    invoke-static {}, Ldev/colorcc/PageSwipe;->following()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_3

    :cond_3
    const-string v7, "DOWN"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    :goto_3
    move v7, v2

    goto :goto_4

    :cond_4
    move v7, v1

    :goto_4
    if-eqz v6, :cond_5

    .line 159
    iget-boolean v6, p0, Ldev/colorcc/SideSlide;->lockSlideLogged:Z

    if-nez v6, :cond_5

    .line 160
    iput-boolean v2, p0, Ldev/colorcc/SideSlide;->lockSlideLogged:Z

    .line 161
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "lock screen slide: direction "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", sideways reports "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_5
    if-nez v4, :cond_6

    .line 163
    iput-boolean v1, p0, Ldev/colorcc/SideSlide;->lockSlideLogged:Z

    :cond_6
    const/high16 v5, 0x3f000000    # 0.5f

    if-ne v0, v3, :cond_9

    if-eqz v7, :cond_7

    const/4 v3, 0x0

    goto :goto_5

    :cond_7
    move v3, v5

    .line 167
    :goto_5
    invoke-static {v3}, Ldev/colorcc/Hook;->splitHeading(F)I

    move-result v3

    if-eqz v3, :cond_8

    if-ne v3, v2, :cond_9

    :cond_8
    move v0, v3

    :cond_9
    const/4 v3, 0x3

    if-ltz v0, :cond_c

    if-eqz v0, :cond_b

    if-ne v0, v3, :cond_a

    goto :goto_6

    :cond_a
    move v6, v1

    goto :goto_7

    :cond_b
    :goto_6
    move v6, v2

    goto :goto_7

    .line 168
    :cond_c
    invoke-static {}, Ldev/colorcc/Hook;->isControlsPageState()Z

    move-result v6

    :goto_7
    if-eq v0, v2, :cond_e

    if-ne v0, v3, :cond_d

    goto :goto_8

    :cond_d
    move v3, v1

    goto :goto_9

    :cond_e
    :goto_8
    move v3, v2

    :goto_9
    if-nez v4, :cond_f

    if-ltz v0, :cond_f

    .line 173
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->introDone:Z

    if-eqz v0, :cond_f

    iget v0, p0, Ldev/colorcc/SideSlide;->lastFraction:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_f

    move v0, v2

    goto :goto_a

    :cond_f
    move v0, v1

    :goto_a
    if-nez v7, :cond_11

    if-eqz v0, :cond_10

    .line 177
    iget-object v0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {v0}, Ldev/colorcc/SideSlide$Host;->locked()Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_b

    :cond_10
    move v0, v1

    goto :goto_c

    :cond_11
    :goto_b
    move v0, v2

    .line 178
    :goto_c
    iget-boolean v5, p0, Ldev/colorcc/SideSlide;->qsWanted:Z

    const-wide/16 v8, 0x0

    if-eq v6, v5, :cond_1a

    .line 179
    iput-boolean v6, p0, Ldev/colorcc/SideSlide;->qsWanted:Z

    if-nez v6, :cond_14

    if-nez v0, :cond_13

    .line 183
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-eqz v0, :cond_12

    goto :goto_d

    .line 186
    :cond_12
    iput-wide v8, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    goto :goto_f

    .line 184
    :cond_13
    :goto_d
    invoke-direct {p0, p1, p2}, Ldev/colorcc/SideSlide;->qsOut(J)V

    goto :goto_f

    :cond_14
    const-wide/32 v10, 0x47868c00

    if-eqz v0, :cond_16

    .line 188
    iget-boolean v5, p0, Ldev/colorcc/SideSlide;->introDone:Z

    if-eqz v5, :cond_16

    .line 189
    iput-boolean v2, p0, Ldev/colorcc/SideSlide;->qsSideNext:Z

    .line 190
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-eqz v0, :cond_15

    invoke-direct {p0, p1, p2}, Ldev/colorcc/SideSlide;->qsBack(J)V

    goto :goto_f

    :cond_15
    add-long/2addr v10, p1

    .line 191
    iput-wide v10, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    goto :goto_f

    :cond_16
    if-eqz v7, :cond_17

    .line 192
    iget-boolean v5, p0, Ldev/colorcc/SideSlide;->introDone:Z

    if-eqz v5, :cond_17

    .line 193
    iput-wide v8, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    goto :goto_f

    :cond_17
    if-eqz v4, :cond_18

    .line 195
    const-string v4, ", sliding down"

    goto :goto_e

    :cond_18
    const-string v4, ""

    :goto_e
    const-string v5, "page change without a slide"

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    if-nez v0, :cond_19

    .line 196
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Ldev/colorcc/SideSlide;->stop()V

    .line 197
    :cond_19
    iput-boolean v1, p0, Ldev/colorcc/SideSlide;->qsSideNext:Z

    add-long/2addr v10, p1

    .line 198
    iput-wide v10, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    :cond_1a
    :goto_f
    if-nez v6, :cond_1b

    if-eqz v3, :cond_1c

    .line 201
    :cond_1b
    iget-wide v0, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    cmp-long v0, v0, v8

    if-nez v0, :cond_1c

    iput-boolean v2, p0, Ldev/colorcc/SideSlide;->introDone:Z

    .line 202
    :cond_1c
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->qsWanted:Z

    if-eqz v0, :cond_1f

    iget-wide v0, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    cmp-long v0, v0, v8

    if-eqz v0, :cond_1f

    invoke-direct {p0, p1, p2}, Ldev/colorcc/SideSlide;->qsIn(J)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-wide v0, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_1f

    .line 203
    :cond_1d
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->qsSideNext:Z

    if-eqz v0, :cond_1e

    iget-wide v0, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    cmp-long p1, p1, v0

    if-lez p1, :cond_1e

    const-string p1, "slide in skipped, page never shown"

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 204
    :cond_1e
    iput-wide v8, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    :cond_1f
    return-void
.end method


# virtual methods
.method adopt(Ldev/colorcc/SideSlide$Piece;)V
    .locals 1

    .line 269
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 270
    :cond_0
    iget v0, p0, Ldev/colorcc/SideSlide;->page:F

    iput v0, p1, Ldev/colorcc/SideSlide$Piece;->x:F

    .line 271
    iget-object p0, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public doFrame(J)V
    .locals 2

    const/4 v0, 0x0

    .line 133
    iput-boolean v0, p0, Ldev/colorcc/SideSlide;->posted:Z

    .line 137
    :try_start_0
    iget-wide v0, p0, Ldev/colorcc/SideSlide;->lastNs:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3d088889

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 138
    iput-wide p1, p0, Ldev/colorcc/SideSlide;->lastNs:J

    .line 139
    iget-boolean v1, p0, Ldev/colorcc/SideSlide;->open:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/SideSlide;->track(J)V

    .line 140
    :cond_0
    iget-boolean v1, p0, Ldev/colorcc/SideSlide;->running:Z

    if-eqz v1, :cond_1

    invoke-direct {p0, p1, p2, v0}, Ldev/colorcc/SideSlide;->step(JF)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ldev/colorcc/SideSlide;->stop()V

    .line 141
    :cond_1
    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->open:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, Ldev/colorcc/SideSlide;->running:Z

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_0
    invoke-direct {p0}, Ldev/colorcc/SideSlide;->post()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 143
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "side slide stopped: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Ldev/colorcc/SideSlide;->stop()V

    return-void
.end method

.method onExpansion(F)V
    .locals 5

    .line 101
    iget v0, p0, Ldev/colorcc/SideSlide;->lastFraction:F

    .line 102
    iput p1, p0, Ldev/colorcc/SideSlide;->lastFraction:F

    const/4 v1, 0x0

    cmpg-float p1, p1, v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-gtz p1, :cond_0

    cmpl-float p1, v0, v1

    if-lez p1, :cond_1

    .line 105
    iput-boolean v4, p0, Ldev/colorcc/SideSlide;->open:Z

    .line 106
    iput-wide v2, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    .line 107
    invoke-virtual {p0}, Ldev/colorcc/SideSlide;->stop()V

    return-void

    :cond_0
    cmpl-float p1, v0, v1

    if-lez p1, :cond_2

    :cond_1
    return-void

    .line 112
    :cond_2
    invoke-virtual {p0}, Ldev/colorcc/SideSlide;->stop()V

    const/4 p1, 0x1

    .line 113
    iput-boolean p1, p0, Ldev/colorcc/SideSlide;->open:Z

    .line 114
    iput-boolean v4, p0, Ldev/colorcc/SideSlide;->introDone:Z

    .line 115
    iput-boolean v4, p0, Ldev/colorcc/SideSlide;->qsWanted:Z

    .line 116
    iput-wide v2, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    .line 117
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/colorcc/SideSlide;->lastNs:J

    .line 118
    invoke-direct {p0}, Ldev/colorcc/SideSlide;->post()V

    return-void
.end method

.method page()F
    .locals 0

    .line 276
    iget p0, p0, Ldev/colorcc/SideSlide;->page:F

    return p0
.end method

.method sideAt(FI)F
    .locals 0

    int-to-float p2, p2

    .line 343
    iget p0, p0, Ldev/colorcc/SideSlide;->dir:F

    mul-float/2addr p2, p0

    const/high16 p0, 0x3f800000    # 1.0f

    sub-float/2addr p0, p1

    mul-float/2addr p2, p0

    return p2
.end method

.method speed()F
    .locals 0

    .line 281
    iget p0, p0, Ldev/colorcc/SideSlide;->speed:F

    return p0
.end method

.method stop()V
    .locals 4

    .line 329
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    const/4 v1, 0x0

    .line 330
    iput-boolean v1, p0, Ldev/colorcc/SideSlide;->running:Z

    .line 331
    iput-boolean v1, p0, Ldev/colorcc/SideSlide;->away:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 332
    iput v1, p0, Ldev/colorcc/SideSlide;->page:F

    const/4 v2, 0x0

    .line 333
    iput v2, p0, Ldev/colorcc/SideSlide;->speed:F

    .line 334
    iput v1, p0, Ldev/colorcc/SideSlide;->tail:F

    .line 335
    iput v2, p0, Ldev/colorcc/SideSlide;->tailSpeed:F

    .line 336
    iget-object v2, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/colorcc/SideSlide$Piece;

    iput v1, v3, Ldev/colorcc/SideSlide$Piece;->x:F

    goto :goto_0

    .line 337
    :cond_0
    iget-object v1, p0, Ldev/colorcc/SideSlide;->pieces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-eqz v0, :cond_1

    .line 338
    iget-object p0, p0, Ldev/colorcc/SideSlide;->host:Ldev/colorcc/SideSlide$Host;

    invoke-interface {p0}, Ldev/colorcc/SideSlide$Host;->apply()V

    :cond_1
    return-void
.end method

.method tail()F
    .locals 0

    .line 286
    iget p0, p0, Ldev/colorcc/SideSlide;->tail:F

    return p0
.end method

.method waitingToSlideIn()Z
    .locals 4

    .line 123
    iget-boolean v0, p0, Ldev/colorcc/SideSlide;->running:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Ldev/colorcc/SideSlide;->qsWaitUntil:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Ldev/colorcc/SideSlide;->qsSideNext:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
