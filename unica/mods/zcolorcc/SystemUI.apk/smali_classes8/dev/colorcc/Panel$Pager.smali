.class final Ldev/colorcc/Panel$Pager;
.super Landroid/widget/HorizontalScrollView;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Pager"
.end annotation


# instance fields
.field private final content:Landroid/widget/LinearLayout;

.field private final flatten:Ljava/lang/Runnable;

.field private flung:Z

.field pageCount:I

.field private pagesLayered:Z

.field private final snap:Ldev/colorcc/Motion$Value;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 3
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

    .line 9503
    iput-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    .line 9504
    invoke-direct {p0, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 9500
    iput v0, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    .line 9526
    new-instance v1, Ldev/colorcc/Panel$Pager$2;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Pager$2;-><init>(Ldev/colorcc/Panel$Pager;)V

    iput-object v1, p0, Ldev/colorcc/Panel$Pager;->flatten:Ljava/lang/Runnable;

    const/4 v1, 0x0

    .line 9505
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Pager;->setHorizontalScrollBarEnabled(Z)V

    const/4 v2, 0x2

    .line 9506
    invoke-virtual {p0, v2}, Ldev/colorcc/Panel$Pager;->setOverScrollMode(I)V

    .line 9507
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Pager;->setFillViewport(Z)V

    .line 9508
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Pager;->setClipChildren(Z)V

    .line 9509
    invoke-static {p2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p2

    iput-object p2, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    .line 9510
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v0}, Ldev/colorcc/Panel$Pager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 9511
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object p2, Ldev/colorcc/Logic$Spring;->PAGE:[F

    new-instance v0, Ldev/colorcc/Panel$Pager$3;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Pager$3;-><init>(Ldev/colorcc/Panel$Pager;)V

    invoke-virtual {p1, p2, v0}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    .line 9514
    new-instance p1, Ldev/colorcc/Panel$Pager$4;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$Pager$4;-><init>(Ldev/colorcc/Panel$Pager;)V

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Pager;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    return-void
.end method

.method private applyPageDepth(I)V
    .locals 7

    .line 9539
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 9540
    :goto_0
    iget-object v3, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 9541
    iget-object v3, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    int-to-float v4, v2

    int-to-float v5, p1

    int-to-float v6, v0

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    .line 9542
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v4}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v4

    const v5, 0x3f7d70a4    # 0.99f

    cmpl-float v5, v4, v5

    const/high16 v6, 0x3f800000    # 1.0f

    if-lez v5, :cond_0

    move v4, v6

    :cond_0
    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v4

    sub-float v5, v6, v5

    .line 9546
    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleX(F)V

    .line 9547
    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleY(F)V

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v4

    sub-float v5, v6, v5

    .line 9548
    invoke-virtual {v3, v5}, Landroid/view/View;->setAlpha(F)V

    cmpg-float v4, v4, v6

    if-gez v4, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    const/4 v4, 0x4

    .line 9549
    :goto_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic lambda$tileView$3(Ldev/colorcc/Panel$Disc;Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 9603
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getTileSpec"

    invoke-static {p1, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Disc;->style(Ljava/lang/String;)V

    return-void
.end method

.method private layerPages(Z)V
    .locals 5

    .line 9530
    iget-boolean v0, p0, Ldev/colorcc/Panel$Pager;->pagesLayered:Z

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 9531
    :cond_0
    iput-boolean p1, p0, Ldev/colorcc/Panel$Pager;->pagesLayered:Z

    const/4 v0, 0x0

    move v1, v0

    .line 9532
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 9533
    iget-object v2, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz p1, :cond_1

    const/4 v3, 0x2

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method private snapTo(I)V
    .locals 2

    .line 9650
    iget-object v0, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9651
    iget-object v0, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    iget v1, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result p0

    mul-int/2addr p1, p0

    int-to-float p0, p1

    invoke-virtual {v0, p0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method private tileView(Landroid/content/Context;Ljava/lang/Object;I)Landroid/view/View;
    .locals 8

    .line 9597
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 9598
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 9599
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 9600
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 9601
    new-instance v4, Ldev/colorcc/Panel$Disc;

    iget-object v1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    invoke-direct {v4, v1, p1, v2}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    const/4 v1, 0x0

    .line 9602
    invoke-virtual {v4, v1}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 9603
    iget-object v2, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    new-instance v3, Ldev/colorcc/Panel$Pager$0;

    invoke-direct {v3, v4, p2}, Ldev/colorcc/Panel$Pager$0;-><init>(Ldev/colorcc/Panel$Disc;Ljava/lang/Object;)V

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 9604
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x427c0000    # 63.0f

    invoke-static {v3, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iget-object v7, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 9605
    iget-object v2, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    const/4 v3, 0x2

    const/high16 v5, 0x41200000    # 10.0f

    const/4 v7, -0x1

    invoke-static {v2, p1, v5, v7, v3}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v3

    .line 9606
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 9607
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$13400(Ldev/colorcc/Panel;)Z

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x8

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 9609
    :cond_0
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 9610
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v7, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 9611
    iget-object v0, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 9612
    invoke-virtual {v6, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 9613
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1, v6, p2}, Ldev/colorcc/Panel;->access$10000(Ldev/colorcc/Panel;Landroid/view/View;Ljava/lang/Object;)V

    .line 9614
    new-instance v5, Ldev/colorcc/Panel$Body;

    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-direct {v5, p1, v6, p3}, Ldev/colorcc/Panel$Body;-><init>(Ldev/colorcc/Panel;Landroid/view/View;I)V

    .line 9615
    invoke-virtual {v5}, Ldev/colorcc/Panel$Body;->pressable()V

    .line 9616
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$1000(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 9617
    filled-new-array {v7}, [I

    move-result-object v2

    .line 9618
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Pager$1;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Pager$1;-><init>(Ldev/colorcc/Panel$Pager;[ILandroid/widget/TextView;Ldev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Body;Landroid/widget/LinearLayout;)V

    invoke-static {p1, p2, v0}, Ldev/colorcc/Panel;->access$10100(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V

    return-object v6
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 9664
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 9666
    iget-object v3, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15800(Ldev/colorcc/Panel;)I

    move-result v3

    if-nez v3, :cond_0

    .line 9667
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 9668
    iget-object v4, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$15800(Ldev/colorcc/Panel;)I

    move-result v4

    if-ne v4, v3, :cond_1

    .line 9669
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    .line 9672
    iget v3, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    if-le v3, v2, :cond_2

    .line 9673
    iput-boolean v1, p0, Ldev/colorcc/Panel$Pager;->flung:Z

    .line 9674
    iget-object v1, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9676
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eq v0, v2, :cond_3

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 9678
    :cond_3
    iget v0, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    if-le v0, v2, :cond_4

    iget-boolean v0, p0, Ldev/colorcc/Panel$Pager;->flung:Z

    if-nez v0, :cond_4

    .line 9679
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    .line 9680
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Pager;->snapTo(I)V

    :cond_4
    return p1
.end method

.method public fling(I)V
    .locals 3

    .line 9655
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 9656
    iput-boolean v0, p0, Ldev/colorcc/Panel$Pager;->flung:Z

    .line 9657
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result v1

    int-to-float p1, p1

    iget v2, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    invoke-static {v0, v1, p1, v2}, Ldev/colorcc/Logic;->pageAfterFling(IIFI)I

    move-result v0

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Pager;->snapTo(I)V

    .line 9659
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v0, v1

    .line 9660
    iget-object p0, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    neg-float v1, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->kick(F)V

    return-void
.end method

.method home()V
    .locals 2

    .line 9644
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getScrollX()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 9645
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    const/4 v0, 0x0

    .line 9646
    invoke-virtual {p0, v0, v0}, Ldev/colorcc/Panel$Pager;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Pager(FF)V
    .locals 0

    .line 9511
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$Pager;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Pager(Landroid/view/View;IIII)V
    .locals 0

    .line 9515
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result p1

    if-lez p1, :cond_0

    .line 9516
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$15700(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Dots;

    move-result-object p1

    iget p3, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    int-to-float p4, p2

    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getWidth()I

    move-result p5

    int-to-float p5, p5

    div-float/2addr p4, p5

    invoke-virtual {p1, p3, p4}, Ldev/colorcc/Panel$Dots;->set(IF)V

    .line 9517
    invoke-direct {p0, p2}, Ldev/colorcc/Panel$Pager;->applyPageDepth(I)V

    :cond_0
    const/4 p1, 0x1

    .line 9520
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Pager;->layerPages(Z)V

    .line 9521
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->flatten:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Pager;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 9522
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->flatten:Ljava/lang/Runnable;

    const-wide/16 p2, 0x78

    invoke-virtual {p0, p1, p2, p3}, Ldev/colorcc/Panel$Pager;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Panel$Pager()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 9526
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Pager;->layerPages(Z)V

    return-void
.end method

.method synthetic lambda$tileView$4$dev-colorcc-Panel$Pager([ILandroid/widget/TextView;Ldev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Body;Landroid/widget/LinearLayout;Ljava/lang/Object;)V
    .locals 5

    .line 9619
    invoke-static {p6}, Ldev/colorcc/Panel;->access$7100(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    .line 9620
    aget v2, p1, v1

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eq v2, v3, :cond_0

    if-eq v2, v0, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v1

    .line 9621
    :goto_0
    aput v0, p1, v1

    .line 9622
    const-string p1, "label"

    invoke-static {p6, p1}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {p2, v3}, Ldev/colorcc/Panel;->access$10300(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    if-eqz v2, :cond_1

    .line 9624
    iget-object p2, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$9500(Ldev/colorcc/Panel;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move v4, v1

    .line 9625
    :goto_1
    invoke-virtual {p3, p6, v4}, Ldev/colorcc/Panel$Disc;->render(Ljava/lang/Object;Z)V

    if-eqz v4, :cond_2

    .line 9627
    iget-boolean p2, p3, Ldev/colorcc/Panel$Disc;->ownAnimation:Z

    if-nez p2, :cond_2

    iget-object p2, p4, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    const/high16 p3, 0x40e00000    # 7.0f

    invoke-virtual {p2, p3}, Ldev/colorcc/Motion$Value;->kick(F)V

    .line 9628
    :cond_2
    invoke-static {p6, p1}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p5, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 9629
    iget-object p0, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    const/4 p1, 0x2

    if-ne v0, p1, :cond_3

    const-string p1, "on"

    goto :goto_2

    :cond_3
    const-string p1, "off"

    :goto_2
    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5, p0}, Landroid/widget/LinearLayout;->setStateDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 9687
    iget v0, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15800(Ldev/colorcc/Panel;)I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 9635
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    const/4 v1, 0x0

    .line 9636
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 9637
    iget-object v2, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 9639
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 9555
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/HorizontalScrollView;->onSizeChanged(IIII)V

    .line 9556
    new-instance p3, Landroid/graphics/Rect;

    neg-int p4, p2

    mul-int/lit8 p4, p4, 0x4

    mul-int/lit8 p2, p2, 0x5

    const/4 v0, 0x0

    invoke-direct {p3, v0, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, p3}, Ldev/colorcc/Panel$Pager;->setClipBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 9691
    iget v0, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method setTiles(Ljava/util/List;I)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .line 9560
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 9561
    iget-object v1, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v1, 0x0

    .line 9562
    iput-boolean v1, p0, Ldev/colorcc/Panel$Pager;->pagesLayered:Z

    .line 9563
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2, p2}, Ldev/colorcc/Logic;->pages(II)I

    move-result v2

    iput v2, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    .line 9564
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    div-int/lit8 v3, p2, 0x4

    iget-object v4, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$2500(Ldev/colorcc/Panel;)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    mul-int/2addr v4, v3

    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 9565
    invoke-virtual {p0}, Ldev/colorcc/Panel$Pager;->requestLayout()V

    move v2, v1

    .line 9566
    :goto_0
    iget v4, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    if-ge v2, v4, :cond_4

    .line 9567
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 9568
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 9569
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 9571
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 9572
    iget-object v5, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41d80000    # 27.0f

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    iget-object v7, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-virtual {v4, v5, v1, v6, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v5, 0x4

    if-nez v2, :cond_0

    move v6, v1

    goto :goto_1

    :cond_0
    move v6, v5

    .line 9574
    :goto_1
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 9575
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->forceHasOverlappingRendering(Z)V

    move v6, v1

    :goto_2
    if-ge v6, v3, :cond_3

    .line 9577
    invoke-static {v0}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    move v8, v1

    :goto_3
    if-ge v8, v5, :cond_2

    mul-int v9, v2, p2

    mul-int/lit8 v10, v6, 0x4

    add-int/2addr v9, v10

    add-int/2addr v9, v8

    .line 9581
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_1

    .line 9582
    invoke-interface {p1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    iget-object v10, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v10}, Ldev/colorcc/Panel;->access$2800(Ldev/colorcc/Panel;)I

    move-result v10

    mul-int/lit8 v11, v6, 0x3

    add-int/2addr v10, v11

    add-int/2addr v10, v8

    invoke-direct {p0, v0, v9, v10}, Ldev/colorcc/Panel$Pager;->tileView(Landroid/content/Context;Ljava/lang/Object;I)Landroid/view/View;

    move-result-object v9

    goto :goto_4

    :cond_1
    new-instance v9, Landroid/widget/Space;

    invoke-direct {v9, v0}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    :goto_4
    neg-int v10, v8

    int-to-float v10, v10

    .line 9584
    invoke-virtual {v9, v10}, Landroid/view/View;->setTranslationZ(F)V

    .line 9585
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11}, Ldev/colorcc/Panel;->access$2500(Ldev/colorcc/Panel;)I

    move-result v12

    int-to-float v12, v12

    invoke-static {v11, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v1, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_2
    neg-int v8, v6

    int-to-float v8, v8

    .line 9587
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setTranslationZ(F)V

    .line 9588
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 9590
    :cond_3
    iget-object v5, p0, Ldev/colorcc/Panel$Pager;->content:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 9592
    :cond_4
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->snap:Ldev/colorcc/Motion$Value;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9593
    iget-object p1, p0, Ldev/colorcc/Panel$Pager;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$15700(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Dots;

    move-result-object p1

    iget p0, p0, Ldev/colorcc/Panel$Pager;->pageCount:I

    invoke-virtual {p1, p0, p2}, Ldev/colorcc/Panel$Dots;->set(IF)V

    return-void
.end method
