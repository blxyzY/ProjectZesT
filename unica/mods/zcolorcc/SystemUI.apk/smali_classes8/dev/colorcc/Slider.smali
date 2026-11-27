.class final Ldev/colorcc/Slider;
.super Landroid/view/View;
.source "Slider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/colorcc/Slider$Listener;
    }
.end annotation


# static fields
.field private static final A11Y_STEP:F = 0.05f

.field private static final FILL_COLOR:I = -0x5000001

.field private static final ICON_DARK:I

.field static final JELLY_MAX:F = 1.5f

.field private static final TICKS:I = 0xf

.field private static final TICK_KICK:F = 12.0f

.field static jelly:F


# instance fields
.field private final argb:Landroid/animation/ArgbEvaluator;

.field private final clip:Landroid/graphics/Path;

.field private downX:F

.field private downY:F

.field private final fill:Ldev/colorcc/Motion$Value;

.field private final fillGlass:Ldev/colorcc/Glass;

.field private held:Z

.field private final holdCheck:Ljava/lang/Runnable;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconColor:I

.field private final iconSize:F

.field private iconSpin:F

.field private lastTick:I

.field private lastX:F

.field private lastY:F

.field private listener:Ldev/colorcc/Slider$Listener;

.field private final maxBulge:F

.field private muteSlash:Z

.field private onHold:Ljava/lang/Runnable;

.field private final pop:Ldev/colorcc/Motion$Value;

.field private final press:Ldev/colorcc/Motion$Value;

.field private final radius:F

.field private raw:F

.field private final slash:Ldev/colorcc/Motion$Value;

.field private final slashGap:Landroid/graphics/Paint;

.field private final slashLine:Landroid/graphics/Paint;

.field private final slop:I

.field private startValue:F

.field private final stretch:Ldev/colorcc/Motion$Value;

.field private final surface:Landroid/graphics/Path;

.field private final surfaceLag:Ldev/colorcc/Motion$Value;

.field private value:F


# direct methods
.method public static synthetic $r8$lambda$AqMBbpDNL4d382tJqhASUAyzVSg(Ldev/colorcc/Slider;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Slider;->fireHold()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x22

    const/16 v1, 0x2a

    const/16 v2, 0xeb

    .line 28
    invoke-static {v2, v0, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    sput v0, Ldev/colorcc/Slider;->ICON_DARK:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 37
    sput v0, Ldev/colorcc/Slider;->jelly:F

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ldev/colorcc/Motion;FF)V
    .locals 9

    .line 76
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Slider;->clip:Landroid/graphics/Path;

    .line 45
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    .line 46
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Slider;->argb:Landroid/animation/ArgbEvaluator;

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/colorcc/Slider;->slashLine:Landroid/graphics/Paint;

    .line 56
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/colorcc/Slider;->slashGap:Landroid/graphics/Paint;

    .line 61
    sget v3, Ldev/colorcc/Slider;->ICON_DARK:I

    iput v3, p0, Ldev/colorcc/Slider;->iconColor:I

    .line 63
    new-instance v3, Ldev/colorcc/Slider$0;

    invoke-direct {v3, p0}, Ldev/colorcc/Slider$0;-><init>(Ldev/colorcc/Slider;)V

    iput-object v3, p0, Ldev/colorcc/Slider;->holdCheck:Ljava/lang/Runnable;

    .line 77
    iput p3, p0, Ldev/colorcc/Slider;->radius:F

    .line 78
    iput p4, p0, Ldev/colorcc/Slider;->iconSize:F

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr p3, v3

    .line 79
    iput p3, p0, Ldev/colorcc/Slider;->maxBulge:F

    .line 80
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->slop:I

    .line 83
    new-instance v3, Ldev/colorcc/Glass;

    const/high16 v7, 0x3f000000    # 0.5f

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v4, -0x40800000    # -1.0f

    const v5, -0x5000001

    const v6, -0x5000001

    invoke-direct/range {v3 .. v8}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    iput-object v3, p0, Ldev/colorcc/Slider;->fillGlass:Ldev/colorcc/Glass;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 85
    invoke-virtual {v3, p1}, Ldev/colorcc/Glass;->setLevel(F)V

    .line 86
    invoke-virtual {p0, v1}, Ldev/colorcc/Slider;->setFocusable(Z)V

    .line 88
    sget-object p1, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    new-instance p3, Ldev/colorcc/Slider$1;

    invoke-direct {p3, p0}, Ldev/colorcc/Slider$1;-><init>(Ldev/colorcc/Slider;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Slider;->slash:Ldev/colorcc/Motion$Value;

    .line 89
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 90
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const p1, 0x3db851ec    # 0.09f

    mul-float/2addr p1, p4

    .line 91
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 92
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    const p1, 0x3e75c28f    # 0.24f

    mul-float/2addr p4, p1

    .line 93
    invoke-virtual {v2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 94
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 96
    sget-object p1, Ldev/colorcc/Logic$Spring;->SLOSH:[F

    new-instance p3, Ldev/colorcc/Slider$2;

    invoke-direct {p3, p0}, Ldev/colorcc/Slider$2;-><init>(Ldev/colorcc/Slider;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Slider;->surfaceLag:Ldev/colorcc/Motion$Value;

    .line 97
    sget-object p1, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    new-instance p3, Ldev/colorcc/Slider$3;

    invoke-direct {p3, p0}, Ldev/colorcc/Slider$3;-><init>(Ldev/colorcc/Slider;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    .line 103
    sget-object p1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance p3, Ldev/colorcc/Slider$4;

    invoke-direct {p3, p0}, Ldev/colorcc/Slider$4;-><init>(Ldev/colorcc/Slider;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Slider;->stretch:Ldev/colorcc/Motion$Value;

    .line 104
    sget-object p1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance p3, Ldev/colorcc/Slider$5;

    invoke-direct {p3, p0}, Ldev/colorcc/Slider$5;-><init>(Ldev/colorcc/Slider;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Slider;->press:Ldev/colorcc/Motion$Value;

    .line 105
    sget-object p1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance p3, Ldev/colorcc/Slider$6;

    invoke-direct {p3, p0}, Ldev/colorcc/Slider$6;-><init>(Ldev/colorcc/Slider;)V

    invoke-virtual {p2, p1, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Slider;->pop:Ldev/colorcc/Motion$Value;

    return-void
.end method

.method private across()Z
    .locals 1

    .line 120
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Slider;->getHeight()I

    move-result p0

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private applyScale()V
    .locals 4

    .line 111
    iget-object v0, p0, Ldev/colorcc/Slider;->press:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    const v1, 0x3ccccccd    # 0.025f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    iget-object v2, p0, Ldev/colorcc/Slider;->stretch:Ldev/colorcc/Motion$Value;

    invoke-virtual {v2}, Ldev/colorcc/Motion$Value;->value()F

    move-result v2

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v3

    sget v3, Ldev/colorcc/Slider;->jelly:F

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 112
    iget-object v2, p0, Ldev/colorcc/Slider;->press:Ldev/colorcc/Motion$Value;

    invoke-virtual {v2}, Ldev/colorcc/Motion$Value;->value()F

    move-result v2

    const v3, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    iget-object v1, p0, Ldev/colorcc/Slider;->stretch:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1}, Ldev/colorcc/Motion$Value;->value()F

    move-result v1

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v3

    sget v3, Ldev/colorcc/Slider;->jelly:F

    mul-float/2addr v1, v3

    sub-float/2addr v2, v1

    .line 114
    invoke-direct {p0}, Ldev/colorcc/Slider;->across()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {p0, v1}, Ldev/colorcc/Slider;->setScaleX(F)V

    .line 115
    invoke-direct {p0}, Ldev/colorcc/Slider;->across()Z

    move-result v1

    if-eqz v1, :cond_1

    move v0, v2

    :cond_1
    invoke-virtual {p0, v0}, Ldev/colorcc/Slider;->setScaleY(F)V

    return-void
.end method

.method private endPress()V
    .locals 2

    const/4 v0, 0x0

    .line 304
    invoke-virtual {p0, v0}, Ldev/colorcc/Slider;->setPressed(Z)V

    .line 305
    iget-object v0, p0, Ldev/colorcc/Slider;->press:Ldev/colorcc/Motion$Value;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 306
    iget-object v0, p0, Ldev/colorcc/Slider;->stretch:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 307
    invoke-direct {p0}, Ldev/colorcc/Slider;->updateA11y()V

    .line 308
    iget-object v0, p0, Ldev/colorcc/Slider;->listener:Ldev/colorcc/Slider$Listener;

    if-eqz v0, :cond_0

    iget p0, p0, Ldev/colorcc/Slider;->value:F

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Ldev/colorcc/Slider$Listener;->onChange(FZ)V

    :cond_0
    return-void
.end method

.method private fireHold()V
    .locals 4

    .line 129
    invoke-virtual {p0}, Ldev/colorcc/Slider;->isPressed()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Ldev/colorcc/Slider;->held:Z

    const/4 v1, 0x0

    .line 131
    invoke-virtual {p0, v1}, Ldev/colorcc/Slider;->setPressed(Z)V

    .line 132
    iget-object v2, p0, Ldev/colorcc/Slider;->press:Ldev/colorcc/Motion$Value;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 133
    iget-object v2, p0, Ldev/colorcc/Slider;->stretch:Ldev/colorcc/Motion$Value;

    invoke-virtual {v2, v3}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 135
    iget v2, p0, Ldev/colorcc/Slider;->value:F

    iget v3, p0, Ldev/colorcc/Slider;->startValue:F

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_1

    .line 136
    iput v3, p0, Ldev/colorcc/Slider;->value:F

    .line 137
    iget-object v2, p0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    invoke-virtual {v2, v3}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 138
    iget-object v2, p0, Ldev/colorcc/Slider;->listener:Ldev/colorcc/Slider$Listener;

    if-eqz v2, :cond_1

    iget v3, p0, Ldev/colorcc/Slider;->value:F

    invoke-interface {v2, v3, v0}, Ldev/colorcc/Slider$Listener;->onChange(FZ)V

    .line 140
    :cond_1
    invoke-virtual {p0, v1}, Ldev/colorcc/Slider;->performHapticFeedback(I)Z

    .line 141
    iget-object p0, p0, Ldev/colorcc/Slider;->onHold:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private updateA11y()V
    .locals 3

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ldev/colorcc/Slider;->value:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/colorcc/Slider;->setStateDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method empty()V
    .locals 2

    const/4 v0, 0x0

    .line 171
    iput v0, p0, Ldev/colorcc/Slider;->value:F

    .line 172
    iget-object v1, p0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1, v0}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 173
    iget-object p0, p0, Ldev/colorcc/Slider;->surfaceLag:Ldev/colorcc/Motion$Value;

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->snap(F)V

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Slider(FF)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Ldev/colorcc/Slider;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Slider(FF)V
    .locals 0

    .line 96
    invoke-virtual {p0}, Ldev/colorcc/Slider;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Slider(FF)V
    .locals 1

    .line 98
    iget-object p2, p0, Ldev/colorcc/Slider;->surfaceLag:Ldev/colorcc/Motion$Value;

    invoke-virtual {p2, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 100
    iget-boolean p1, p0, Ldev/colorcc/Slider;->muteSlash:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldev/colorcc/Slider;->slash:Ldev/colorcc/Motion$Value;

    iget p2, p0, Ldev/colorcc/Slider;->value:F

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    if-nez p2, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_0
    invoke-virtual {p1, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 101
    :cond_1
    invoke-virtual {p0}, Ldev/colorcc/Slider;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$3$dev-colorcc-Slider(FF)V
    .locals 0

    .line 103
    invoke-direct {p0}, Ldev/colorcc/Slider;->applyScale()V

    return-void
.end method

.method synthetic lambda$new$4$dev-colorcc-Slider(FF)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ldev/colorcc/Slider;->applyScale()V

    return-void
.end method

.method synthetic lambda$new$5$dev-colorcc-Slider(FF)V
    .locals 0

    .line 105
    invoke-virtual {p0}, Ldev/colorcc/Slider;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 191
    invoke-virtual {v0}, Ldev/colorcc/Slider;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Ldev/colorcc/Slider;->getHeight()I

    move-result v3

    if-le v2, v3, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 193
    :goto_0
    iget-object v5, v0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    invoke-virtual {v5}, Ldev/colorcc/Motion$Value;->value()F

    move-result v5

    .line 194
    iget v6, v0, Ldev/colorcc/Slider;->maxBulge:F

    sget v7, Ldev/colorcc/Slider;->jelly:F

    mul-float/2addr v6, v7

    neg-float v7, v6

    .line 195
    iget-object v8, v0, Ldev/colorcc/Slider;->surfaceLag:Ldev/colorcc/Motion$Value;

    invoke-virtual {v8}, Ldev/colorcc/Motion$Value;->value()F

    move-result v8

    sub-float v8, v5, v8

    if-eqz v4, :cond_1

    move v9, v2

    goto :goto_1

    :cond_1
    move v9, v3

    :goto_1
    int-to-float v9, v9

    mul-float/2addr v8, v9

    sget v9, Ldev/colorcc/Slider;->jelly:F

    mul-float/2addr v8, v9

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 197
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 198
    iget-object v8, v0, Ldev/colorcc/Slider;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 199
    iget-object v8, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->reset()V

    .line 208
    iget-object v8, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/high16 v11, 0x40000000    # 2.0f

    if-eqz v4, :cond_2

    int-to-float v12, v2

    mul-float/2addr v12, v5

    .line 202
    invoke-virtual {v8, v12, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 203
    iget-object v8, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    mul-float/2addr v6, v11

    add-float/2addr v6, v12

    int-to-float v13, v3

    div-float v14, v13, v11

    invoke-virtual {v8, v6, v14, v12, v13}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 204
    iget-object v6, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v6, v10, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 205
    iget-object v6, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v6, v10, v10}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2

    :cond_2
    int-to-float v12, v3

    sub-float v13, v9, v5

    mul-float/2addr v13, v12

    .line 208
    invoke-virtual {v8, v10, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 209
    iget-object v8, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    int-to-float v14, v2

    div-float v15, v14, v11

    mul-float/2addr v6, v11

    sub-float v6, v13, v6

    invoke-virtual {v8, v15, v6, v14, v13}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 210
    iget-object v6, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v6, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 211
    iget-object v6, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v6, v10, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 213
    :goto_2
    iget-object v6, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 214
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 215
    iget-object v8, v0, Ldev/colorcc/Slider;->surface:Landroid/graphics/Path;

    invoke-virtual {v1, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 216
    iget-object v8, v0, Ldev/colorcc/Slider;->fillGlass:Ldev/colorcc/Glass;

    invoke-virtual {v8, v1}, Ldev/colorcc/Glass;->draw(Landroid/graphics/Canvas;)V

    .line 217
    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 218
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 220
    iget-object v6, v0, Ldev/colorcc/Slider;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_8

    if-eqz v4, :cond_3

    move v6, v3

    goto :goto_3

    :cond_3
    move v6, v2

    :goto_3
    int-to-float v6, v6

    .line 222
    iget v7, v0, Ldev/colorcc/Slider;->iconSize:F

    sub-float/2addr v6, v7

    div-float/2addr v6, v11

    float-to-int v6, v6

    if-eqz v4, :cond_4

    int-to-float v8, v6

    add-float/2addr v8, v7

    float-to-int v8, v8

    goto :goto_4

    :cond_4
    sub-int v8, v3, v6

    :goto_4
    if-eqz v4, :cond_5

    goto :goto_5

    :cond_5
    move v2, v3

    :goto_5
    int-to-float v2, v2

    mul-float/2addr v2, v5

    int-to-float v12, v6

    sub-float/2addr v2, v12

    div-float/2addr v2, v7

    .line 225
    invoke-static {v2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v2

    .line 226
    iget-object v3, v0, Ldev/colorcc/Slider;->argb:Landroid/animation/ArgbEvaluator;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v7, v0, Ldev/colorcc/Slider;->iconColor:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v2, v4, v7}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 227
    iget-object v2, v0, Ldev/colorcc/Slider;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v7}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 229
    iget-object v2, v0, Ldev/colorcc/Slider;->icon:Landroid/graphics/drawable/Drawable;

    invoke-static {v5}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v3

    const v4, 0x461c4000    # 10000.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 230
    iget-object v2, v0, Ldev/colorcc/Slider;->icon:Landroid/graphics/drawable/Drawable;

    int-to-float v13, v8

    iget v3, v0, Ldev/colorcc/Slider;->iconSize:F

    sub-float v4, v13, v3

    float-to-int v4, v4

    add-float/2addr v3, v12

    float-to-int v3, v3

    invoke-virtual {v2, v6, v4, v3, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const v2, 0x3e75c28f    # 0.24f

    .line 232
    invoke-static {v5}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v3

    mul-float/2addr v3, v2

    const v2, 0x3f5c28f6    # 0.86f

    add-float/2addr v3, v2

    iget-object v2, v0, Ldev/colorcc/Slider;->pop:Ldev/colorcc/Motion$Value;

    invoke-virtual {v2}, Ldev/colorcc/Motion$Value;->value()F

    move-result v2

    invoke-static {v2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v2

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v4

    add-float/2addr v2, v9

    mul-float/2addr v3, v2

    .line 233
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 234
    iget v2, v0, Ldev/colorcc/Slider;->iconSpin:F

    mul-float/2addr v2, v5

    iget v4, v0, Ldev/colorcc/Slider;->iconSize:F

    div-float v5, v4, v11

    add-float/2addr v5, v12

    div-float/2addr v4, v11

    sub-float v4, v13, v4

    invoke-virtual {v1, v2, v5, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 235
    iget v2, v0, Ldev/colorcc/Slider;->iconSize:F

    div-float v4, v2, v11

    add-float/2addr v4, v12

    div-float/2addr v2, v11

    sub-float v2, v13, v2

    invoke-virtual {v1, v3, v3, v4, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 236
    iget-object v2, v0, Ldev/colorcc/Slider;->slash:Ldev/colorcc/Motion$Value;

    invoke-virtual {v2}, Ldev/colorcc/Motion$Value;->value()F

    move-result v2

    invoke-static {v2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v9

    cmpl-float v10, v9, v10

    if-lez v10, :cond_6

    .line 238
    iget v2, v0, Ldev/colorcc/Slider;->iconSize:F

    const v3, 0x3e4ccccd    # 0.2f

    mul-float v4, v2, v3

    sub-float v4, v12, v4

    const v5, 0x3f99999a    # 1.2f

    mul-float v6, v2, v5

    sub-float v6, v13, v6

    mul-float/2addr v5, v2

    add-float/2addr v5, v12

    mul-float/2addr v2, v3

    add-float/2addr v2, v13

    move v3, v6

    const/4 v6, 0x0

    move/from16 v16, v5

    move v5, v2

    move v2, v4

    move/from16 v4, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    .line 239
    :cond_6
    iget-object v2, v0, Ldev/colorcc/Slider;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    if-lez v10, :cond_7

    .line 241
    iget v2, v0, Ldev/colorcc/Slider;->iconSize:F

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v2

    add-float/2addr v12, v3

    const v3, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v2

    sub-float v3, v13, v3

    const v4, 0x3f428f5c    # 0.76f

    mul-float/2addr v2, v4

    mul-float/2addr v2, v9

    add-float v4, v12, v2

    add-float v5, v3, v2

    .line 242
    iget-object v6, v0, Ldev/colorcc/Slider;->slashGap:Landroid/graphics/Paint;

    move v2, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    .line 243
    iget-object v5, v0, Ldev/colorcc/Slider;->slashLine:Landroid/graphics/Paint;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 244
    iget-object v5, v0, Ldev/colorcc/Slider;->slashLine:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    .line 246
    :cond_7
    invoke-virtual {v1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_8
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 3

    .line 322
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 323
    const-class v0, Landroid/widget/SeekBar;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 324
    iget p0, p0, Ldev/colorcc/Slider;->value:F

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 326
    sget-object p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 327
    sget-object p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    .line 181
    iget-object p3, p0, Ldev/colorcc/Slider;->clip:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 183
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    instance-of p3, p3, Ldev/colorcc/Glass;

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Ldev/colorcc/Slider;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    check-cast p3, Ldev/colorcc/Glass;

    int-to-float p4, p1

    int-to-float v0, p2

    invoke-virtual {p3, p4, v0}, Ldev/colorcc/Glass;->cornerFor(FF)F

    move-result p3

    goto :goto_0

    :cond_0
    int-to-float p3, p1

    int-to-float p4, p2

    invoke-static {p3, p4}, Ldev/colorcc/Glass;->pillRadius(FF)F

    move-result p3

    :goto_0
    move v5, p3

    .line 184
    iget-object v0, p0, Ldev/colorcc/Slider;->clip:Landroid/graphics/Path;

    int-to-float v3, p1

    int-to-float v4, p2

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr v3, p3

    .line 185
    invoke-virtual {p0, v3}, Ldev/colorcc/Slider;->setPivotX(F)V

    div-float/2addr v4, p3

    .line 186
    invoke-virtual {p0, v4}, Ldev/colorcc/Slider;->setPivotY(F)V

    .line 187
    iget-object p0, p0, Ldev/colorcc/Slider;->fillGlass:Ldev/colorcc/Glass;

    const/4 p3, 0x0

    invoke-virtual {p0, p3, p3, p1, p2}, Ldev/colorcc/Glass;->setBounds(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 251
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x41700000    # 15.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    if-eqz v0, :cond_d

    if-eq v0, v4, :cond_b

    const/4 v5, 0x2

    if-eq v0, v5, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_b

    return v2

    .line 269
    :cond_0
    iget-boolean v0, p0, Ldev/colorcc/Slider;->held:Z

    if-eqz v0, :cond_1

    return v4

    .line 270
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v5, p0, Ldev/colorcc/Slider;->downX:F

    sub-float/2addr v0, v5

    float-to-double v5, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v7, p0, Ldev/colorcc/Slider;->downY:F

    sub-float/2addr v0, v7

    float-to-double v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    iget v0, p0, Ldev/colorcc/Slider;->slop:I

    int-to-double v7, v0

    cmpl-double v0, v5, v7

    if-lez v0, :cond_2

    iget-object v0, p0, Ldev/colorcc/Slider;->holdCheck:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/colorcc/Slider;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 272
    :cond_2
    iget v0, p0, Ldev/colorcc/Slider;->raw:F

    invoke-direct {p0}, Ldev/colorcc/Slider;->across()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    iget v6, p0, Ldev/colorcc/Slider;->lastX:F

    sub-float/2addr v5, v6

    invoke-virtual {p0}, Ldev/colorcc/Slider;->getWidth()I

    move-result v6

    goto :goto_0

    :cond_3
    iget v5, p0, Ldev/colorcc/Slider;->lastY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    sub-float/2addr v5, v6

    invoke-virtual {p0}, Ldev/colorcc/Slider;->getHeight()I

    move-result v6

    :goto_0
    int-to-float v6, v6

    div-float/2addr v5, v6

    add-float/2addr v0, v5

    iput v0, p0, Ldev/colorcc/Slider;->raw:F

    .line 273
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Ldev/colorcc/Slider;->lastX:F

    .line 274
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->lastY:F

    .line 275
    iget p1, p0, Ldev/colorcc/Slider;->raw:F

    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->value:F

    .line 276
    iget-object v0, p0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 277
    iget p1, p0, Ldev/colorcc/Slider;->value:F

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 278
    iget v0, p0, Ldev/colorcc/Slider;->lastTick:I

    if-eq p1, v0, :cond_4

    .line 279
    iput p1, p0, Ldev/colorcc/Slider;->lastTick:I

    .line 280
    iget-object p1, p0, Ldev/colorcc/Slider;->pop:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Ldev/colorcc/Motion$Value;->kick(F)V

    .line 282
    :cond_4
    iget p1, p0, Ldev/colorcc/Slider;->raw:F

    cmpl-float v0, p1, v3

    const/4 v1, 0x0

    if-lez v0, :cond_5

    sub-float/2addr p1, v3

    goto :goto_1

    :cond_5
    cmpg-float v0, p1, v1

    if-gez v0, :cond_6

    neg-float p1, p1

    goto :goto_1

    :cond_6
    move p1, v1

    .line 284
    :goto_1
    invoke-direct {p0}, Ldev/colorcc/Slider;->across()Z

    move-result v0

    .line 285
    iget v5, p0, Ldev/colorcc/Slider;->raw:F

    if-eqz v0, :cond_8

    cmpl-float v0, v5, v3

    if-lez v0, :cond_7

    goto :goto_2

    .line 284
    :cond_7
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getWidth()I

    move-result v0

    int-to-float v1, v0

    :goto_2
    invoke-virtual {p0, v1}, Ldev/colorcc/Slider;->setPivotX(F)V

    goto :goto_3

    :cond_8
    cmpl-float v0, v5, v3

    if-lez v0, :cond_9

    .line 285
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getHeight()I

    move-result v0

    int-to-float v1, v0

    :cond_9
    invoke-virtual {p0, v1}, Ldev/colorcc/Slider;->setPivotY(F)V

    .line 286
    :goto_3
    iget-object v0, p0, Ldev/colorcc/Slider;->stretch:Ldev/colorcc/Motion$Value;

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr p1, v1

    invoke-static {p1, v3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 287
    iget-object p1, p0, Ldev/colorcc/Slider;->listener:Ldev/colorcc/Slider$Listener;

    if-eqz p1, :cond_a

    iget p0, p0, Ldev/colorcc/Slider;->value:F

    invoke-interface {p1, p0, v2}, Ldev/colorcc/Slider$Listener;->onChange(FZ)V

    :cond_a
    return v4

    .line 291
    :cond_b
    iget-object p1, p0, Ldev/colorcc/Slider;->holdCheck:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ldev/colorcc/Slider;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 292
    iget-boolean p1, p0, Ldev/colorcc/Slider;->held:Z

    if-eqz p1, :cond_c

    .line 293
    iput-boolean v2, p0, Ldev/colorcc/Slider;->held:Z

    return v4

    .line 296
    :cond_c
    invoke-direct {p0}, Ldev/colorcc/Slider;->endPress()V

    return v4

    .line 253
    :cond_d
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 254
    invoke-virtual {p0, v4}, Ldev/colorcc/Slider;->setPressed(Z)V

    .line 255
    iput-boolean v2, p0, Ldev/colorcc/Slider;->held:Z

    .line 256
    iget v0, p0, Ldev/colorcc/Slider;->value:F

    iput v0, p0, Ldev/colorcc/Slider;->startValue:F

    .line 257
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Ldev/colorcc/Slider;->downX:F

    .line 258
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Ldev/colorcc/Slider;->downY:F

    .line 259
    iget-object v0, p0, Ldev/colorcc/Slider;->onHold:Ljava/lang/Runnable;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/colorcc/Slider;->holdCheck:Ljava/lang/Runnable;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v2

    int-to-long v5, v2

    invoke-virtual {p0, v0, v5, v6}, Ldev/colorcc/Slider;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 260
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Ldev/colorcc/Slider;->lastX:F

    .line 261
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->lastY:F

    .line 262
    iget p1, p0, Ldev/colorcc/Slider;->value:F

    iput p1, p0, Ldev/colorcc/Slider;->raw:F

    mul-float/2addr p1, v1

    .line 263
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->lastTick:I

    .line 264
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Ldev/colorcc/Slider;->setPivotX(F)V

    .line 265
    invoke-virtual {p0}, Ldev/colorcc/Slider;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Ldev/colorcc/Slider;->setPivotY(F)V

    .line 266
    iget-object p0, p0, Ldev/colorcc/Slider;->press:Ldev/colorcc/Motion$Value;

    invoke-virtual {p0, v3}, Ldev/colorcc/Motion$Value;->to(F)V

    return v4
.end method

.method public onVisibilityAggregated(Z)V
    .locals 0

    .line 313
    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    if-nez p1, :cond_1

    .line 314
    invoke-virtual {p0}, Ldev/colorcc/Slider;->isPressed()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 315
    :cond_0
    const-string p1, "slider hidden while pressed: its touch never ended"

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 316
    iget-object p1, p0, Ldev/colorcc/Slider;->holdCheck:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ldev/colorcc/Slider;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 p1, 0x0

    .line 317
    iput-boolean p1, p0, Ldev/colorcc/Slider;->held:Z

    .line 318
    invoke-direct {p0}, Ldev/colorcc/Slider;->endPress()V

    :cond_1
    :goto_0
    return-void
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .locals 2

    const/16 v0, 0x1000

    if-eq p1, v0, :cond_0

    const/16 v1, 0x2000

    if-eq p1, v1, :cond_0

    .line 333
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0

    .line 335
    :cond_0
    iget p2, p0, Ldev/colorcc/Slider;->value:F

    if-ne p1, v0, :cond_1

    const p1, 0x3d4ccccd    # 0.05f

    goto :goto_0

    :cond_1
    const p1, -0x42b33333    # -0.05f

    :goto_0
    add-float/2addr p2, p1

    invoke-static {p2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->value:F

    .line 336
    iget-object p2, p0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    invoke-virtual {p2, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 337
    invoke-direct {p0}, Ldev/colorcc/Slider;->updateA11y()V

    .line 338
    iget-object p1, p0, Ldev/colorcc/Slider;->listener:Ldev/colorcc/Slider$Listener;

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    iget p0, p0, Ldev/colorcc/Slider;->value:F

    invoke-interface {p1, p0, p2}, Ldev/colorcc/Slider$Listener;->onChange(FZ)V

    :cond_2
    return p2
.end method

.method setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 153
    iput-object p1, p0, Ldev/colorcc/Slider;->icon:Landroid/graphics/drawable/Drawable;

    .line 154
    invoke-virtual {p0}, Ldev/colorcc/Slider;->invalidate()V

    return-void
.end method

.method setIconColor(I)V
    .locals 0

    .line 147
    iput p1, p0, Ldev/colorcc/Slider;->iconColor:I

    return-void
.end method

.method setIconSpin(F)V
    .locals 0

    .line 145
    iput p1, p0, Ldev/colorcc/Slider;->iconSpin:F

    return-void
.end method

.method setListener(Ldev/colorcc/Slider$Listener;)V
    .locals 0

    .line 123
    iput-object p1, p0, Ldev/colorcc/Slider;->listener:Ldev/colorcc/Slider$Listener;

    return-void
.end method

.method setMuteSlash(Z)V
    .locals 0

    .line 150
    iput-boolean p1, p0, Ldev/colorcc/Slider;->muteSlash:Z

    return-void
.end method

.method setOnHold(Ljava/lang/Runnable;)V
    .locals 0

    .line 126
    iput-object p1, p0, Ldev/colorcc/Slider;->onHold:Ljava/lang/Runnable;

    return-void
.end method

.method setValue(F)V
    .locals 1

    .line 159
    invoke-virtual {p0}, Ldev/colorcc/Slider;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    iput p1, p0, Ldev/colorcc/Slider;->value:F

    .line 161
    iget-object v0, p0, Ldev/colorcc/Slider;->fill:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 162
    invoke-direct {p0}, Ldev/colorcc/Slider;->updateA11y()V

    return-void
.end method

.method value()F
    .locals 0

    .line 166
    iget p0, p0, Ldev/colorcc/Slider;->value:F

    return p0
.end method
