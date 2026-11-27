.class final Ldev/colorcc/RingerGlyph;
.super Landroid/view/View;
.source "RingerGlyph.java"


# static fields
.field private static final BELL_PIVOT_Y:F = 3.0f

.field private static final BUZZ_KICK:F = 80.0f

.field private static final BUZZ_REACH:F = 1.6f

.field static final SILENT:I = 0x2

.field private static final SILENT_KICK_DEGREES:F = 300.0f

.field static final SOUND:I = 0x0

.field private static final SWING_KICK_DEGREES:F = 620.0f

.field static final VIBRATE:I = 0x1


# instance fields
.field private color:I

.field private final detail:Landroid/graphics/Path;

.field private final kind:I

.field private final main:Landroid/graphics/Path;

.field private final outer:Landroid/graphics/Path;

.field private final paint:Landroid/graphics/Paint;

.field private final size:F

.field private final slash:Ldev/colorcc/Motion$Value;

.field private final slashPaint:Landroid/graphics/Paint;

.field private final swing:Ldev/colorcc/Motion$Value;


# direct methods
.method constructor <init>(Landroid/content/Context;Ldev/colorcc/Motion;IF)V
    .locals 3

    .line 35
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    .line 26
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/colorcc/RingerGlyph;->slashPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    .line 32
    iput v2, p0, Ldev/colorcc/RingerGlyph;->color:I

    .line 36
    iput p3, p0, Ldev/colorcc/RingerGlyph;->kind:I

    .line 37
    iput p4, p0, Ldev/colorcc/RingerGlyph;->size:F

    .line 38
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 39
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 41
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-ne p3, v0, :cond_0

    .line 43
    const-string p1, "M16.5,3h-9C6.67,3 6,3.67 6,4.5v15c0,0.83 0.67,1.5 1.5,1.5h9c0.83,0 1.5,-0.67 1.5,-1.5v-15c0,-0.83 -0.67,-1.5 -1.5,-1.5zM16,19H8V5h8v14z"

    invoke-static {p1}, Ldev/colorcc/Icons;->path(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->main:Landroid/graphics/Path;

    .line 44
    const-string p1, "M3,17h2V7H3v10zM19,17h2V7h-2v10z"

    invoke-static {p1}, Ldev/colorcc/Icons;->path(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->detail:Landroid/graphics/Path;

    .line 45
    const-string p1, "M0,15h2V9H0v6zM22,9v6h2V9h-2z"

    invoke-static {p1}, Ldev/colorcc/Icons;->path(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->outer:Landroid/graphics/Path;

    goto :goto_0

    .line 47
    :cond_0
    const-string p1, "M18,16v-5c0,-3.07 -1.63,-5.64 -4.5,-6.32V4c0,-0.83 -0.67,-1.5 -1.5,-1.5s-1.5,0.67 -1.5,1.5v0.68C7.64,5.36 6,7.92 6,11v5l-2,2v1h16v-1l-2,-2z"

    invoke-static {p1}, Ldev/colorcc/Icons;->path(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->main:Landroid/graphics/Path;

    .line 48
    const-string p1, "M12,22c1.1,0 2,-0.9 2,-2h-4c0,1.1 0.9,2 2,2z"

    invoke-static {p1}, Ldev/colorcc/Icons;->path(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->detail:Landroid/graphics/Path;

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->outer:Landroid/graphics/Path;

    :goto_0
    if-ne p3, v0, :cond_1

    .line 51
    sget-object p1, Ldev/colorcc/Logic$Spring;->BUZZ:[F

    goto :goto_1

    :cond_1
    sget-object p1, Ldev/colorcc/Logic$Spring;->SWING:[F

    :goto_1
    new-instance p3, Ldev/colorcc/RingerGlyph$0;

    invoke-direct {p3, p0}, Ldev/colorcc/RingerGlyph$0;-><init>(Ldev/colorcc/RingerGlyph;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->swing:Ldev/colorcc/Motion$Value;

    .line 52
    sget-object p1, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    new-instance p3, Ldev/colorcc/RingerGlyph$1;

    invoke-direct {p3, p0}, Ldev/colorcc/RingerGlyph$1;-><init>(Ldev/colorcc/RingerGlyph;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/RingerGlyph;->slash:Ldev/colorcc/Motion$Value;

    const/high16 p0, 0x3f800000    # 1.0f

    .line 53
    invoke-virtual {p1, p0}, Ldev/colorcc/Motion$Value;->snap(F)V

    return-void
.end method

.method private drawBell(Landroid/graphics/Canvas;)V
    .locals 8

    .line 85
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->swing:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    .line 86
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x40400000    # 3.0f

    .line 87
    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 88
    iget-object v2, p0, Ldev/colorcc/RingerGlyph;->main:Landroid/graphics/Path;

    iget-object v3, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    neg-float v0, v0

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v2

    const/4 v2, 0x0

    .line 90
    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 91
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->detail:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 92
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 93
    iget v0, p0, Ldev/colorcc/RingerGlyph;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 94
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->slashPaint:Landroid/graphics/Paint;

    iget v1, p0, Ldev/colorcc/RingerGlyph;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->slash:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/high16 v1, 0x41880000    # 17.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x40600000    # 3.5f

    add-float v5, v0, v1

    const/high16 v4, 0x40600000    # 3.5f

    .line 96
    iget-object v7, p0, Ldev/colorcc/RingerGlyph;->slashPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40600000    # 3.5f

    move v6, v5

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawVibrate(Landroid/graphics/Canvas;)V
    .locals 8

    .line 101
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->swing:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    .line 102
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3fcccccd    # 1.6f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v1

    .line 103
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    const/4 v4, 0x0

    .line 104
    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->translate(FF)V

    const v4, 0x400ccccd    # 2.2f

    mul-float/2addr v4, v0

    const/high16 v5, 0x41400000    # 12.0f

    .line 105
    invoke-virtual {p1, v4, v5, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 106
    iget-object v4, p0, Ldev/colorcc/RingerGlyph;->main:Landroid/graphics/Path;

    iget-object v5, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 107
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 109
    iget-object v3, p0, Ldev/colorcc/RingerGlyph;->detail:Landroid/graphics/Path;

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v1

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    neg-float v6, v0

    div-float/2addr v6, v2

    invoke-static {v6}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    sub-float v6, v5, v6

    invoke-direct {p0, p1, v3, v4, v6}, Ldev/colorcc/RingerGlyph;->drawWaves(Landroid/graphics/Canvas;Landroid/graphics/Path;FF)V

    .line 110
    iget-object v3, p0, Ldev/colorcc/RingerGlyph;->outer:Landroid/graphics/Path;

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, v4

    add-float/2addr v1, v5

    div-float/2addr v0, v2

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    mul-float/2addr v0, v7

    sub-float/2addr v5, v0

    invoke-direct {p0, p1, v3, v1, v5}, Ldev/colorcc/RingerGlyph;->drawWaves(Landroid/graphics/Canvas;Landroid/graphics/Path;FF)V

    return-void
.end method

.method private drawWaves(Landroid/graphics/Canvas;Landroid/graphics/Path;FF)V
    .locals 3

    .line 114
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x41400000    # 12.0f

    .line 115
    invoke-virtual {p1, p3, v1, v2, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 116
    iget-object p3, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    iget v1, p0, Ldev/colorcc/RingerGlyph;->color:I

    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 117
    iget-object p3, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 118
    iget-object p2, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    iget p0, p0, Ldev/colorcc/RingerGlyph;->color:I

    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 119
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$dev-colorcc-RingerGlyph(FF)V
    .locals 0

    .line 51
    invoke-virtual {p0}, Ldev/colorcc/RingerGlyph;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-RingerGlyph(FF)V
    .locals 0

    .line 52
    invoke-virtual {p0}, Ldev/colorcc/RingerGlyph;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 76
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 77
    invoke-virtual {p0}, Ldev/colorcc/RingerGlyph;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ldev/colorcc/RingerGlyph;->size:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Ldev/colorcc/RingerGlyph;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Ldev/colorcc/RingerGlyph;->size:F

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 78
    iget v1, p0, Ldev/colorcc/RingerGlyph;->size:F

    const/high16 v2, 0x41c00000    # 24.0f

    div-float v3, v1, v2

    div-float/2addr v1, v2

    invoke-virtual {p1, v3, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 79
    iget v1, p0, Ldev/colorcc/RingerGlyph;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-direct {p0, p1}, Ldev/colorcc/RingerGlyph;->drawVibrate(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 80
    :cond_0
    invoke-direct {p0, p1}, Ldev/colorcc/RingerGlyph;->drawBell(Landroid/graphics/Canvas;)V

    .line 81
    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method play()V
    .locals 2

    .line 64
    iget v0, p0, Ldev/colorcc/RingerGlyph;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 65
    iget-object p0, p0, Ldev/colorcc/RingerGlyph;->swing:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x42a00000    # 80.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->kick(F)V

    return-void

    .line 69
    :cond_0
    iget-object v1, p0, Ldev/colorcc/RingerGlyph;->swing:Ldev/colorcc/Motion$Value;

    if-nez v0, :cond_1

    const/high16 p0, 0x441b0000    # 620.0f

    .line 67
    invoke-virtual {v1, p0}, Ldev/colorcc/Motion$Value;->kick(F)V

    return-void

    :cond_1
    const/high16 v0, 0x43960000    # 300.0f

    .line 69
    invoke-virtual {v1, v0}, Ldev/colorcc/Motion$Value;->kick(F)V

    .line 70
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->slash:Ldev/colorcc/Motion$Value;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 71
    iget-object p0, p0, Ldev/colorcc/RingerGlyph;->slash:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method setColor(I)V
    .locals 1

    .line 57
    iget v0, p0, Ldev/colorcc/RingerGlyph;->color:I

    if-ne p1, v0, :cond_0

    return-void

    .line 58
    :cond_0
    iput p1, p0, Ldev/colorcc/RingerGlyph;->color:I

    .line 59
    iget-object v0, p0, Ldev/colorcc/RingerGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 60
    invoke-virtual {p0}, Ldev/colorcc/RingerGlyph;->invalidate()V

    return-void
.end method
