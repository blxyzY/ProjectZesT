.class final Ldev/colorcc/Panel$RingerPill;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RingerPill"
.end annotation


# static fields
.field private static final SLOTS:I = 0x3


# instance fields
.field private final activeColors:[I

.field private final cells:[Ldev/colorcc/RingerGlyph;

.field private downX:F

.field private final position:Ldev/colorcc/Motion$Value;

.field private sliding:Z

.field private step:F

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private final thumb:Landroid/view/View;

.field private under:I


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 6348
    iput-object p1, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    .line 6349
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x3

    .line 6341
    new-array v1, v0, [Ldev/colorcc/RingerGlyph;

    iput-object v1, p0, Ldev/colorcc/Panel$RingerPill;->cells:[Ldev/colorcc/RingerGlyph;

    const v1, -0x1accd6

    .line 6343
    filled-new-array {v1, v1, v1}, [I

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$RingerPill;->activeColors:[I

    const/4 v1, -0x1

    .line 6392
    iput v1, p0, Ldev/colorcc/Panel$RingerPill;->under:I

    .line 6350
    new-instance v2, Ldev/colorcc/Glass;

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v7, 0x3f000000    # 0.5f

    const/high16 v3, -0x40800000    # -1.0f

    const v4, 0x1affffff

    const v5, 0x1affffff

    invoke-direct/range {v2 .. v7}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {p0, v2}, Ldev/colorcc/Panel$RingerPill;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6351
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/colorcc/Panel$RingerPill;->thumb:Landroid/view/View;

    .line 6352
    new-instance v2, Ldev/colorcc/Glass;

    const v4, -0x5000001

    const v5, -0x5000001

    invoke-direct/range {v2 .. v7}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6353
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$RingerPill;->addView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 6354
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "sound"

    invoke-virtual {p1, v3, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "vibrate"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "silent"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_0

    .line 6357
    new-instance v4, Ldev/colorcc/RingerGlyph;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v5

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-static {p1, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v4, p2, v5, v3, v6}, Ldev/colorcc/RingerGlyph;-><init>(Landroid/content/Context;Ldev/colorcc/Motion;IF)V

    .line 6358
    aget-object v5, v2, v3

    invoke-virtual {v4, v5}, Ldev/colorcc/RingerGlyph;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6359
    new-instance v5, Ldev/colorcc/Panel$RingerPill$1;

    invoke-direct {v5, p0, v3}, Ldev/colorcc/Panel$RingerPill$1;-><init>(Ldev/colorcc/Panel$RingerPill;I)V

    invoke-virtual {v4, v5}, Ldev/colorcc/RingerGlyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6360
    iget-object v5, p0, Ldev/colorcc/Panel$RingerPill;->cells:[Ldev/colorcc/RingerGlyph;

    aput-object v4, v5, v3

    .line 6362
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Ldev/colorcc/Panel$RingerPill;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6364
    :cond_0
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object p2, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance v0, Ldev/colorcc/Panel$RingerPill$2;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$RingerPill$2;-><init>(Ldev/colorcc/Panel$RingerPill;)V

    invoke-virtual {p1, p2, v0}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$RingerPill;->position:Ldev/colorcc/Motion$Value;

    const/4 p1, 0x0

    .line 6365
    invoke-direct {p0, p1, p1}, Ldev/colorcc/Panel$RingerPill;->render(FF)V

    return-void
.end method

.method private render(FF)V
    .locals 8

    .line 6370
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x41400000    # 12.0f

    div-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 6371
    iget-object v1, p0, Ldev/colorcc/Panel$RingerPill;->thumb:Landroid/view/View;

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v3, p2, v2

    add-float/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleX(F)V

    .line 6372
    iget-object v1, p0, Ldev/colorcc/Panel$RingerPill;->thumb:Landroid/view/View;

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr p2, v3

    sub-float p2, v0, p2

    invoke-virtual {v1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 6373
    iget-object p2, p0, Ldev/colorcc/Panel$RingerPill;->thumb:Landroid/view/View;

    iget v1, p0, Ldev/colorcc/Panel$RingerPill;->step:F

    mul-float/2addr v1, p1

    invoke-virtual {p2, v1}, Landroid/view/View;->setTranslationX(F)V

    const/4 p2, 0x0

    move v1, p2

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_1

    int-to-float v3, v1

    sub-float v3, p1, v3

    .line 6375
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    sub-float v3, v0, v3

    invoke-static {v3}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v3

    .line 6376
    iget-object v4, p0, Ldev/colorcc/Panel$RingerPill;->cells:[Ldev/colorcc/RingerGlyph;

    aget-object v4, v4, v1

    iget-object v5, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v5

    const v6, -0x59000001

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Ldev/colorcc/Panel$RingerPill;->activeColors:[I

    aget v7, v7, v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v3, v6, v7}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Ldev/colorcc/RingerGlyph;->setColor(I)V

    .line 6377
    iget-object v4, p0, Ldev/colorcc/Panel$RingerPill;->cells:[Ldev/colorcc/RingerGlyph;

    aget-object v4, v4, v1

    cmpl-float v3, v3, v2

    if-ltz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, p2

    :goto_1
    invoke-virtual {v4, v3}, Ldev/colorcc/RingerGlyph;->setSelected(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private slotAt(F)F
    .locals 5

    .line 6396
    iget-object v0, p0, Ldev/colorcc/Panel$RingerPill;->thumb:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 6397
    iget v2, p0, Ldev/colorcc/Panel$RingerPill;->step:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    return v3

    :cond_0
    iget-object v2, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v2, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr p1, v2

    sub-float/2addr p1, v0

    iget p0, p0, Ldev/colorcc/Panel$RingerPill;->step:F

    div-float/2addr p1, p0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method synthetic lambda$new$0$dev-colorcc-Panel$RingerPill(I)V
    .locals 0

    .line 6359
    iget-object p0, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$8300(Ldev/colorcc/Panel;I)V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$RingerPill(ILandroid/view/View;)V
    .locals 1

    .line 6359
    iget-object p2, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$RingerPill$3;

    invoke-direct {v0, p0, p1}, Ldev/colorcc/Panel$RingerPill$3;-><init>(Ldev/colorcc/Panel$RingerPill;I)V

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Panel$RingerPill(FF)V
    .locals 0

    .line 6364
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$RingerPill;->render(FF)V

    return-void
.end method

.method synthetic lambda$onTouchEvent$3$dev-colorcc-Panel$RingerPill(I)V
    .locals 0

    .line 6442
    iget-object p0, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$8300(Ldev/colorcc/Panel;I)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 6403
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 6405
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$RingerPill;->downX:F

    const/4 p1, 0x0

    .line 6406
    iput-boolean p1, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    .line 6408
    invoke-virtual {p0}, Ldev/colorcc/Panel$RingerPill;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 6409
    iget-boolean v0, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Ldev/colorcc/Panel$RingerPill;->downX:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v0, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10400(Ldev/colorcc/Panel;)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 6410
    iput-boolean v1, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    .line 6411
    iget-object p1, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$RingerPill;->under:I

    .line 6413
    :cond_1
    :goto_0
    iget-boolean p0, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    return p0
.end method

.method protected onLayout(ZIIII)V
    .locals 6

    .line 6451
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 6453
    iget-object p1, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    const/high16 p2, 0x41100000    # 9.0f

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    mul-int/lit8 p2, p1, 0x2

    sub-int p3, p5, p2

    const/4 v0, 0x0

    .line 6454
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    sub-int p2, p4, p2

    sub-int/2addr p2, p3

    .line 6455
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    iput p2, p0, Ldev/colorcc/Panel$RingerPill;->step:F

    .line 6456
    iget-object p2, p0, Ldev/colorcc/Panel$RingerPill;->thumb:Landroid/view/View;

    add-int v2, p1, p3

    invoke-virtual {p2, p1, p1, v2, v2}, Landroid/view/View;->layout(IIII)V

    move p2, v0

    :goto_0
    const/4 v2, 0x3

    if-ge p2, v2, :cond_0

    int-to-float v2, p1

    int-to-float v3, p3

    div-float v4, v3, v1

    add-float/2addr v2, v4

    int-to-float v4, p2

    .line 6458
    iget v5, p0, Ldev/colorcc/Panel$RingerPill;->step:F

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    .line 6459
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 6460
    iget-object v4, p0, Ldev/colorcc/Panel$RingerPill;->cells:[Ldev/colorcc/RingerGlyph;

    aget-object v4, v4, p2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    sub-int/2addr v5, v3

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {p4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v4, v5, v0, v2, p5}, Ldev/colorcc/RingerGlyph;->layout(IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 6462
    :cond_0
    iget-object p1, p0, Ldev/colorcc/Panel$RingerPill;->position:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$RingerPill;->render(FF)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 6417
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 6419
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$RingerPill;->downX:F

    return v1

    .line 6422
    :cond_0
    iget-boolean v2, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    const/4 v3, 0x2

    if-nez v2, :cond_3

    if-ne v0, v3, :cond_2

    .line 6423
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v4, p0, Ldev/colorcc/Panel$RingerPill;->downX:F

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v4, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$10400(Ldev/colorcc/Panel;)I

    move-result v4

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_1

    goto :goto_0

    .line 6424
    :cond_1
    iput-boolean v1, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    .line 6425
    iget-object v2, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result v2

    iput v2, p0, Ldev/colorcc/Panel$RingerPill;->under:I

    goto :goto_1

    :cond_2
    :goto_0
    return v1

    .line 6427
    :cond_3
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$RingerPill;->slotAt(F)F

    move-result p1

    if-ne v0, v3, :cond_5

    .line 6430
    iget-object v0, p0, Ldev/colorcc/Panel$RingerPill;->position:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 6431
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 6432
    iget v0, p0, Ldev/colorcc/Panel$RingerPill;->under:I

    if-eq p1, v0, :cond_4

    .line 6433
    iput p1, p0, Ldev/colorcc/Panel$RingerPill;->under:I

    const/4 p1, 0x4

    .line 6434
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$RingerPill;->performHapticFeedback(I)Z

    :cond_4
    return v1

    :cond_5
    if-eq v0, v1, :cond_6

    const/4 v2, 0x3

    if-ne v0, v2, :cond_8

    :cond_6
    const/4 v0, 0x0

    .line 6439
    iput-boolean v0, p0, Ldev/colorcc/Panel$RingerPill;->sliding:Z

    .line 6440
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 6442
    iget-object v0, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result v0

    if-eq p1, v0, :cond_7

    iget-object v0, p0, Ldev/colorcc/Panel$RingerPill;->this$0:Ldev/colorcc/Panel;

    new-instance v2, Ldev/colorcc/Panel$RingerPill$0;

    invoke-direct {v2, p0, p1}, Ldev/colorcc/Panel$RingerPill$0;-><init>(Ldev/colorcc/Panel$RingerPill;I)V

    invoke-static {v0, v2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 6443
    :cond_7
    iget-object p0, p0, Ldev/colorcc/Panel$RingerPill;->position:Ldev/colorcc/Motion$Value;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    :cond_8
    :goto_2
    return v1
.end method

.method select(IZ)V
    .locals 1

    .line 6386
    iget-object v0, p0, Ldev/colorcc/Panel$RingerPill;->position:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_0

    int-to-float p2, p1

    .line 6383
    invoke-virtual {v0, p2}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 6384
    iget-object p0, p0, Ldev/colorcc/Panel$RingerPill;->cells:[Ldev/colorcc/RingerGlyph;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Ldev/colorcc/RingerGlyph;->play()V

    return-void

    :cond_0
    int-to-float p0, p1

    .line 6386
    invoke-virtual {v0, p0}, Ldev/colorcc/Motion$Value;->snap(F)V

    return-void
.end method
