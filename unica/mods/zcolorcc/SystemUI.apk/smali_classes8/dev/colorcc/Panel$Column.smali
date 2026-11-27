.class final Ldev/colorcc/Panel$Column;
.super Landroid/widget/LinearLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Column"
.end annotation


# instance fields
.field private final fade:Landroid/graphics/Paint;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private underHeader:Z


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 0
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

    .line 804
    iput-object p1, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    .line 805
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 801
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Column;->fade:Landroid/graphics/Paint;

    .line 806
    new-instance p0, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p0, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 810
    invoke-virtual {p0}, Ldev/colorcc/Panel$Column;->getScrollY()I

    move-result v0

    if-lez v0, :cond_1

    .line 811
    iget-object v1, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$1800(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_0

    goto :goto_0

    .line 816
    :cond_0
    iget-object v1, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$1800(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v1

    add-int/2addr v1, v0

    iget-object v2, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v4, v1

    iget-object v1, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x42800000    # 64.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    int-to-float v1, v1

    .line 817
    invoke-virtual {p0}, Ldev/colorcc/Panel$Column;->getWidth()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {p0}, Ldev/colorcc/Panel$Column;->getHeight()I

    move-result v2

    add-int/2addr v2, v0

    int-to-float v6, v2

    const/4 v7, 0x0

    const/4 v3, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    move-object v10, v2

    const/4 v2, 0x1

    .line 818
    iput-boolean v2, p0, Ldev/colorcc/Panel$Column;->underHeader:Z

    .line 819
    invoke-super {p0, v10}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    const/4 v2, 0x0

    .line 820
    iput-boolean v2, p0, Ldev/colorcc/Panel$Column;->underHeader:Z

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 822
    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 823
    iget-object v11, p0, Ldev/colorcc/Panel$Column;->fade:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    add-float v6, v4, v1

    shl-int/lit8 v7, v0, 0x18

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 824
    invoke-virtual {p0}, Ldev/colorcc/Panel$Column;->getWidth()I

    move-result v0

    int-to-float v5, v0

    iget-object v7, p0, Ldev/colorcc/Panel$Column;->fade:Landroid/graphics/Paint;

    move-object v2, v10

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 825
    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 826
    iget-object p1, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$1800(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0}, Ldev/colorcc/Panel$Column;->getDrawingTime()J

    move-result-wide v0

    invoke-super {p0, v2, p1, v0, v1}, Landroid/widget/LinearLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    return-void

    :cond_1
    :goto_0
    move-object v2, p1

    .line 812
    invoke-super {p0, v2}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .locals 1

    .line 830
    iget-boolean v0, p0, Ldev/colorcc/Panel$Column;->underHeader:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$Column;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1800(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eq p2, v0, :cond_1

    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
