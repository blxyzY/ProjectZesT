.class final Ldev/colorcc/Panel$TileGrid;
.super Landroid/view/ViewGroup;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TileGrid"
.end annotation


# instance fields
.field private final at:[I

.field private final cellHeight:I

.field private final columns:I

.field private downX:F

.field private downY:F

.field private dragged:Landroid/view/View;

.field private fingerX:F

.field private fingerY:F

.field private final free:Z

.field private final gap:I

.field private grabX:F

.field private grabY:F

.field private hold:Ljava/lang/Runnable;

.field private home:[[I

.field final order:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final reorder:Z

.field private sized:Z

.field private sizes:[[I

.field private sizing:Landroid/view/View;

.field private final spans:Z

.field spots:[[I

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;ZIIIZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 9189
    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    .line 9190
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 9170
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    const/4 p1, 0x2

    .line 9171
    new-array p2, p1, [I

    iput-object p2, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 p2, 0x0

    .line 9173
    new-array v0, p2, [[I

    iput-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9176
    new-array v0, p1, [I

    const/4 v1, 0x1

    aput p2, v0, v1

    aput p1, v0, p2

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    .line 9191
    iput-boolean p3, p0, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    .line 9192
    iput p4, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    .line 9193
    iput p5, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    .line 9194
    iput p6, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    .line 9195
    iput-boolean p7, p0, Ldev/colorcc/Panel$TileGrid;->spans:Z

    if-eqz p7, :cond_0

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move v1, p2

    .line 9196
    :goto_0
    iput-boolean v1, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    .line 9197
    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$TileGrid;->setClipChildren(Z)V

    return-void
.end method

.method static synthetic access$14400(Ldev/colorcc/Panel$TileGrid;)I
    .locals 0

    .line 9160
    iget p0, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    return p0
.end method

.method static synthetic access$14700(Ldev/colorcc/Panel$TileGrid;)V
    .locals 0

    .line 9160
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->size()V

    return-void
.end method

.method static synthetic access$14800(Ldev/colorcc/Panel$TileGrid;)[[I
    .locals 0

    .line 9160
    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    return-object p0
.end method

.method private cellWidth(I)I
    .locals 2

    .line 9286
    iget v0, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    add-int/lit8 v1, v0, -0x1

    iget p0, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    mul-int/2addr v1, p0

    sub-int/2addr p1, v1

    div-int/2addr p1, v0

    return p1
.end method

.method private place()I
    .locals 4

    .line 9260
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->size()V

    .line 9261
    iget-boolean v0, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    const/4 v2, 0x0

    aget-object v2, v0, v2

    aget-object v0, v0, v1

    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    invoke-static {v2, v0, v3}, Ldev/colorcc/Logic;->place([I[II)[[I

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9262
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p0

    return p0
.end method

.method private reflow()V
    .locals 6

    .line 9345
    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getLeft()I

    move-result v2

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getTop()I

    move-result v3

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getRight()I

    move-result v4

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getBottom()I

    move-result v5

    const/4 v1, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ldev/colorcc/Panel$TileGrid;->onLayout(ZIIII)V

    return-void
.end method

.method private release(Landroid/view/View;)V
    .locals 2

    .line 9491
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->hold:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$TileGrid;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 v0, 0x0

    .line 9492
    iput-object v0, p0, Ldev/colorcc/Panel$TileGrid;->hold:Ljava/lang/Runnable;

    .line 9493
    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x3f800000    # 1.0f

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p0, p1, v0, v1}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    return-void
.end method

.method private size()V
    .locals 7

    .line 9249
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x0

    aput v1, v2, v0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    move v2, v0

    .line 9250
    :goto_0
    iget-object v4, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 9252
    iget-boolean v4, p0, Ldev/colorcc/Panel$TileGrid;->spans:Z

    if-eqz v4, :cond_0

    iget-object v4, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 9253
    :goto_1
    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v5, v5, v0

    if-nez v4, :cond_1

    move v6, v3

    goto :goto_2

    :cond_1
    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int/lit8 v6, v6, -0x30

    :goto_2
    aput v6, v5, v2

    .line 9254
    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v5, v5, v3

    if-nez v4, :cond_2

    move v4, v3

    goto :goto_3

    :cond_2
    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/lit8 v4, v4, -0x30

    :goto_3
    aput v4, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method addCell(Landroid/view/View;I)V
    .locals 1

    const/4 v0, 0x0

    .line 9201
    invoke-virtual {p0, p1, p2, v0}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I[I)V

    return-void
.end method

.method addCell(Landroid/view/View;I[I)V
    .locals 7

    const/4 v0, 0x0

    .line 9207
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->layout(IIII)V

    .line 9208
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v3, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v1, p1, v2, v3}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9209
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v3, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v4, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v1, p1, v3, v4}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v1

    invoke-virtual {v1, v2}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9211
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    iget-boolean v2, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_0
    invoke-interface {v1, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 9212
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$TileGrid;->addView(Landroid/view/View;)V

    .line 9213
    iget-boolean p1, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    if-eqz p1, :cond_2

    .line 9214
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->size()V

    .line 9215
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    add-int/lit8 v4, p1, -0x1

    .line 9216
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, [[I

    iput-object v3, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9217
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v1, p1, v0

    aget-object v2, p1, p2

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x2

    new-array p3, p1, [I

    aput v0, p3, v0

    aput v0, p3, p2

    :goto_1
    move-object v5, p3

    iget v6, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    invoke-static/range {v1 .. v6}, Ldev/colorcc/Logic;->nearest([I[I[[II[II)[I

    move-result-object p0

    aput-object p0, v3, v4

    :cond_2
    return-void
.end method

.method cellAt(FF)[I
    .locals 5

    .line 9223
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$TileGrid;->getLocationOnScreen([I)V

    .line 9224
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v0

    iget v0, v0, Ldev/colorcc/Panel$Editor;->scale:F

    .line 9225
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    sub-float/2addr p1, v1

    div-float/2addr p1, v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getWidth()I

    move-result v1

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$TileGrid;->cellWidth(I)I

    move-result v1

    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    div-float/2addr p1, v1

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int p1, v3

    .line 9226
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 v3, 0x1

    aget v1, v1, v3

    int-to-float v1, v1

    sub-float/2addr p2, v1

    div-float/2addr p2, v0

    iget v0, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p2, v0

    float-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p2, v0

    .line 9227
    iget p0, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    sub-int/2addr p0, v3

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method clear()V
    .locals 1

    .line 9243
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 9244
    new-array v0, v0, [[I

    iput-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9245
    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->removeAllViews()V

    return-void
.end method

.method drag(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    .line 9391
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$TileGrid;->getLocationOnScreen([I)V

    .line 9392
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v1

    iget v1, v1, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    int-to-float v3, v3

    sub-float/2addr v1, v3

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    iget v3, v3, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr v1, v3

    .line 9393
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-eqz v3, :cond_f

    if-eq v3, v4, :cond_7

    const/4 v5, 0x2

    if-eq v3, v5, :cond_1

    const/4 v5, 0x3

    if-eq v3, v5, :cond_7

    .line 9485
    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->dragged:Landroid/view/View;

    if-ne p0, p1, :cond_0

    return v4

    :cond_0
    return v2

    .line 9413
    :cond_1
    iput v0, p0, Ldev/colorcc/Panel$TileGrid;->fingerX:F

    .line 9414
    iput v1, p0, Ldev/colorcc/Panel$TileGrid;->fingerY:F

    .line 9415
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->sizing:Landroid/view/View;

    if-ne v3, p1, :cond_4

    .line 9417
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 9418
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 9419
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v0, v6

    iget v6, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    int-to-float v6, v6

    add-float/2addr v0, v6

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getWidth()I

    move-result v6

    invoke-direct {p0, v6}, Ldev/colorcc/Panel$TileGrid;->cellWidth(I)I

    move-result v6

    iget v7, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    div-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 9420
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v1, v6

    iget v6, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    int-to-float v7, v6

    add-float/2addr v1, v7

    iget v7, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    add-int/2addr v7, v6

    int-to-float v6, v7

    div-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 9418
    invoke-static {v3, v0, v1}, Ldev/colorcc/Logic;->fit(CII)[I

    move-result-object v0

    .line 9421
    aget v1, v0, v2

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    if-ne v1, v3, :cond_2

    aget v1, v0, v4

    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result p2

    add-int/lit8 p2, p2, -0x30

    if-eq v1, p2, :cond_3

    .line 9422
    :cond_2
    iput-boolean v4, p0, Ldev/colorcc/Panel$TileGrid;->sized:Z

    .line 9423
    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object p0

    aget p2, v0, v2

    aget v0, v0, v4

    invoke-virtual {p0, p1, p2, v0}, Ldev/colorcc/Panel$Editor;->setSize(Landroid/view/View;II)V

    const/4 p0, 0x4

    .line 9424
    invoke-virtual {p1, p0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_3
    return v4

    .line 9428
    :cond_4
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->dragged:Landroid/view/View;

    if-eq v3, p1, :cond_6

    .line 9430
    iget p2, p0, Ldev/colorcc/Panel$TileGrid;->downX:F

    sub-float/2addr v0, p2

    float-to-double v3, v0

    iget p2, p0, Ldev/colorcc/Panel$TileGrid;->downY:F

    sub-float/2addr v1, p2

    float-to-double v0, v1

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$10400(Ldev/colorcc/Panel;)I

    move-result p2

    int-to-double v3, p2

    cmpl-double p2, v0, v3

    if-lez p2, :cond_5

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$TileGrid;->release(Landroid/view/View;)V

    :cond_5
    return v2

    .line 9433
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Ldev/colorcc/Panel$TileGrid;->follow(Landroid/view/View;FF)V

    .line 9435
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-virtual {v0, p0, p1, v1, p2}, Ldev/colorcc/Panel$Editor;->edgeScroll(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;FF)V

    return v4

    .line 9439
    :cond_7
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->sizing:Landroid/view/View;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-ne v3, p1, :cond_a

    .line 9440
    iput-object v6, p0, Ldev/colorcc/Panel$TileGrid;->sizing:Landroid/view/View;

    .line 9442
    invoke-virtual {p1}, Landroid/view/View;->cancelLongPress()V

    .line 9443
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 9444
    iget-boolean v2, p0, Ldev/colorcc/Panel$TileGrid;->sized:Z

    if-nez v2, :cond_8

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-ne p2, v4, :cond_8

    iget p2, p0, Ldev/colorcc/Panel$TileGrid;->downX:F

    sub-float/2addr v0, p2

    float-to-double v2, v0

    iget p2, p0, Ldev/colorcc/Panel$TileGrid;->downY:F

    sub-float/2addr v1, p2

    float-to-double v0, v1

    .line 9445
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$10400(Ldev/colorcc/Panel;)I

    move-result p2

    int-to-double v2, p2

    cmpg-double p2, v0, v2

    if-gtz p2, :cond_8

    .line 9447
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object p2

    invoke-static {p2, p1}, Ldev/colorcc/Panel$Editor;->access$14300(Ldev/colorcc/Panel$Editor;Landroid/view/View;)V

    goto :goto_0

    .line 9448
    :cond_8
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p2, p1, v5, v0}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    .line 9449
    :goto_0
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object p2, p2, v4

    invoke-static {p1, p2}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p1

    .line 9450
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v0, v0, v4

    invoke-static {p2, v0}, Ldev/colorcc/Logic;->lift([[I[I)[[I

    move-result-object p2

    iput-object p2, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9451
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->reflow()V

    .line 9452
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v0, v0, v4

    invoke-static {p2, v0}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p2

    if-eq p2, p1, :cond_9

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->requestLayout()V

    :cond_9
    return v4

    .line 9455
    :cond_a
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->dragged:Landroid/view/View;

    if-eq v0, p1, :cond_b

    .line 9456
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$TileGrid;->release(Landroid/view/View;)V

    return v2

    .line 9459
    :cond_b
    iput-object v6, p0, Ldev/colorcc/Panel$TileGrid;->dragged:Landroid/view/View;

    .line 9460
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v6, v6, v1, v1}, Ldev/colorcc/Panel$Editor;->edgeScroll(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;FF)V

    .line 9463
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v4, :cond_d

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-virtual {v0, p0, p1, v2, p2}, Ldev/colorcc/Panel$Editor;->drop(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;FF)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 9464
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v0, Landroid/view/View;->TRANSLATION_Z:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p2, p1, v0, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    invoke-virtual {p1, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 9465
    iget-boolean p1, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    if-eqz p1, :cond_c

    .line 9467
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->home:[[I

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9468
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->reflow()V

    :cond_c
    return v4

    .line 9472
    :cond_d
    iget-boolean p2, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    if-eqz p2, :cond_e

    .line 9473
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v0, v0, v4

    invoke-static {p2, v0}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p2

    .line 9474
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v2, v2, v4

    invoke-static {v0, v2}, Ldev/colorcc/Logic;->lift([[I[I)[[I

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9475
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->reflow()V

    .line 9476
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v2, v2, v4

    invoke-static {v0, v2}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result v0

    if-eq v0, p2, :cond_e

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->requestLayout()V

    .line 9478
    :cond_e
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$TileGrid;->setTranslationZ(F)V

    .line 9479
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p2, p1, v0, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    invoke-virtual {p2, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 9480
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p2, p1, v0, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    invoke-virtual {p2, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 9481
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v0, Landroid/view/View;->TRANSLATION_Z:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p2, p1, v0, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    invoke-virtual {p2, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 9482
    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object p2, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p0, p1, v5, p2}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    return v4

    .line 9395
    :cond_f
    iput v0, p0, Ldev/colorcc/Panel$TileGrid;->downX:F

    iput v0, p0, Ldev/colorcc/Panel$TileGrid;->fingerX:F

    .line 9396
    iput v1, p0, Ldev/colorcc/Panel$TileGrid;->downY:F

    iput v1, p0, Ldev/colorcc/Panel$TileGrid;->fingerY:F

    .line 9398
    iget-boolean p2, p0, Ldev/colorcc/Panel$TileGrid;->spans:Z

    if-eqz p2, :cond_10

    iget-boolean p2, p0, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    if-eqz p2, :cond_10

    const-string p2, "handle"

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_10

    .line 9399
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p2

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {v3, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    sub-int/2addr p2, v3

    int-to-float p2, p2

    cmpl-float p2, v0, p2

    if-lez p2, :cond_10

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    sub-int/2addr p2, v0

    int-to-float p2, p2

    cmpl-float p2, v1, p2

    if-lez p2, :cond_10

    .line 9400
    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->sizing:Landroid/view/View;

    .line 9401
    iput-boolean v2, p0, Ldev/colorcc/Panel$TileGrid;->sized:Z

    .line 9402
    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 9403
    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    const p2, 0x3f83d70a    # 1.03f

    sget-object v0, Ldev/colorcc/Logic$Spring;->PRESS:[F

    invoke-static {p0, p1, p2, v0}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    return v4

    .line 9407
    :cond_10
    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    const v0, 0x3f6b851f    # 0.92f

    sget-object v1, Ldev/colorcc/Logic$Spring;->PRESS:[F

    invoke-static {p2, p1, v0, v1}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    .line 9409
    new-instance p2, Ldev/colorcc/Panel$TileGrid$0;

    invoke-direct {p2, p0, p1}, Ldev/colorcc/Panel$TileGrid$0;-><init>(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;)V

    iput-object p2, p0, Ldev/colorcc/Panel$TileGrid;->hold:Ljava/lang/Runnable;

    const-wide/16 v0, 0x118

    .line 9410
    invoke-virtual {p0, p2, v0, v1}, Ldev/colorcc/Panel$TileGrid;->postDelayed(Ljava/lang/Runnable;J)Z

    return v2
.end method

.method follow(Landroid/view/View;FF)V
    .locals 10

    .line 9353
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$TileGrid;->getLocationOnScreen([I)V

    .line 9354
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-float v0, v0

    sub-float/2addr p2, v0

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v0

    iget v0, v0, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr p2, v0

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->at:[I

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-float v0, v0

    sub-float v0, p3, v0

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    iget v3, v3, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr v0, v3

    .line 9355
    iput p2, p0, Ldev/colorcc/Panel$TileGrid;->fingerX:F

    .line 9356
    iput v0, p0, Ldev/colorcc/Panel$TileGrid;->fingerY:F

    .line 9357
    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->grabX:F

    sub-float v3, p2, v3

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    invoke-virtual {p1, v3}, Landroid/view/View;->setTranslationX(F)V

    .line 9358
    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->grabY:F

    sub-float v3, v0, v3

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    invoke-virtual {p1, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 9359
    iget-boolean v3, p0, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    if-eqz v3, :cond_9

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    invoke-virtual {v3, p0, p3}, Ldev/colorcc/Panel$Editor;->across(Ldev/colorcc/Panel$TileGrid;F)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_3

    .line 9361
    :cond_0
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    invoke-static {v3}, Ldev/colorcc/Panel$Editor;->access$15600(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;

    move-result-object v3

    if-ne p0, v3, :cond_1

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    invoke-virtual {v3, p3}, Ldev/colorcc/Panel$Editor;->overBlocks(F)Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 9362
    :cond_1
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    invoke-static {v3}, Ldev/colorcc/Panel$Editor;->access$14200(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;

    move-result-object v3

    if-ne p0, v3, :cond_2

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Editor;

    move-result-object v3

    invoke-virtual {v3, p3}, Ldev/colorcc/Panel$Editor;->overBlocks(F)Z

    move-result p3

    if-nez p3, :cond_2

    goto/16 :goto_3

    .line 9363
    :cond_2
    iget-object p3, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    .line 9364
    iget-object p3, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v3, v3, v2

    invoke-static {p3, v3}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p3

    .line 9365
    iget-boolean v3, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    if-eqz v3, :cond_7

    move p1, v1

    move v3, p1

    .line 9368
    :goto_0
    iget-object v4, p0, Ldev/colorcc/Panel$TileGrid;->home:[[I

    array-length v5, v4

    if-ge p1, v5, :cond_4

    if-eq p1, v6, :cond_3

    .line 9369
    aget-object v4, v4, p1

    aget v4, v4, v2

    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v5, v5, v2

    aget v5, v5, p1

    add-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 9371
    :cond_4
    iget p1, p0, Ldev/colorcc/Panel$TileGrid;->grabX:F

    sub-float/2addr p2, p1

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getWidth()I

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$TileGrid;->cellWidth(I)I

    move-result p1

    iget v4, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int/2addr p1, v4

    int-to-float p1, p1

    div-float/2addr p2, p1

    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object p1, p1, v6

    aget p1, p1, v1

    iget v4, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v5, v5, v1

    aget v5, v5, v6

    sub-int/2addr v4, v5

    const/4 v7, 0x2

    if-ne v5, v7, :cond_5

    goto :goto_1

    :cond_5
    move v7, v2

    :goto_1
    invoke-static {p2, p1, v4, v7}, Ldev/colorcc/Logic;->snap(FIII)I

    move-result v7

    .line 9373
    iget p1, p0, Ldev/colorcc/Panel$TileGrid;->grabY:F

    sub-float/2addr v0, p1

    iget p1, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    iget p2, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int/2addr p1, p2

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object p1, p1, v6

    aget p1, p1, v2

    invoke-static {v0, p1, v3, v2}, Ldev/colorcc/Logic;->snap(FIII)I

    move-result v8

    .line 9374
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object p1, p1, v6

    aget p2, p1, v1

    if-ne v7, p2, :cond_6

    aget p1, p1, v2

    if-ne v8, p1, :cond_6

    goto :goto_3

    .line 9375
    :cond_6
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v3, p1, v1

    aget-object v4, p1, v2

    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->home:[[I

    iget v9, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    invoke-static/range {v3 .. v9}, Ldev/colorcc/Logic;->shove([I[I[[IIIII)[[I

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    goto :goto_2

    .line 9378
    :cond_7
    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->grabX:F

    sub-float/2addr p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float/2addr p2, v1

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    add-float/2addr p2, v1

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getWidth()I

    move-result v1

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$TileGrid;->cellWidth(I)I

    move-result v1

    iget v4, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int/2addr v1, v4

    int-to-float v1, v1

    div-float/2addr p2, v1

    .line 9379
    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->grabY:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    int-to-float v4, v1

    div-float/2addr v4, v3

    add-float/2addr v0, v4

    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    add-int/2addr v3, v1

    int-to-float v1, v3

    div-float/2addr v0, v1

    .line 9380
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    invoke-static {v1, v6, p2, v0, v3}, Ldev/colorcc/Logic;->dropIndex(IIFFI)I

    move-result p2

    if-ne p2, v6, :cond_8

    goto :goto_3

    .line 9382
    :cond_8
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 9383
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 9385
    :goto_2
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->reflow()V

    .line 9387
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iget-object p2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object p2, p2, v2

    invoke-static {p1, p2}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p1

    if-eq p1, p3, :cond_9

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->requestLayout()V

    :cond_9
    :goto_3
    return-void
.end method

.method synthetic lambda$drag$0$dev-colorcc-Panel$TileGrid(Landroid/view/View;)V
    .locals 0

    .line 9409
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$TileGrid;->startDrag(Landroid/view/View;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 9

    .line 9301
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->place()I

    sub-int/2addr p4, p2

    .line 9302
    invoke-direct {p0, p4}, Ldev/colorcc/Panel$TileGrid;->cellWidth(I)I

    move-result p1

    const/4 p2, 0x0

    move p3, p2

    .line 9303
    :goto_0
    iget-object p4, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_5

    .line 9304
    iget-object p4, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/view/View;

    .line 9305
    iget-object p5, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object p5, p5, p3

    aget v0, p5, p2

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    add-int v2, p1, v1

    mul-int/2addr v0, v2

    const/4 v2, 0x1

    aget p5, p5, v2

    iget v3, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    add-int/2addr v3, v1

    mul-int/2addr p5, v3

    .line 9306
    invoke-virtual {p4}, Landroid/view/View;->getRight()I

    move-result v1

    if-gtz v1, :cond_1

    invoke-virtual {p4}, Landroid/view/View;->getBottom()I

    move-result v1

    if-lez v1, :cond_0

    goto :goto_1

    :cond_0
    move v1, p2

    goto :goto_2

    :cond_1
    :goto_1
    move v1, v2

    .line 9307
    :goto_2
    invoke-virtual {p4}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-virtual {p4}, Landroid/view/View;->getTop()I

    move-result v4

    .line 9308
    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v6, v5, p2

    aget v6, v6, p3

    mul-int v7, v6, p1

    add-int/2addr v7, v0

    sub-int/2addr v6, v2

    iget v8, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    mul-int/2addr v6, v8

    add-int/2addr v7, v6

    aget-object v5, v5, v2

    aget v5, v5, p3

    iget v6, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    mul-int/2addr v6, v5

    add-int/2addr v6, p5

    sub-int/2addr v5, v2

    mul-int/2addr v5, v8

    add-int/2addr v6, v5

    invoke-virtual {p4, v0, p5, v7, v6}, Landroid/view/View;->layout(IIII)V

    .line 9309
    iget-object v2, p0, Ldev/colorcc/Panel$TileGrid;->dragged:Landroid/view/View;

    if-ne p4, v2, :cond_2

    .line 9310
    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->fingerX:F

    iget v2, p0, Ldev/colorcc/Panel$TileGrid;->grabX:F

    sub-float/2addr v1, v2

    int-to-float v0, v0

    sub-float/2addr v1, v0

    invoke-virtual {p4, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 9311
    iget v0, p0, Ldev/colorcc/Panel$TileGrid;->fingerY:F

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->grabY:F

    sub-float/2addr v0, v1

    int-to-float p5, p5

    sub-float/2addr v0, p5

    invoke-virtual {p4, v0}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_3

    :cond_2
    if-eqz v1, :cond_4

    if-ne v3, v0, :cond_3

    if-eq v4, p5, :cond_4

    .line 9314
    :cond_3
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v5, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v1, p4, v2, v5}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v1

    .line 9315
    iget-object v2, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v5, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v6, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v2, p4, v5, v6}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p4

    sub-int/2addr v3, v0

    int-to-float v0, v3

    .line 9316
    invoke-virtual {v1, v0}, Ldev/colorcc/Motion$Value;->shift(F)V

    sub-int/2addr v4, p5

    int-to-float p5, v4

    .line 9317
    invoke-virtual {p4, p5}, Ldev/colorcc/Motion$Value;->shift(F)V

    const/4 p5, 0x0

    .line 9318
    invoke-virtual {v1, p5}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 9319
    invoke-virtual {p4, p5}, Ldev/colorcc/Motion$Value;->to(F)V

    :cond_4
    :goto_3
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 9

    .line 9290
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 9291
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->place()I

    move-result p2

    .line 9292
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$TileGrid;->cellWidth(I)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 9293
    :goto_0
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_0

    .line 9294
    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    iget-object v5, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v5, v5, v1

    aget v5, v5, v2

    mul-int v6, v5, v0

    sub-int/2addr v5, v4

    iget v7, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    mul-int/2addr v5, v7

    add-int/2addr v6, v5

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v6, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    iget-object v7, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v7, v7, v4

    aget v7, v7, v2

    iget v8, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    mul-int/2addr v8, v7

    sub-int/2addr v7, v4

    iget v4, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    mul-int/2addr v7, v4

    add-int/2addr v8, v7

    .line 9295
    invoke-static {v8, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 9294
    invoke-virtual {v3, v6, v4}, Landroid/view/View;->measure(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    goto :goto_1

    .line 9297
    :cond_1
    iget v0, p0, Ldev/colorcc/Panel$TileGrid;->cellHeight:I

    mul-int/2addr v0, p2

    sub-int/2addr p2, v4

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->gap:I

    mul-int/2addr p2, v1

    add-int v1, v0, p2

    :goto_1
    invoke-virtual {p0, p1, v1}, Ldev/colorcc/Panel$TileGrid;->setMeasuredDimension(II)V

    return-void
.end method

.method placeAt(Landroid/view/View;[I)V
    .locals 8

    .line 9268
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->size()V

    .line 9269
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    if-ltz v4, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 9271
    aget v0, p2, p1

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    iget-object v2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v2, v2, p1

    aget v2, v2, v4

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 9272
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v1, v0, p1

    const/4 p1, 0x1

    aget-object v2, v0, p1

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget v6, p2, p1

    iget v7, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    invoke-static/range {v1 .. v7}, Ldev/colorcc/Logic;->shove([I[I[[IIIII)[[I

    move-result-object p2

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object p1, v0, p1

    invoke-static {p2, p1}, Ldev/colorcc/Logic;->lift([[I[I)[[I

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9273
    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->requestLayout()V

    :cond_1
    :goto_0
    return-void
.end method

.method removeCell(Landroid/view/View;)V
    .locals 2

    .line 9231
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 9232
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 9233
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$TileGrid;->removeView(Landroid/view/View;)V

    .line 9234
    iget-boolean p1, p0, Ldev/colorcc/Panel$TileGrid;->free:Z

    if-eqz p1, :cond_0

    .line 9235
    new-instance p1, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 9236
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 9237
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->size()V

    const/4 v0, 0x0

    .line 9238
    new-array v0, v0, [[I

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ldev/colorcc/Logic;->lift([[I[I)[[I

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    :cond_0
    return-void
.end method

.method settle(Landroid/view/View;)V
    .locals 8

    .line 9277
    invoke-direct {p0}, Ldev/colorcc/Panel$TileGrid;->size()V

    .line 9278
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 9279
    iget-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object p1, p1, v4

    const/4 v0, 0x0

    aget p1, p1, v0

    iget v1, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    iget-object v2, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v2, v2, v0

    aget v2, v2, v4

    sub-int/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 9280
    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object v0, v1, v0

    aget v2, v0, v4

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    rem-int/lit8 v2, p1, 0x2

    sub-int/2addr p1, v2

    :cond_0
    move v5, p1

    const/4 p1, 0x1

    .line 9281
    aget-object v2, v1, p1

    iget-object v3, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object v1, v3, v4

    aget v6, v1, p1

    iget v7, p0, Ldev/colorcc/Panel$TileGrid;->columns:I

    move-object v1, v0

    invoke-static/range {v1 .. v7}, Ldev/colorcc/Logic;->shove([I[I[[IIIII)[[I

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->sizes:[[I

    aget-object p1, v1, p1

    invoke-static {v0, p1}, Ldev/colorcc/Logic;->lift([[I[I)[[I

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    .line 9282
    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->requestLayout()V

    return-void
.end method

.method startDrag(Landroid/view/View;)V
    .locals 3

    .line 9325
    iput-object p1, p0, Ldev/colorcc/Panel$TileGrid;->dragged:Landroid/view/View;

    .line 9326
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    iput-object v0, p0, Ldev/colorcc/Panel$TileGrid;->home:[[I

    .line 9328
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$TileGrid;->setTranslationZ(F)V

    .line 9329
    iget v0, p0, Ldev/colorcc/Panel$TileGrid;->fingerX:F

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/colorcc/Panel$TileGrid;->grabX:F

    .line 9330
    iget v0, p0, Ldev/colorcc/Panel$TileGrid;->fingerY:F

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/colorcc/Panel$TileGrid;->grabY:F

    .line 9332
    invoke-virtual {p1}, Landroid/view/View;->cancelLongPress()V

    const/4 v0, 0x0

    .line 9333
    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 9334
    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 9335
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 9337
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v1, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v0, p1, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9338
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v0, p1, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 9339
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    sget-object v1, Landroid/view/View;->TRANSLATION_Z:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v0, p1, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 9340
    iget-object v0, p0, Ldev/colorcc/Panel$TileGrid;->this$0:Ldev/colorcc/Panel;

    iget-boolean p0, p0, Ldev/colorcc/Panel$TileGrid;->spans:Z

    if-eqz p0, :cond_0

    const p0, 0x3f866666    # 1.05f

    goto :goto_0

    :cond_0
    const p0, 0x3f8f5c29    # 1.12f

    :goto_0
    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {v0, p1, p0, v1}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    return-void
.end method
