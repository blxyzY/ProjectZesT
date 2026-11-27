.class final Ldev/colorcc/Panel$Body;
.super Ljava/lang/Object;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Body"
.end annotation


# instance fields
.field final drop:Ldev/colorcc/Motion$Value;

.field private goal:F

.field header:Z

.field in:[F

.field private layered:Z

.field order:I

.field final piece:Ldev/colorcc/SideSlide$Piece;

.field final press:Ldev/colorcc/Motion$Value;

.field private releaseAtDepth:Z

.field row:I

.field private side:F

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private tuned:[F

.field final view:Landroid/view/View;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/view/View;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 3284
    iput-object p1, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3e75c28f    # 0.24f

    const v1, 0x3ec28f5c    # 0.38f

    .line 3275
    invoke-static {v0, v1}, Ldev/colorcc/Logic$Spring;->of(FF)[F

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$Body;->in:[F

    const/high16 v0, -0x40800000    # -1.0f

    .line 3277
    iput v0, p0, Ldev/colorcc/Panel$Body;->goal:F

    .line 3281
    new-instance v0, Ldev/colorcc/SideSlide$Piece;

    invoke-direct {v0}, Ldev/colorcc/SideSlide$Piece;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$Body;->piece:Ldev/colorcc/SideSlide$Piece;

    .line 3285
    iput-object p2, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    .line 3286
    iput p3, p0, Ldev/colorcc/Panel$Body;->order:I

    const/4 p3, 0x0

    .line 3288
    invoke-virtual {p2, p3}, Landroid/view/View;->forceHasOverlappingRendering(Z)V

    .line 3289
    invoke-static {p1}, Ldev/colorcc/Panel;->access$4900(Ldev/colorcc/Panel;)Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3290
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p2

    iget-object p3, p0, Ldev/colorcc/Panel$Body;->in:[F

    new-instance v1, Ldev/colorcc/Panel$Body$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Body$0;-><init>(Ldev/colorcc/Panel$Body;)V

    invoke-virtual {p2, p3, v1}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p2

    iput-object p2, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    .line 3292
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5100(Ldev/colorcc/Panel;)Ldev/colorcc/SideSlide;

    move-result-object p2

    invoke-virtual {p2, v0}, Ldev/colorcc/SideSlide;->adopt(Ldev/colorcc/SideSlide$Piece;)V

    .line 3293
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object p2, Ldev/colorcc/Logic$Spring;->PRESS:[F

    new-instance p3, Ldev/colorcc/Panel$Body$1;

    invoke-direct {p3, p0}, Ldev/colorcc/Panel$Body$1;-><init>(Ldev/colorcc/Panel$Body;)V

    invoke-virtual {p1, p2, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    .line 3297
    invoke-virtual {p0}, Ldev/colorcc/Panel$Body;->apply()V

    return-void
.end method

.method private release()V
    .locals 2

    const/4 v0, 0x0

    .line 3386
    iput-boolean v0, p0, Ldev/colorcc/Panel$Body;->releaseAtDepth:Z

    .line 3387
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    sget-object v1, Ldev/colorcc/Logic$Spring;->PRESS_OUT:[F

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->tune([F)V

    .line 3388
    iget-object p0, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method


# virtual methods
.method aim()V
    .locals 5

    .line 3321
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {v0}, Ldev/colorcc/Panel;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3322
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 3323
    iget-object v3, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    :goto_0
    if-eqz v3, :cond_2

    iget-object v4, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    if-eq v3, v4, :cond_2

    .line 3324
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v0, v4

    .line 3325
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    .line 3326
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 3327
    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_1

    check-cast v3, Landroid/view/View;

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    goto :goto_0

    .line 3329
    :cond_2
    iget-object v3, p0, Ldev/colorcc/Panel$Body;->piece:Ldev/colorcc/SideSlide$Piece;

    iput v0, v3, Ldev/colorcc/SideSlide$Piece;->centerY:F

    .line 3330
    iget-object v3, p0, Ldev/colorcc/Panel$Body;->piece:Ldev/colorcc/SideSlide$Piece;

    iget-object v4, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    sub-float/2addr v0, v4

    iput v0, v3, Ldev/colorcc/SideSlide$Piece;->topY:F

    .line 3332
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {v0}, Ldev/colorcc/Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v2, v0

    sub-float/2addr v2, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/colorcc/Panel$Body;->side:F

    .line 3333
    invoke-virtual {p0}, Ldev/colorcc/Panel$Body;->apply()V

    return-void
.end method

.method apply()V
    .locals 10

    .line 3337
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, v1, v0

    const v3, 0x3e23d70c    # 0.16000003f

    mul-float/2addr v3, v0

    const v4, 0x3f570a3d    # 0.84f

    add-float/2addr v3, v4

    .line 3338
    iget-object v4, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    invoke-virtual {v4}, Ldev/colorcc/Motion$Value;->value()F

    move-result v4

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, v5

    sub-float v4, v1, v4

    mul-float/2addr v3, v4

    .line 3340
    iget-object v4, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    invoke-virtual {v4}, Ldev/colorcc/Motion$Value;->velocity()F

    move-result v4

    const v5, 0x3b03126f    # 0.002f

    mul-float/2addr v4, v5

    .line 3342
    iget-object v5, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    invoke-virtual {v5}, Ldev/colorcc/Motion$Value;->velocity()F

    move-result v5

    const v6, 0x3c449ba6    # 0.012f

    const v7, 0x3df5c28f    # 0.12f

    invoke-static {v5, v6, v7}, Ldev/colorcc/Logic;->stretch(FFF)F

    move-result v5

    neg-float v6, v2

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3f19999a    # 0.6f

    mul-float/2addr v7, v8

    sub-float/2addr v5, v7

    .line 3343
    iget-object v7, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    add-float v8, v4, v1

    mul-float/2addr v8, v3

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v9, v5

    sub-float v9, v1, v9

    mul-float/2addr v8, v9

    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleX(F)V

    .line 3344
    iget-object v7, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    sub-float v4, v1, v4

    mul-float/2addr v3, v4

    add-float/2addr v5, v1

    mul-float/2addr v3, v5

    invoke-virtual {v7, v3}, Landroid/view/View;->setScaleY(F)V

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v0, v3

    .line 3347
    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    .line 3348
    iget-object v3, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    iget-object v4, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$3200(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v4

    if-ne v3, v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$5300(Ldev/colorcc/Panel;)Ldev/colorcc/Motion$Value;

    move-result-object v4

    invoke-virtual {v4}, Ldev/colorcc/Motion$Value;->value()F

    move-result v4

    invoke-static {v4}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v4

    sub-float/2addr v1, v4

    :goto_0
    mul-float/2addr v0, v1

    invoke-virtual {v3, v0}, Landroid/view/View;->setAlpha(F)V

    .line 3351
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    iget v1, p0, Ldev/colorcc/Panel$Body;->side:F

    neg-float v1, v1

    iget-object v3, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    mul-float/2addr v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 3352
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    iget-boolean v1, p0, Ldev/colorcc/Panel$Body;->header:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x41800000    # 16.0f

    goto :goto_1

    :cond_1
    iget v1, p0, Ldev/colorcc/Panel$Body;->row:I

    int-to-float v1, v1

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x42100000    # 36.0f

    add-float/2addr v1, v2

    :goto_1
    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    int-to-float v0, v0

    .line 3354
    iget-object v1, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$5400(Ldev/colorcc/Panel;)Ldev/colorcc/Motion$Value;

    move-result-object v1

    invoke-virtual {v1}, Ldev/colorcc/Motion$Value;->value()F

    move-result v1

    iget-object v2, p0, Ldev/colorcc/Panel$Body;->piece:Ldev/colorcc/SideSlide$Piece;

    iget v2, v2, Ldev/colorcc/SideSlide$Piece;->centerY:F

    iget-object v3, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {v3}, Ldev/colorcc/Panel;->getHeight()I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v2

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v2, v3

    const v3, 0x3eb33333    # 0.35f

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    .line 3355
    iget-object v2, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    mul-float/2addr v6, v0

    add-float/2addr v6, v1

    invoke-virtual {v2, v6}, Landroid/view/View;->setTranslationY(F)V

    .line 3357
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->running()Z

    move-result v0

    .line 3358
    iget-boolean v1, p0, Ldev/colorcc/Panel$Body;->layered:Z

    if-eq v0, v1, :cond_5

    .line 3359
    iput-boolean v0, p0, Ldev/colorcc/Panel$Body;->layered:Z

    .line 3361
    iget-object v1, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    iget-object v2, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$3200(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v2

    if-ne v1, v2, :cond_2

    iget-object p0, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object p0

    goto :goto_2

    :cond_2
    iget-object v1, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    iget-object v2, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$3300(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v2

    if-ne v1, v2, :cond_3

    iget-object p0, p0, Ldev/colorcc/Panel$Body;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$5500(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object p0

    goto :goto_2

    :cond_3
    iget-object p0, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    :goto_2
    if-eqz v0, :cond_4

    const/4 v0, 0x2

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_3
    const/4 v1, 0x0

    .line 3362
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_5
    return-void
.end method

.method follow(F)V
    .locals 2

    .line 3309
    iget v0, p0, Ldev/colorcc/Panel$Body;->goal:F

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    return-void

    :cond_0
    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    .line 3310
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->in:[F

    goto :goto_0

    :cond_1
    invoke-static {}, Ldev/colorcc/Panel;->access$5200()[F

    move-result-object v0

    .line 3311
    :goto_0
    iput p1, p0, Ldev/colorcc/Panel$Body;->goal:F

    .line 3312
    iget-object v1, p0, Ldev/colorcc/Panel$Body;->tuned:[F

    if-eq v0, v1, :cond_2

    .line 3313
    iput-object v0, p0, Ldev/colorcc/Panel$Body;->tuned:[F

    .line 3314
    iget-object v1, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1, v0}, Ldev/colorcc/Motion$Value;->tune([F)V

    .line 3316
    :cond_2
    iget-object p0, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Body(FF)V
    .locals 0

    .line 3290
    invoke-virtual {p0}, Ldev/colorcc/Panel$Body;->apply()V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Body(FF)V
    .locals 0

    .line 3294
    iget-boolean p2, p0, Ldev/colorcc/Panel$Body;->releaseAtDepth:Z

    if-eqz p2, :cond_0

    const p2, 0x3f19999a    # 0.6f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_0

    invoke-direct {p0}, Ldev/colorcc/Panel$Body;->release()V

    .line 3295
    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Body;->apply()V

    return-void
.end method

.method synthetic lambda$pressable$2$dev-colorcc-Panel$Body(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 3368
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    .line 3370
    iput-boolean p2, p0, Ldev/colorcc/Panel$Body;->releaseAtDepth:Z

    .line 3372
    iget-object p1, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    sget-object v0, Ldev/colorcc/Logic$Spring;->PRESS_IN:[F

    invoke-virtual {p1, v0}, Ldev/colorcc/Motion$Value;->tune([F)V

    .line 3373
    iget-object p0, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 3375
    invoke-direct {p0}, Ldev/colorcc/Panel$Body;->release()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 3378
    iget-object p1, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    const v1, 0x3f19999a    # 0.6f

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_2

    invoke-direct {p0}, Ldev/colorcc/Panel$Body;->release()V

    goto :goto_0

    .line 3379
    :cond_2
    iput-boolean v0, p0, Ldev/colorcc/Panel$Body;->releaseAtDepth:Z

    :cond_3
    :goto_0
    return p2
.end method

.method place(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 3302
    :goto_0
    iput p1, p0, Ldev/colorcc/Panel$Body;->goal:F

    .line 3303
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->drop:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 3304
    invoke-virtual {p0}, Ldev/colorcc/Panel$Body;->apply()V

    return-void
.end method

.method pressable()V
    .locals 2

    .line 3367
    iget-object v0, p0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    new-instance v1, Ldev/colorcc/Panel$Body$2;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Body$2;-><init>(Ldev/colorcc/Panel$Body;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
