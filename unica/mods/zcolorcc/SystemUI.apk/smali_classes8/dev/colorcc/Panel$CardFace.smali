.class final Ldev/colorcc/Panel$CardFace;
.super Landroid/view/ViewGroup;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CardFace"
.end annotation


# instance fields
.field private final back:Ldev/colorcc/Glass;

.field private final disc:Ldev/colorcc/Panel$Disc;

.field fill:Z

.field private final name:Landroid/widget/TextView;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;Ldev/colorcc/Panel$Disc;Ljava/lang/String;)V
    .locals 6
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

    .line 8955
    iput-object p1, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    .line 8956
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 8953
    new-instance v0, Ldev/colorcc/Glass;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v1, -0x40800000    # -1.0f

    const v2, 0x1affffff

    const v3, 0x1affffff

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    iput-object v0, p0, Ldev/colorcc/Panel$CardFace;->back:Ldev/colorcc/Glass;

    .line 8957
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$CardFace;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8958
    iput-object p3, p0, Ldev/colorcc/Panel$CardFace;->disc:Ldev/colorcc/Panel$Disc;

    .line 8959
    invoke-virtual {p0, p3}, Ldev/colorcc/Panel$CardFace;->addView(Landroid/view/View;)V

    const/4 p3, -0x1

    const/4 v0, 0x1

    const/high16 v1, 0x41400000    # 12.0f

    .line 8960
    invoke-static {p1, p2, v1, p3, v0}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    .line 8961
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8962
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$CardFace;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$15400(Ldev/colorcc/Panel$CardFace;)Landroid/widget/TextView;
    .locals 0

    .line 8949
    iget-object p0, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    return-object p0
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 3

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 8979
    iget-object p1, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iget-object p2, p0, Ldev/colorcc/Panel$CardFace;->disc:Ldev/colorcc/Panel$Disc;

    invoke-virtual {p2}, Ldev/colorcc/Panel$Disc;->getMeasuredWidth()I

    move-result p2

    .line 8980
    iget-object p3, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getVisibility()I

    move-result p3

    if-nez p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    if-eqz p3, :cond_1

    move p4, p1

    goto :goto_1

    :cond_1
    sub-int/2addr p4, p2

    .line 8981
    div-int/lit8 p4, p4, 0x2

    .line 8982
    :goto_1
    iget-object v0, p0, Ldev/colorcc/Panel$CardFace;->disc:Ldev/colorcc/Panel$Disc;

    sub-int v1, p5, p2

    div-int/lit8 v1, v1, 0x2

    add-int v2, p4, p2

    add-int/2addr p2, p5

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {v0, p4, v1, v2, p2}, Ldev/colorcc/Panel$Disc;->layout(IIII)V

    if-nez p3, :cond_2

    return-void

    :cond_2
    add-int/2addr v2, p1

    .line 8984
    iget-object p1, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    add-int/2addr v2, p1

    iget-object p1, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result p1

    .line 8985
    iget-object p0, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    sub-int p2, p5, p1

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, v2

    add-int/2addr p5, p1

    div-int/lit8 p5, p5, 0x2

    invoke-virtual {p0, v2, p2, p3, p5}, Landroid/widget/TextView;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 8966
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    .line 8968
    iget-boolean v1, p0, Ldev/colorcc/Panel$CardFace;->fill:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    int-to-float v3, p1

    int-to-float v4, p2

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v5

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v1, :cond_2

    if-eqz v3, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 8969
    :cond_1
    iget-object v1, p0, Ldev/colorcc/Panel$CardFace;->back:Ldev/colorcc/Glass;

    :goto_1
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$CardFace;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8970
    :cond_2
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_3
    mul-int/lit8 v3, v0, 0x2

    sub-int/2addr v1, v3

    iget-object v3, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42180000    # 38.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 8971
    :goto_2
    iget-object v3, p0, Ldev/colorcc/Panel$CardFace;->disc:Ldev/colorcc/Panel$Disc;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v1, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    invoke-static {v1, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-virtual {v3, v5, v4}, Ldev/colorcc/Panel$Disc;->measure(II)V

    sub-int v1, p1, v1

    mul-int/lit8 v0, v0, 0x3

    sub-int/2addr v1, v0

    .line 8972
    iget-object v0, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    sub-int/2addr v1, v0

    .line 8973
    iget-object v0, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    iget-object v3, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    if-lt v1, v3, :cond_4

    move v3, v2

    goto :goto_3

    :cond_4
    const/16 v3, 0x8

    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8974
    iget-object v0, p0, Ldev/colorcc/Panel$CardFace;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    if-lt v1, v0, :cond_5

    iget-object v0, p0, Ldev/colorcc/Panel$CardFace;->name:Landroid/widget/TextView;

    const/high16 v3, -0x80000000

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->measure(II)V

    .line 8975
    :cond_5
    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$CardFace;->setMeasuredDimension(II)V

    return-void
.end method
