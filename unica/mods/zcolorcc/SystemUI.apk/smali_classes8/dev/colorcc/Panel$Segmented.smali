.class final Ldev/colorcc/Panel$Segmented;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Segmented"
.end annotation


# instance fields
.field private final at:Ldev/colorcc/Motion$Value;

.field private final options:[Landroid/widget/TextView;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private final thumb:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$-5bME6FGsapMTkYg1FxUg0m8DP8(Ldev/colorcc/Panel$Segmented;FF)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Segmented;->place(FF)V

    return-void
.end method

.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 9069
    iput-object p1, p0, Ldev/colorcc/Panel$Segmented;->this$0:Ldev/colorcc/Panel;

    .line 9070
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 9071
    new-instance v0, Ldev/colorcc/Glass;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v1, -0x40800000    # -1.0f

    const v2, 0x1affffff

    const v3, 0x1affffff

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v0}, Ldev/colorcc/Glass;->recessed()Ldev/colorcc/Glass;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Segmented;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 9072
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/colorcc/Panel$Segmented;->thumb:Landroid/view/View;

    .line 9073
    new-instance v1, Ldev/colorcc/Glass;

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v2, -0x40800000    # -1.0f

    const v3, -0x5000001

    const v4, -0x5000001

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 9074
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Segmented;->addView(Landroid/view/View;)V

    .line 9075
    invoke-static {p2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 9076
    array-length v1, p3

    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, p0, Ldev/colorcc/Panel$Segmented;->options:[Landroid/widget/TextView;

    const/4 v1, 0x0

    move v2, v1

    .line 9077
    :goto_0
    array-length v3, p3

    const/4 v4, -0x1

    if-ge v2, v3, :cond_0

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v5, 0x1

    .line 9079
    invoke-static {p1, p2, v3, v4, v5}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v3

    .line 9080
    aget-object v5, p3, v2

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v5, 0x11

    .line 9081
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 9082
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 9083
    new-instance v5, Ldev/colorcc/Panel$Segmented$0;

    invoke-direct {v5, p0, p4, v2}, Ldev/colorcc/Panel$Segmented$0;-><init>(Ldev/colorcc/Panel$Segmented;Ljava/util/function/IntConsumer;I)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 9084
    iget-object v5, p0, Ldev/colorcc/Panel$Segmented;->options:[Landroid/widget/TextView;

    aput-object v3, v5, v2

    .line 9085
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9087
    :cond_0
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p2}, Ldev/colorcc/Panel$Segmented;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 9088
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object p2, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance p3, Ldev/colorcc/Panel$Segmented$1;

    invoke-direct {p3, p0}, Ldev/colorcc/Panel$Segmented$1;-><init>(Ldev/colorcc/Panel$Segmented;)V

    invoke-virtual {p1, p2, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Segmented;->at:Ldev/colorcc/Motion$Value;

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/util/function/IntConsumer;I)V
    .locals 0

    .line 9083
    invoke-interface {p0, p1}, Ljava/util/function/IntConsumer;->accept(I)V

    return-void
.end method

.method private place(FF)V
    .locals 6

    .line 9098
    iget-object v0, p0, Ldev/colorcc/Panel$Segmented;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Segmented;->getWidth()I

    move-result v1

    mul-int/lit8 v2, v0, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Ldev/colorcc/Panel$Segmented;->options:[Landroid/widget/TextView;

    array-length v2, v2

    div-int/2addr v1, v2

    if-gtz v1, :cond_0

    goto :goto_1

    .line 9100
    :cond_0
    iget-object v2, p0, Ldev/colorcc/Panel$Segmented;->thumb:Landroid/view/View;

    int-to-float v0, v0

    int-to-float v1, v1

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    invoke-virtual {v2, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 9102
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v0, 0x3d4ccccd    # 0.05f

    mul-float/2addr p2, v0

    const v0, 0x3e99999a    # 0.3f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 9103
    iget-object v1, p0, Ldev/colorcc/Panel$Segmented;->thumb:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    add-float v3, p2, v2

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleX(F)V

    .line 9104
    iget-object v1, p0, Ldev/colorcc/Panel$Segmented;->thumb:Landroid/view/View;

    mul-float/2addr p2, v0

    sub-float p2, v2, p2

    invoke-virtual {v1, p2}, Landroid/view/View;->setScaleY(F)V

    const/4 p2, 0x0

    .line 9105
    :goto_0
    iget-object v0, p0, Ldev/colorcc/Panel$Segmented;->options:[Landroid/widget/TextView;

    array-length v1, v0

    if-ge p2, v1, :cond_1

    .line 9106
    aget-object v0, v0, p2

    iget-object v1, p0, Ldev/colorcc/Panel$Segmented;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v1

    int-to-float v3, p2

    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    sub-float v3, v2, v3

    invoke-static {v3}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v3

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, -0xdfdfd8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method choose(IZ)V
    .locals 1

    .line 9093
    iget-object v0, p0, Ldev/colorcc/Panel$Segmented;->at:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_0

    int-to-float p1, p1

    .line 9092
    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    .line 9093
    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9094
    :goto_0
    iget-object p1, p0, Ldev/colorcc/Panel$Segmented;->at:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    iget-object p2, p0, Ldev/colorcc/Panel$Segmented;->at:Ldev/colorcc/Motion$Value;

    invoke-virtual {p2}, Ldev/colorcc/Motion$Value;->velocity()F

    move-result p2

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Segmented;->place(FF)V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Segmented(Ljava/util/function/IntConsumer;ILandroid/view/View;)V
    .locals 0

    .line 9083
    iget-object p0, p0, Ldev/colorcc/Panel$Segmented;->this$0:Ldev/colorcc/Panel;

    new-instance p3, Ldev/colorcc/Panel$Segmented$2;

    invoke-direct {p3, p1, p2}, Ldev/colorcc/Panel$Segmented$2;-><init>(Ljava/util/function/IntConsumer;I)V

    invoke-static {p0, p3}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 9111
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 9112
    iget-object p1, p0, Ldev/colorcc/Panel$Segmented;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    sub-int/2addr p4, p2

    mul-int/lit8 p2, p1, 0x2

    sub-int/2addr p4, p2

    iget-object p2, p0, Ldev/colorcc/Panel$Segmented;->options:[Landroid/widget/TextView;

    array-length p2, p2

    div-int/2addr p4, p2

    .line 9113
    iget-object p2, p0, Ldev/colorcc/Panel$Segmented;->thumb:Landroid/view/View;

    sub-int/2addr p5, p3

    sub-int/2addr p5, p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1, p4, p5}, Landroid/view/View;->layout(IIII)V

    .line 9114
    iget-object p1, p0, Ldev/colorcc/Panel$Segmented;->at:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Segmented;->place(FF)V

    return-void
.end method
