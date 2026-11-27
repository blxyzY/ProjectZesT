.class final Ldev/colorcc/Panel$ArtTint;
.super Landroid/graphics/drawable/Drawable;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ArtTint"
.end annotation


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final corner:F

.field private final even:Z

.field private final fade:Ldev/colorcc/Motion$Value;

.field private from:[I

.field private mix:F

.field private final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private to:[I


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;F)V
    .locals 1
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

    const/4 v0, 0x0

    .line 6613
    invoke-direct {p0, p1, p2, v0}, Ldev/colorcc/Panel$ArtTint;-><init>(Ldev/colorcc/Panel;FZ)V

    return-void
.end method

.method constructor <init>(Ldev/colorcc/Panel;FZ)V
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

    .line 6616
    iput-object p1, p0, Ldev/colorcc/Panel$ArtTint;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 6601
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/colorcc/Panel$ArtTint;->paint:Landroid/graphics/Paint;

    .line 6602
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 6603
    filled-new-array {v0, v0}, [I

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$ArtTint;->from:[I

    .line 6604
    filled-new-array {v0, v0}, [I

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$ArtTint;->to:[I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 6605
    iput v0, p0, Ldev/colorcc/Panel$ArtTint;->mix:F

    .line 6607
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object v0, Ldev/colorcc/Logic$Spring;->FLOOD:[F

    new-instance v1, Ldev/colorcc/Panel$ArtTint$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$ArtTint$0;-><init>(Ldev/colorcc/Panel$ArtTint;)V

    invoke-virtual {p1, v0, v1}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$ArtTint;->fade:Ldev/colorcc/Motion$Value;

    .line 6617
    iput p2, p0, Ldev/colorcc/Panel$ArtTint;->corner:F

    .line 6618
    iput-boolean p3, p0, Ldev/colorcc/Panel$ArtTint;->even:Z

    return-void
.end method

.method private current()[I
    .locals 5

    .line 6638
    iget-object v0, p0, Ldev/colorcc/Panel$ArtTint;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v0

    iget v1, p0, Ldev/colorcc/Panel$ArtTint;->mix:F

    iget-object v2, p0, Ldev/colorcc/Panel$ArtTint;->from:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, p0, Ldev/colorcc/Panel$ArtTint;->to:[I

    aget v3, v4, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$ArtTint;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v1

    iget v2, p0, Ldev/colorcc/Panel$ArtTint;->mix:F

    iget-object v3, p0, Ldev/colorcc/Panel$ArtTint;->from:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Ldev/colorcc/Panel$ArtTint;->to:[I

    aget p0, p0, v4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, v2, v3, p0}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method private faded(IF)I
    .locals 0

    ushr-int/lit8 p0, p1, 0x18

    int-to-float p0, p0

    mul-float/2addr p0, p2

    .line 6662
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p0, p0, 0x18

    const p2, 0xffffff

    and-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 6642
    invoke-direct {p0}, Ldev/colorcc/Panel$ArtTint;->current()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 6643
    aget v2, v0, v1

    ushr-int/lit8 v2, v2, 0x18

    const/4 v3, 0x1

    if-nez v2, :cond_0

    aget v2, v0, v3

    ushr-int/lit8 v2, v2, 0x18

    if-nez v2, :cond_0

    return-void

    .line 6644
    :cond_0
    iget-object v2, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    invoke-virtual {p0}, Ldev/colorcc/Panel$ArtTint;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 6645
    iget-boolean v2, p0, Ldev/colorcc/Panel$ArtTint;->even:Z

    if-eqz v2, :cond_1

    .line 6649
    iget-object v2, p0, Ldev/colorcc/Panel$ArtTint;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    iget v6, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    iget v8, v5, Landroid/graphics/RectF;->bottom:F

    aget v1, v0, v1

    const v5, 0x3e6147ae    # 0.22f

    invoke-direct {p0, v1, v5}, Ldev/colorcc/Panel$ArtTint;->faded(IF)I

    move-result v9

    aget v0, v0, v3

    .line 6650
    invoke-direct {p0, v0, v5}, Ldev/colorcc/Panel$ArtTint;->faded(IF)I

    move-result v10

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 6649
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 6651
    iget-object v0, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    iget v1, p0, Ldev/colorcc/Panel$ArtTint;->corner:F

    iget-object p0, p0, Ldev/colorcc/Panel$ArtTint;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void

    .line 6655
    :cond_1
    aget v2, v0, v1

    const/4 v4, 0x0

    invoke-direct {p0, v2, v4}, Ldev/colorcc/Panel$ArtTint;->faded(IF)I

    move-result v2

    aget v1, v0, v1

    const v4, 0x3e99999a    # 0.3f

    invoke-direct {p0, v1, v4}, Ldev/colorcc/Panel$ArtTint;->faded(IF)I

    move-result v1

    aget v5, v0, v3

    const v6, 0x3f333333    # 0.7f

    invoke-direct {p0, v5, v6}, Ldev/colorcc/Panel$ArtTint;->faded(IF)I

    move-result v5

    iget-object v6, p0, Ldev/colorcc/Panel$ArtTint;->this$0:Ldev/colorcc/Panel;

    .line 6656
    invoke-static {v6}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v6

    aget v7, v0, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget v0, v0, v3

    const v3, 0xffffff

    or-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v4, v7, v0}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    filled-new-array {v2, v1, v5, v0}, [I

    move-result-object v11

    .line 6657
    iget-object v0, p0, Ldev/colorcc/Panel$ArtTint;->paint:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    iget-object v1, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    iget v8, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    iget v10, v1, Landroid/graphics/RectF;->bottom:F

    invoke-static {}, Ldev/colorcc/Panel;->access$11100()[F

    move-result-object v12

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 6658
    iget-object v0, p0, Ldev/colorcc/Panel$ArtTint;->box:Landroid/graphics/RectF;

    iget v1, p0, Ldev/colorcc/Panel$ArtTint;->corner:F

    iget-object p0, p0, Ldev/colorcc/Panel$ArtTint;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$ArtTint(FF)V
    .locals 0

    .line 6608
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$ArtTint;->mix:F

    .line 6609
    invoke-virtual {p0}, Ldev/colorcc/Panel$ArtTint;->invalidateSelf()V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method show([I)V
    .locals 7

    const/4 v0, 0x2

    const/4 v1, 0x1

    const v2, 0xffffff

    const/4 v3, 0x0

    if-nez p1, :cond_0

    .line 6622
    new-array p1, v0, [I

    aput v3, p1, v3

    aput v3, p1, v1

    goto :goto_0

    .line 6623
    :cond_0
    new-array v4, v0, [I

    aget v5, p1, v3

    and-int/2addr v5, v2

    const/high16 v6, -0x10000000

    or-int/2addr v5, v6

    aput v5, v4, v3

    aget p1, p1, v1

    and-int/2addr p1, v2

    or-int/2addr p1, v6

    aput p1, v4, v1

    move-object p1, v4

    .line 6624
    :goto_0
    iget-object v1, p0, Ldev/colorcc/Panel$ArtTint;->to:[I

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 6625
    :cond_1
    invoke-direct {p0}, Ldev/colorcc/Panel$ArtTint;->current()[I

    move-result-object v1

    :goto_1
    if-ge v3, v0, :cond_4

    .line 6628
    aget v4, v1, v3

    ushr-int/lit8 v4, v4, 0x18

    if-nez v4, :cond_2

    aget v4, p1, v3

    and-int/2addr v4, v2

    aput v4, v1, v3

    .line 6629
    :cond_2
    aget v4, p1, v3

    ushr-int/lit8 v4, v4, 0x18

    if-nez v4, :cond_3

    aget v4, v1, v3

    and-int/2addr v4, v2

    aput v4, p1, v3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 6631
    :cond_4
    iput-object v1, p0, Ldev/colorcc/Panel$ArtTint;->from:[I

    .line 6632
    iput-object p1, p0, Ldev/colorcc/Panel$ArtTint;->to:[I

    .line 6633
    iget-object p1, p0, Ldev/colorcc/Panel$ArtTint;->fade:Ldev/colorcc/Motion$Value;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 6634
    iget-object p0, p0, Ldev/colorcc/Panel$ArtTint;->fade:Ldev/colorcc/Motion$Value;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method
