.class final Ldev/colorcc/Panel$TorchBeam;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TorchBeam"
.end annotation


# static fields
.field private static final BEAM_EDGE:F = 1.15f

.field private static final BOX:F = 415.0f


# instance fields
.field private final beamSprite:Landroid/graphics/Bitmap;

.field private final dots:Landroid/graphics/DashPathEffect;

.field private downLevel:F

.field private downY:F

.field private final glow:Landroid/graphics/Paint;

.field private held:Z

.field private final led:Landroid/graphics/Paint;

.field private final level:Ldev/colorcc/Motion$Value;

.field private final light:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final listener:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final metal:Landroid/graphics/Paint;

.field private moved:Z

.field private final oval:Landroid/graphics/RectF;

.field private final path:Landroid/graphics/Path;

.field private final sprite:Landroid/graphics/Bitmap;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private final torch:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;Ljava/util/function/Consumer;)V
    .locals 17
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 4836
    iput-object v1, v0, Ldev/colorcc/Panel$TorchBeam;->this$0:Ldev/colorcc/Panel;

    move-object/from16 v2, p2

    .line 4837
    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 4813
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    .line 4814
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Ldev/colorcc/Panel$TorchBeam;->glow:Landroid/graphics/Paint;

    .line 4815
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v0, Ldev/colorcc/Panel$TorchBeam;->light:Landroid/graphics/Paint;

    .line 4816
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v0, Ldev/colorcc/Panel$TorchBeam;->metal:Landroid/graphics/Paint;

    .line 4817
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v0, Ldev/colorcc/Panel$TorchBeam;->led:Landroid/graphics/Paint;

    .line 4818
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    iput-object v8, v0, Ldev/colorcc/Panel$TorchBeam;->path:Landroid/graphics/Path;

    .line 4820
    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, v0, Ldev/colorcc/Panel$TorchBeam;->torch:Landroid/graphics/Path;

    .line 4826
    invoke-direct {v0}, Ldev/colorcc/Panel$TorchBeam;->glowSprite()Landroid/graphics/Bitmap;

    move-result-object v8

    iput-object v8, v0, Ldev/colorcc/Panel$TorchBeam;->sprite:Landroid/graphics/Bitmap;

    .line 4827
    invoke-direct {v0}, Ldev/colorcc/Panel$TorchBeam;->beamSprite()Landroid/graphics/Bitmap;

    move-result-object v8

    iput-object v8, v0, Ldev/colorcc/Panel$TorchBeam;->beamSprite:Landroid/graphics/Bitmap;

    .line 4828
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, v0, Ldev/colorcc/Panel$TorchBeam;->oval:Landroid/graphics/RectF;

    move-object/from16 v8, p3

    .line 4838
    iput-object v8, v0, Ldev/colorcc/Panel$TorchBeam;->listener:Ljava/util/function/Consumer;

    .line 4839
    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4840
    sget-object v8, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 v8, -0x1

    .line 4841
    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 4842
    new-instance v2, Landroid/graphics/DashPathEffect;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    int-to-float v8, v8

    new-array v6, v6, [F

    const v10, 0x3dcccccd    # 0.1f

    const/4 v11, 0x0

    aput v10, v6, v11

    aput v8, v6, v3

    const/4 v8, 0x0

    invoke-direct {v2, v6, v8}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    iput-object v2, v0, Ldev/colorcc/Panel$TorchBeam;->dots:Landroid/graphics/DashPathEffect;

    const v2, -0xd0d0e

    .line 4843
    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, -0x95d5

    .line 4844
    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 4845
    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v9, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    const/high16 v2, -0x3e6c0000    # -18.5f

    const/high16 v5, 0x41380000    # 11.5f

    .line 4846
    invoke-virtual {v9, v2, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v6, -0x3e7c0000    # -16.5f

    const/high16 v7, 0x41180000    # 9.5f

    .line 4847
    invoke-virtual {v9, v2, v7, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v2, 0x41840000    # 16.5f

    .line 4848
    invoke-virtual {v9, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v2, 0x41940000    # 18.5f

    .line 4849
    invoke-virtual {v9, v2, v7, v2, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    const v14, 0x4124cccd    # 10.3f

    const/high16 v15, 0x41d00000    # 26.0f

    const/high16 v10, 0x41940000    # 18.5f

    const/high16 v11, 0x418c0000    # 17.5f

    const/high16 v12, 0x41400000    # 12.0f

    const/high16 v13, 0x41a80000    # 21.0f

    .line 4850
    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v2, 0x4124cccd    # 10.3f

    const/high16 v5, 0x42840000    # 66.0f

    .line 4851
    invoke-virtual {v9, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v6, 0x40c9999a    # 6.3f

    const/high16 v7, 0x428c0000    # 70.0f

    .line 4852
    invoke-virtual {v9, v2, v7, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    const v2, -0x3f366666    # -6.3f

    .line 4853
    invoke-virtual {v9, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, -0x3edb3333    # -10.3f

    .line 4854
    invoke-virtual {v9, v2, v7, v2, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v5, 0x41d00000    # 26.0f

    .line 4855
    invoke-virtual {v9, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v14, -0x3e6c0000    # -18.5f

    const/high16 v15, 0x41380000    # 11.5f

    const/high16 v10, -0x3ec00000    # -12.0f

    const/high16 v11, 0x41a80000    # 21.0f

    const/high16 v12, -0x3e6c0000    # -18.5f

    const/high16 v13, 0x418c0000    # 17.5f

    .line 4856
    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4857
    invoke-virtual {v9}, Landroid/graphics/Path;->close()V

    const v15, 0x40bb3333    # 5.85f

    .line 4858
    sget-object v16, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const v10, -0x3f44cccd    # -5.85f

    const/high16 v11, 0x41d40000    # 26.5f

    const v12, 0x40bb3333    # 5.85f

    const/high16 v13, 0x42440000    # 49.0f

    const v14, 0x40bb3333    # 5.85f

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 4859
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 4860
    invoke-static {v1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v1

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    new-instance v3, Ldev/colorcc/Panel$TorchBeam$0;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$TorchBeam$0;-><init>(Ldev/colorcc/Panel$TorchBeam;)V

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object v1

    iput-object v1, v0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    return-void
.end method

.method private base()F
    .locals 2

    .line 4871
    invoke-virtual {p0}, Ldev/colorcc/Panel$TorchBeam;->getHeight()I

    move-result v0

    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-static {p0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    sub-int/2addr v0, p0

    int-to-float p0, v0

    return p0
.end method

.method private beamSprite()Landroid/graphics/Bitmap;
    .locals 8

    const/16 p0, 0x7d00

    .line 4967
    new-array p0, p0, [I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0xa0

    const/16 v3, 0xc8

    if-ge v1, v3, :cond_1

    move v3, v0

    :goto_1
    if-ge v3, v2, :cond_0

    rsub-int v4, v1, 0xc7

    mul-int/2addr v4, v2

    add-int/2addr v4, v3

    int-to-float v5, v3

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    const/high16 v7, 0x43200000    # 160.0f

    div-float/2addr v5, v7

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v5, v7

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v5, v7

    const v7, 0x3f933333    # 1.15f

    mul-float/2addr v5, v7

    int-to-float v7, v1

    add-float/2addr v7, v6

    const/high16 v6, 0x43480000    # 200.0f

    div-float/2addr v7, v6

    .line 4969
    invoke-static {v5, v7}, Ldev/colorcc/Logic;->beam(FF)I

    move-result v5

    aput v5, p0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4971
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, v2, v3, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private curve(FFFF)V
    .locals 3

    .line 4976
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 4977
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->path:Landroid/graphics/Path;

    sub-float v1, p1, p3

    add-float v2, p2, p4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4978
    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam;->path:Landroid/graphics/Path;

    sub-float/2addr p2, p4

    add-float/2addr p3, p1

    invoke-virtual {p0, p1, p2, p3, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    return-void
.end method

.method private glowAt(Landroid/graphics/Canvas;FFFFI)V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p4, v0

    if-ltz v1, :cond_1

    cmpg-float v0, p5, v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 4947
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->glow:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v2, -0x1000000

    or-int/2addr v2, p6

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 4948
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->glow:Landroid/graphics/Paint;

    ushr-int/lit8 p6, p6, 0x18

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4949
    iget-object p6, p0, Ldev/colorcc/Panel$TorchBeam;->oval:Landroid/graphics/RectF;

    sub-float v0, p2, p4

    sub-float v1, p3, p5

    add-float/2addr p2, p4

    add-float/2addr p3, p5

    invoke-virtual {p6, v0, v1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4950
    iget-object p2, p0, Ldev/colorcc/Panel$TorchBeam;->sprite:Landroid/graphics/Bitmap;

    iget-object p3, p0, Ldev/colorcc/Panel$TorchBeam;->oval:Landroid/graphics/RectF;

    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam;->glow:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, p3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private glowSprite()Landroid/graphics/Bitmap;
    .locals 13

    const/16 p0, 0x60

    .line 4956
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 4957
    new-instance v5, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 4958
    new-instance v6, Landroid/graphics/RadialGradient;

    const v0, -0x7f000001

    const v1, 0xffffff

    const/4 v2, -0x1

    filled-new-array {v2, v0, v1}, [I

    move-result-object v10

    const/4 v0, 0x3

    new-array v11, v0, [F

    fill-array-data v11, :array_0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v7, 0x42400000    # 48.0f

    move v8, v7

    move v9, v7

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4960
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x42c00000    # 96.0f

    move v4, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-object p0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private reach()F
    .locals 2

    .line 4872
    invoke-direct {p0}, Ldev/colorcc/Panel$TorchBeam;->base()F

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$TorchBeam;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr p0, v1

    sub-float/2addr v0, p0

    return v0
.end method


# virtual methods
.method held()Z
    .locals 0

    .line 4863
    iget-boolean p0, p0, Ldev/colorcc/Panel$TorchBeam;->held:Z

    return p0
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$TorchBeam(FF)V
    .locals 0

    .line 4860
    invoke-virtual {p0}, Ldev/colorcc/Panel$TorchBeam;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 4907
    invoke-virtual {p0}, Ldev/colorcc/Panel$TorchBeam;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x43cf8000    # 415.0f

    div-float v7, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v1, v2

    invoke-direct {p0}, Ldev/colorcc/Panel$TorchBeam;->base()F

    move-result v4

    invoke-direct {p0}, Ldev/colorcc/Panel$TorchBeam;->reach()F

    move-result v5

    sub-float v6, v4, v5

    const v8, 0x3ebd70a4    # 0.37f

    mul-float/2addr v1, v8

    .line 4910
    iget-object v8, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    iget-object v9, p0, Ldev/colorcc/Panel$TorchBeam;->dots:Landroid/graphics/DashPathEffect;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 4911
    iget-object v8, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    iget-object v9, p0, Ldev/colorcc/Panel$TorchBeam;->this$0:Ldev/colorcc/Panel;

    invoke-static {v9, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4912
    iget-object v8, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    const/16 v9, 0x6e

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    const v8, 0x3e428f5c    # 0.19f

    mul-float/2addr v8, v1

    .line 4913
    invoke-direct {p0, v3, v6, v1, v8}, Ldev/colorcc/Panel$TorchBeam;->curve(FFFF)V

    .line 4914
    iget-object v6, p0, Ldev/colorcc/Panel$TorchBeam;->path:Landroid/graphics/Path;

    iget-object v8, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4915
    iget-object v6, p0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {v6}, Ldev/colorcc/Motion$Value;->value()F

    move-result v6

    invoke-static {v6}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v8

    const/high16 v6, 0x41100000    # 9.0f

    mul-float/2addr v6, v7

    sub-float v9, v4, v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v8

    sub-float/2addr v9, v5

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float/2addr v5, v7

    sub-float/2addr v1, v5

    mul-float/2addr v1, v8

    add-float v10, v5, v1

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v1, v8, v1

    const/high16 v11, 0x41000000    # 8.0f

    const/4 v12, 0x0

    if-lez v1, :cond_0

    const v1, 0x3f5eb852    # 0.87f

    mul-float/2addr v1, v10

    const v5, 0x3f933333    # 1.15f

    mul-float/2addr v1, v5

    .line 4922
    iget-object v5, p0, Ldev/colorcc/Panel$TorchBeam;->oval:Landroid/graphics/RectF;

    sub-float v6, v3, v1

    const/high16 v13, 0x40800000    # 4.0f

    mul-float/2addr v13, v7

    sub-float v13, v9, v13

    add-float/2addr v1, v3

    mul-float/2addr v2, v7

    add-float/2addr v2, v4

    invoke-virtual {v5, v6, v13, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4923
    iget-object v1, p0, Ldev/colorcc/Panel$TorchBeam;->beamSprite:Landroid/graphics/Bitmap;

    iget-object v2, p0, Ldev/colorcc/Panel$TorchBeam;->oval:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/colorcc/Panel$TorchBeam;->light:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v12, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, v7

    mul-float v5, v7, v11

    const/4 v6, -0x1

    move-object v0, p0

    move v2, v3

    move v3, v4

    move v4, v1

    move-object v1, p1

    .line 4925
    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$TorchBeam;->glowAt(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_0

    :cond_0
    move v2, v3

    move v3, v4

    .line 4927
    :goto_0
    iget-object v1, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 4928
    iget-object v1, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v7

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4929
    iget-object v1, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v1, v10

    mul-float/2addr v1, v8

    .line 4930
    invoke-direct {p0, v2, v9, v10, v1}, Ldev/colorcc/Panel$TorchBeam;->curve(FFFF)V

    .line 4931
    iget-object v1, p0, Ldev/colorcc/Panel$TorchBeam;->path:Landroid/graphics/Path;

    iget-object v4, p0, Ldev/colorcc/Panel$TorchBeam;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4932
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 4933
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4934
    invoke-virtual {p1, v7, v7}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 v6, 0x40400000    # 3.0f

    .line 4935
    iget-object v7, p0, Ldev/colorcc/Panel$TorchBeam;->metal:Landroid/graphics/Paint;

    const/high16 v1, -0x3e6c0000    # -18.5f

    const/4 v2, 0x0

    const/high16 v3, 0x41940000    # 18.5f

    const/high16 v4, 0x40f00000    # 7.5f

    const/high16 v5, 0x40400000    # 3.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 4936
    iget-object v1, p0, Ldev/colorcc/Panel$TorchBeam;->torch:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/colorcc/Panel$TorchBeam;->metal:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float/2addr v8, v11

    .line 4938
    invoke-static {v8}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v1

    const v8, 0x40933333    # 4.6f

    mul-float/2addr v1, v8

    const v2, 0x42053333    # 33.3f

    sub-float/2addr v2, v1

    const/high16 v1, 0x41400000    # 12.0f

    add-float v4, v2, v1

    .line 4939
    iget-object v7, p0, Ldev/colorcc/Panel$TorchBeam;->metal:Landroid/graphics/Paint;

    const/high16 v1, -0x3fc00000    # -3.0f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-float/2addr v2, v8

    const v1, 0x3fa66666    # 1.3f

    .line 4940
    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam;->led:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2, v1, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4941
    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 4875
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    return v2

    .line 4899
    :cond_0
    iput-boolean v1, p0, Ldev/colorcc/Panel$TorchBeam;->held:Z

    return v2

    .line 4884
    :cond_1
    iget-boolean v0, p0, Ldev/colorcc/Panel$TorchBeam;->moved:Z

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Ldev/colorcc/Panel$TorchBeam;->downY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$TorchBeam;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    return v2

    .line 4885
    :cond_2
    iput-boolean v2, p0, Ldev/colorcc/Panel$TorchBeam;->moved:Z

    .line 4886
    iget v0, p0, Ldev/colorcc/Panel$TorchBeam;->downLevel:F

    iget v1, p0, Ldev/colorcc/Panel$TorchBeam;->downY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr v1, p1

    invoke-direct {p0}, Ldev/colorcc/Panel$TorchBeam;->reach()F

    move-result p1

    div-float/2addr v1, p1

    add-float/2addr v0, v1

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    .line 4887
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 4888
    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam;->listener:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return v2

    .line 4891
    :cond_3
    iget-boolean p1, p0, Ldev/colorcc/Panel$TorchBeam;->moved:Z

    if-nez p1, :cond_5

    .line 4892
    iget-object p1, p0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    const v0, 0x3cf5c28f    # 0.03f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_0

    :cond_4
    iget-object p1, p0, Ldev/colorcc/Panel$TorchBeam;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$200(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Sheet;

    move-result-object p1

    invoke-static {p1}, Ldev/colorcc/Panel$Sheet;->access$8500(Ldev/colorcc/Panel$Sheet;)F

    move-result p1

    const v0, 0x3dcccccd    # 0.1f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 4893
    :goto_0
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 4894
    iget-object v0, p0, Ldev/colorcc/Panel$TorchBeam;->listener:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4896
    :cond_5
    iput-boolean v1, p0, Ldev/colorcc/Panel$TorchBeam;->held:Z

    return v2

    .line 4877
    :cond_6
    iput-boolean v2, p0, Ldev/colorcc/Panel$TorchBeam;->held:Z

    .line 4878
    iput-boolean v1, p0, Ldev/colorcc/Panel$TorchBeam;->moved:Z

    .line 4879
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$TorchBeam;->downY:F

    .line 4880
    iget-object p1, p0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$TorchBeam;->downLevel:F

    .line 4881
    invoke-virtual {p0}, Ldev/colorcc/Panel$TorchBeam;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v2
.end method

.method set(FZ)V
    .locals 0

    .line 4867
    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam;->level:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_0

    .line 4866
    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void

    .line 4867
    :cond_0
    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->snap(F)V

    return-void
.end method
