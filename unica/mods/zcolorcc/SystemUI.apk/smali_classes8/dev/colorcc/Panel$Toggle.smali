.class final Ldev/colorcc/Panel$Toggle;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Toggle"
.end annotation


# instance fields
.field private final on:Ldev/colorcc/Motion$Value;

.field private final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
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

    .line 5035
    iput-object p1, p0, Ldev/colorcc/Panel$Toggle;->this$0:Ldev/colorcc/Panel;

    .line 5036
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 5032
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Ldev/colorcc/Panel$Toggle;->paint:Landroid/graphics/Paint;

    .line 5037
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Toggle;->setClickable(Z)V

    .line 5038
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object p2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    new-instance v0, Ldev/colorcc/Panel$Toggle$0;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Toggle$0;-><init>(Ldev/colorcc/Panel$Toggle;)V

    invoke-virtual {p1, p2, v0}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Toggle;->on:Ldev/colorcc/Motion$Value;

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$dev-colorcc-Panel$Toggle(FF)V
    .locals 0

    .line 5038
    invoke-virtual {p0}, Ldev/colorcc/Panel$Toggle;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 5047
    invoke-virtual {p0}, Ldev/colorcc/Panel$Toggle;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Toggle;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Ldev/colorcc/Panel$Toggle;->on:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    .line 5048
    iget-object v1, p0, Ldev/colorcc/Panel$Toggle;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Ldev/colorcc/Panel$Toggle;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v2

    const v3, 0x40ffffff    # 7.9999995f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v6, p0, Ldev/colorcc/Panel$Toggle;->this$0:Ldev/colorcc/Panel;

    const v7, -0xea9a18

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v0, v3, v6}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40000000    # 2.0f

    div-float v6, v5, v0

    .line 5049
    iget-object v8, p0, Ldev/colorcc/Panel$Toggle;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v7, v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    const p1, 0x3df5c28f    # 0.12f

    mul-float/2addr v5, p1

    sub-float p1, v6, v5

    .line 5051
    iget-object v2, p0, Ldev/colorcc/Panel$Toggle;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    add-float v2, v5, p1

    .line 5052
    iget-object v3, p0, Ldev/colorcc/Panel$Toggle;->on:Ldev/colorcc/Motion$Value;

    invoke-virtual {v3}, Ldev/colorcc/Motion$Value;->value()F

    move-result v3

    mul-float/2addr v5, v0

    sub-float/2addr v4, v5

    mul-float/2addr v0, p1

    sub-float/2addr v4, v0

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object p0, p0, Ldev/colorcc/Panel$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, p1, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method set(ZZ)V
    .locals 2

    .line 5043
    iget-object p0, p0, Ldev/colorcc/Panel$Toggle;->on:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 5042
    :goto_0
    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void

    :cond_1
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    .line 5043
    :goto_1
    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->snap(F)V

    return-void
.end method
