.class final Ldev/flexy/controlcenter/EditGallery;
.super Ldev/flexy/controlcenter/Panel;
.source "EditGallery.java"


# static fields
.field static final CLOSE_RESPONSE:F = 0.28f

.field static final DIM:I = -0x67000000

.field static final FIELD:I = -0xc6c4c9

.field static final FIELD_RIM:I = 0x17ffffff

.field static final GLASS_BLUR:F = 17.0f

.field static final GLASS_GLOW:I = 0x1cffffff

.field static final GLASS_GLOW_W:F = 1.7f

.field static final GLASS_RIM:I = 0x3affffff

.field static final GLASS_RIM_W:F = 0.68f

.field static final GLASS_SHADOW:I = 0xa000000

.field static final GLASS_TINT:I = 0x66616161

.field static final GRABBER:I = 0x48ffffff

.field static final GRABBER_H:F = 4.5f

.field static final GRABBER_W:F = 60.0f

.field static final GRABBER_Y:F = 14.0f

.field static final GRAB_ZONE:F = 30.0f

.field static final HAIRLINE:I = 0x29ffffff

.field static final HAIRLINE_W:F = 0.68f

.field static final HEADER_ICON:F = 29.5f

.field static final HEADER_ICON_LEFT:F = 32.0f

.field static final HEADER_ICON_R:F = 6.7f

.field static final HEADER_TITLE:F = 15.0f

.field static final HEADER_TITLE_LEFT:F = 71.0f

.field static final ITEM:I = -0xb7b2bb

.field static final LABEL:I = -0x73000001

.field static final MAGNIFIER:F = 19.0f

.field static final MAGNIFIER_GAP:F = 12.3f

.field static final OPEN_DAMPING:F = 1.0f

.field static final OPEN_RESPONSE:F = 0.42f

.field static final PLACEHOLDER:I = 0x6effffff

.field static final PLACEHOLDER_SIZE:F = 20.0f

.field static final PRESS_DELAY_MS:J = 0x64L

.field static final SEARCH_H:F = 45.1f

.field static final SEARCH_LEFT:F = 25.899994f

.field static final SEARCH_TOP:F = 33.7f

.field static final SEARCH_W:F = 341.2f

.field static final SHEET:I = -0xdddbdf

.field static final SHEET_R:F = 38.0f

.field static final SHEET_TOP:F = 59.1f

.field static final SLIDER_LEVEL:F = 0.5f

.field static final STEP_DARK:I = 0x29000000

.field static final STEP_LIGHT:I = 0x29ffffff

.field static final WIDE_TITLE:F = 12.0f

.field private static final Z_ABOVE:I = 0x1

.field private static final Z_CLEAR:I = 0x4

.field private static final Z_CONTENT:I = 0x6

.field private static final Z_GRAB:I = 0x2

.field private static final Z_ITEM:I = 0x5

.field private static final Z_NONE:I = 0x0

.field private static final Z_SEARCH:I = 0x3

.field private static current:Ldev/flexy/controlcenter/EditGallery;

.field private static openNow:Ldev/flexy/controlcenter/EditGallery;

.field private static savedScroll:F


# instance fields
.field private final cat:Ldev/flexy/controlcenter/EditCatalog;

.field private closingForAdd:Z

.field private downX:F

.field private downY:F

.field private dragStart:F

.field private draggingSheet:Z

.field private final field:Landroid/graphics/RectF;

.field private flingV:F

.field private flinging:Z

.field private final glassNodes:Ldev/flexy/controlcenter/GalleryGlass;

.field private lastX:F

.field private lastY:F

.field private maxScroll:F

.field private moved:Z

.field private nodesFailed:Z

.field private final press:Ldev/flexy/controlcenter/Glass$Spring;

.field private pressAt:J

.field private pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

.field private query:Ljava/lang/String;

.field private final rim:Landroid/graphics/Paint;

.field private final rimLit:Landroid/graphics/Paint;

.field private final rimMatrix:Landroid/graphics/Matrix;

.field private rimShaderH:F

.field private final scroll:Ldev/flexy/controlcenter/Glass$Spring;

.field private scrollStart:F

.field private scrolling:Z

.field private section:Ljava/lang/String;

.field private final slop:I

.field private final tmp:Landroid/graphics/RectF;

.field private typing:Z

.field private velocity:Landroid/view/VelocityTracker;

.field private zone:I


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/CCView;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 197
    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 113
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    .line 119
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3ee66666    # 0.45f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    .line 146
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f4ccccd    # 0.8f

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3b03126f    # 0.002f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    .line 157
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    .line 158
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->field:Landroid/graphics/RectF;

    .line 159
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    .line 161
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    .line 162
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimMatrix:Landroid/graphics/Matrix;

    .line 163
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimShaderH:F

    .line 188
    new-instance v0, Ldev/flexy/controlcenter/GalleryGlass;

    invoke-direct {v0}, Ldev/flexy/controlcenter/GalleryGlass;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->glassNodes:Ldev/flexy/controlcenter/GalleryGlass;

    .line 198
    iput-boolean v4, p0, Ldev/flexy/controlcenter/EditGallery;->continuous:Z

    .line 199
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->slop:I

    .line 200
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 201
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 202
    invoke-static {p1}, Ldev/flexy/controlcenter/EditCatalog;->build(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/EditCatalog;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    .line 203
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 204
    return-void
.end method

.method static synthetic access$002(Ldev/flexy/controlcenter/EditGallery;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 40
    iput-object p1, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Ldev/flexy/controlcenter/EditGallery;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 40
    iput-object p1, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/EditGallery;)Ldev/flexy/controlcenter/Glass$Spring;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    return-object v0
.end method

.method static synthetic access$300(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V

    return-void
.end method

.method static synthetic access$402(Ldev/flexy/controlcenter/EditGallery;Z)Z
    .locals 0

    .prologue
    .line 40
    iput-boolean p1, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    return p1
.end method

.method static synthetic access$500(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->updateMax(Ldev/flexy/controlcenter/CCView;)V

    return-void
.end method

.method static synthetic access$600(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->sectionMenu(Ldev/flexy/controlcenter/CCView;)V

    return-void
.end method

.method private add(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;)V
    .locals 3

    .prologue
    .line 879
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->closingForAdd:Z

    if-eqz v0, :cond_0

    .line 884
    :goto_0
    return-void

    .line 880
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->closingForAdd:Z

    .line 881
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 882
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    .line 883
    iget-object v0, p2, Ldev/flexy/controlcenter/EditCatalog$Item;->kind:Ljava/lang/String;

    iget v1, p2, Ldev/flexy/controlcenter/EditCatalog$Item;->addW:I

    iget v2, p2, Ldev/flexy/controlcenter/EditCatalog$Item;->addH:I

    invoke-static {p1, v0, v1, v2}, Ldev/flexy/controlcenter/EditMode;->add(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;II)V

    goto :goto_0
.end method

.method private contentTop()F
    .locals 2

    .prologue
    .line 313
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    sub-float/2addr v0, v1

    return v0
.end method

.method static dismiss(Ldev/flexy/controlcenter/CCView;)V
    .locals 2

    .prologue
    .line 997
    sget-object v0, Ldev/flexy/controlcenter/EditGallery;->openNow:Ldev/flexy/controlcenter/EditGallery;

    .line 998
    if-eqz v0, :cond_0

    if-nez p0, :cond_1

    .line 1002
    :cond_0
    :goto_0
    return-void

    .line 999
    :cond_1
    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/EditGallery;->openNow:Ldev/flexy/controlcenter/EditGallery;

    .line 1000
    iget-boolean v1, v0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    if-nez v1, :cond_2

    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->showing()Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 1001
    :cond_3
    iget-boolean v1, v0, Ldev/flexy/controlcenter/EditGallery;->closing:Z

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    goto :goto_0
.end method

.method private drawIcon(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;FFFIF)V
    .locals 7

    .prologue
    .line 663
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 664
    iget-object v1, p3, Ldev/flexy/controlcenter/EditCatalog$Item;->glyph:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 666
    iget-object v1, p3, Ldev/flexy/controlcenter/EditCatalog$Item;->glyph:Ljava/lang/String;

    mul-float v4, v0, p6

    move-object v0, p1

    move v2, p4

    move v3, p5

    move v5, p7

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 677
    :goto_0
    return-void

    .line 669
    :cond_0
    invoke-virtual {p3}, Ldev/flexy/controlcenter/EditCatalog$Item;->icon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 670
    if-nez v1, :cond_1

    .line 671
    const/high16 v1, 0x40800000    # 4.0f

    mul-float v4, v1, v0

    move-object v0, p2

    move-object v1, p1

    move v2, p4

    move v3, p5

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    goto :goto_0

    .line 675
    :cond_1
    iget-object v2, p3, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    invoke-static {v2}, Ldev/flexy/controlcenter/EditTileModule;->ink(Ldev/flexy/controlcenter/EditTiles$Mirror;)[F

    move-result-object v2

    const/high16 v3, 0x42040000    # 33.0f

    mul-float/2addr v0, v3

    mul-float v5, v0, p6

    move-object v0, p1

    move v3, p4

    move v4, p5

    move v6, p8

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/EditTileModule;->drawIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;[FFFFF)V

    goto :goto_0
.end method

.method private drawItem(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;F)V
    .locals 23

    .prologue
    .line 571
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v18

    .line 572
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v21

    .line 573
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    move-object/from16 v0, p3

    if-ne v0, v2, :cond_0

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v3, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    .line 574
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3d4ccccd    # 0.05f

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 575
    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 577
    :cond_0
    move-object/from16 v0, p3

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    move-object/from16 v22, v0

    .line 578
    const/4 v2, -0x1

    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    .line 579
    const v8, 0x3f5c28f6    # 0.86f

    .line 580
    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    .line 581
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v6, v2, v3

    const v2, -0xb7b2bb

    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 582
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v10, p4

    invoke-direct/range {v2 .. v10}, Ldev/flexy/controlcenter/EditGallery;->drawIcon(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;FFFIF)V

    .line 625
    :cond_1
    :goto_0
    move-object/from16 v0, p1

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 626
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;

    .line 627
    if-eqz v2, :cond_2

    .line 628
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 629
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    invoke-virtual {v4}, Ldev/flexy/controlcenter/EditCatalog;->labelPaint()Landroid/text/TextPaint;

    move-result-object v4

    const v5, -0x73000001

    move/from16 v0, p4

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 630
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    move-object/from16 v0, p3

    iget v5, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->labelTop:F

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 631
    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 632
    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 634
    :cond_2
    return-void

    .line 583
    :cond_3
    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4

    .line 584
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v5, v2, v3

    .line 585
    const v2, -0xb7b2bb

    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object/from16 v4, v22

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 586
    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v6, v2, v5

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v8, v2

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v10, p4

    invoke-direct/range {v2 .. v10}, Ldev/flexy/controlcenter/EditGallery;->drawIcon(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;FFFIF)V

    .line 587
    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->left:F

    const v3, 0x42533333    # 52.8f

    mul-float v3, v3, v18

    add-float v13, v2, v3

    .line 590
    move-object/from16 v0, p3

    iget-object v12, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    const/high16 v15, 0x41400000    # 12.0f

    const/high16 v16, 0x41300000    # 11.0f

    const/16 v17, 0x258

    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v13

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v3, v3, v18

    sub-float v19, v2, v3

    move-object/from16 v10, p2

    move-object/from16 v11, p1

    move/from16 v18, v9

    invoke-virtual/range {v10 .. v19}, Ldev/flexy/controlcenter/CCView;->drawTextFit(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFFIIF)V

    goto/16 :goto_0

    .line 592
    :cond_4
    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_8

    .line 593
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v5, v2, v3

    .line 594
    const v2, -0xb7b2bb

    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object/from16 v4, v22

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 596
    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v14, 0x0

    const v2, -0x60808

    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v15

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    move-object/from16 v11, v22

    move v13, v5

    invoke-virtual/range {v9 .. v15}, Ldev/flexy/controlcenter/CCView;->sliderFill(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFZI)V

    .line 597
    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->steps:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_5

    move-object/from16 v0, p3

    iget v14, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->steps:I

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, v22

    move v13, v5

    move/from16 v15, p4

    invoke-direct/range {v9 .. v15}, Ldev/flexy/controlcenter/EditGallery;->drawSteps(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FIF)V

    .line 598
    :cond_5
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    if-eqz v2, :cond_6

    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    .line 599
    :goto_1
    if-eqz v4, :cond_1

    .line 600
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x41c80000    # 25.0f

    mul-float v3, v3, v18

    sub-float v6, v2, v3

    const/high16 v2, 0x42100000    # 36.0f

    .line 601
    invoke-static {v4, v2}, Ldev/flexy/controlcenter/Glyphs;->boxPt(Ljava/lang/String;F)F

    move-result v2

    mul-float v2, v2, v18

    mul-float/2addr v2, v8

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v7, v2, v3

    .line 602
    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I

    if-eqz v2, :cond_7

    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I

    :goto_2
    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    .line 600
    invoke-virtual/range {v2 .. v8}, Ldev/flexy/controlcenter/CCView;->glyphFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto/16 :goto_0

    .line 598
    :cond_6
    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->glyph:Ljava/lang/String;

    goto :goto_1

    .line 602
    :cond_7
    const v2, -0xff7701

    goto :goto_2

    .line 605
    :cond_8
    const/high16 v2, 0x41e00000    # 28.0f

    mul-float v5, v2, v18

    const v2, -0xb7b2bb

    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object/from16 v4, v22

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 606
    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float v3, v3, v18

    add-float v6, v2, v3

    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41e80000    # 29.0f

    mul-float v3, v3, v18

    add-float v7, v2, v3

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v8, v2

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v10, p4

    invoke-direct/range {v2 .. v10}, Ldev/flexy/controlcenter/EditGallery;->drawIcon(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;FFFIF)V

    .line 607
    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->left:F

    const v3, 0x417ccccd    # 15.8f

    mul-float v3, v3, v18

    add-float v5, v2, v3

    .line 608
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float v3, v3, v18

    sub-float v10, v2, v3

    .line 609
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->innerSub:Ljava/lang/String;

    if-eqz v2, :cond_a

    .line 611
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->inner:Ljava/lang/String;

    if-eqz v2, :cond_9

    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->inner:Ljava/lang/String;

    :goto_3
    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x42120000    # 36.5f

    mul-float v3, v3, v18

    sub-float v6, v2, v3

    const/high16 v7, 0x41700000    # 15.0f

    const/16 v8, 0x258

    const/4 v11, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-virtual/range {v2 .. v11}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 613
    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->innerSub:Ljava/lang/String;

    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x419c0000    # 19.5f

    mul-float v3, v3, v18

    sub-float v6, v2, v3

    const/high16 v7, 0x41700000    # 15.0f

    const/16 v8, 0x190

    const v2, -0x66000001

    .line 614
    move/from16 v0, p4

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    const/4 v11, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    .line 613
    invoke-virtual/range {v2 .. v11}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto/16 :goto_0

    .line 611
    :cond_9
    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    goto :goto_3

    .line 615
    :cond_a
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->inner:Ljava/lang/String;

    if-eqz v2, :cond_b

    .line 617
    move-object/from16 v0, p3

    iget-object v13, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->inner:Ljava/lang/String;

    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x41c80000    # 25.0f

    mul-float v3, v3, v18

    sub-float v15, v2, v3

    const/high16 v16, 0x41700000    # 15.0f

    const/high16 v17, 0x41500000    # 13.0f

    const/16 v18, 0x258

    move-object/from16 v11, p2

    move-object/from16 v12, p1

    move v14, v5

    move/from16 v19, v9

    move/from16 v20, v10

    invoke-virtual/range {v11 .. v20}, Ldev/flexy/controlcenter/CCView;->drawTextFit(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFFIIF)V

    goto/16 :goto_0

    .line 621
    :cond_b
    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    move-object/from16 v0, v22

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x419c0000    # 19.5f

    mul-float v3, v3, v18

    sub-float v6, v2, v3

    const/high16 v7, 0x41700000    # 15.0f

    const/16 v8, 0x258

    const/4 v11, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-virtual/range {v2 .. v11}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto/16 :goto_0
.end method

.method private drawLitRim(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFF)V
    .locals 9

    .prologue
    .line 540
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    .line 541
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimShaderH:F

    cmpl-float v0, v4, v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v0

    if-nez v0, :cond_1

    .line 542
    :cond_0
    iput v4, p0, Ldev/flexy/controlcenter/EditGallery;->rimShaderH:F

    .line 543
    iget-object v8, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x6

    new-array v5, v5, [I

    fill-array-data v5, :array_0

    const/4 v6, 0x6

    new-array v6, v6, [F

    fill-array-data v6, :array_1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 549
    :cond_1
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimMatrix:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    iget v2, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 550
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->rimMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 551
    invoke-static {p5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 552
    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f2e147b    # 0.68f

    mul-float/2addr v2, p4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 553
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3fd9999a    # 1.7f

    mul-float/2addr v3, p4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 555
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 556
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    const/high16 v4, 0x41e00000    # 28.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 557
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v3, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 558
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v2, v4

    add-float/2addr v4, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v2, v5

    add-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 559
    const/4 v3, 0x0

    sub-float v4, p3, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    sub-float v2, v4, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 560
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 562
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 563
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    const/high16 v3, 0x42680000    # 58.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 564
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 565
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v1, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 566
    const/4 v0, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v1, p3, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 567
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->rimLit:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 568
    return-void

    .line 543
    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        0xffffff
        0xffffff
        -0x1
        -0x1
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3d851eb8    # 0.065f
        0x3ea66666    # 0.325f
        0x3f2ccccd    # 0.675f
        0x3f6f5c29    # 0.935f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawSearch(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    .locals 19

    .prologue
    .line 428
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v16

    .line 430
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->field:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/EditGallery;->field(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v4

    .line 431
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v4, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 432
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v5, v2, v3

    .line 433
    const/4 v14, 0x0

    .line 434
    if-eqz p4, :cond_6

    .line 438
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->glassLive()Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    move v12, v2

    .line 439
    :goto_0
    if-nez v12, :cond_0

    .line 441
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    const v6, 0x3f2e147b    # 0.68f

    mul-float v6, v6, v16

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 442
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    const/high16 v3, 0xa000000

    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 443
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v2, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 444
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    neg-float v3, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v6

    neg-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    invoke-virtual {v2, v3, v6}, Landroid/graphics/RectF;->inset(FF)V

    .line 445
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    add-float/2addr v3, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    .line 446
    invoke-virtual {v6}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v6, v5

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    .line 445
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 449
    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->glassNodes:Ldev/flexy/controlcenter/GalleryGlass;

    const/high16 v3, 0x41880000    # 17.0f

    mul-float v6, v3, v16

    const v7, -0xdddbdf

    const v8, 0x66616161

    .line 450
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v11

    move-object/from16 v3, p1

    move/from16 v9, p3

    .line 449
    invoke-virtual/range {v2 .. v11}, Ldev/flexy/controlcenter/GalleryGlass;->capsule(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)V

    invoke-static {}, Ldev/flexy/controlcenter/OwegvSearch;->drew()Z

    move-result v2

    if-nez v2, :cond_1

    .line 451
    if-eqz v12, :cond_5

    .line 452
    sget-object v8, Ldev/flexy/controlcenter/CCView;->LOOK_SEARCH:Ldev/flexy/controlcenter/Glass$Look;

    const/4 v11, 0x0

    const/4 v13, 0x0

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    move-object v9, v4

    move v10, v5

    move/from16 v12, p3

    invoke-virtual/range {v6 .. v13}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 456
    :cond_1
    :goto_1
    const/4 v2, 0x1

    .line 462
    :goto_2
    if-nez v2, :cond_2

    .line 463
    const v2, -0xc6c4c9

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 464
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    const v6, 0x3ecccccd    # 0.4f

    mul-float v6, v6, v16

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 465
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    const v3, 0x17ffffff

    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 466
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v2, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 467
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    invoke-virtual {v2, v3, v6}, Landroid/graphics/RectF;->inset(FF)V

    .line 468
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/EditGallery;->rim:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v5, v5, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 470
    :cond_2
    const v2, 0x6effffff

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    .line 472
    const/high16 v2, 0x41c80000    # 25.0f

    mul-float v7, v2, v16

    .line 473
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    if-eqz v2, :cond_7

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    move-object v3, v2

    .line 474
    :goto_3
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_3
    const/4 v2, 0x1

    .line 475
    :goto_4
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    if-eqz v5, :cond_9

    .line 477
    const-string v9, "search"

    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41980000    # 19.0f

    mul-float v3, v3, v16

    add-float v5, v2, v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object v4, v9

    invoke-virtual/range {v2 .. v8}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 504
    :goto_5
    return-void

    .line 438
    :cond_4
    const/4 v2, 0x0

    move v12, v2

    goto/16 :goto_0

    :cond_5
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v6, v16

    move/from16 v7, p3

    .line 454
    :try_start_1
    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/EditGallery;->drawLitRim(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFF)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    .line 457
    :catch_0
    move-exception v2

    .line 458
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Ldev/flexy/controlcenter/EditGallery;->nodesFailed:Z

    .line 459
    const-string v3, "gallery: no glass capsule from now on"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    move v2, v14

    goto/16 :goto_2

    .line 473
    :cond_7
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    move-object v3, v2

    goto :goto_3

    .line 474
    :cond_8
    const/4 v2, 0x0

    goto :goto_4

    .line 480
    :cond_9
    if-eqz v2, :cond_a

    .line 484
    const/high16 v2, 0x41a00000    # 20.0f

    .line 485
    const/16 v3, 0x190

    move-object/from16 v0, p2

    invoke-virtual {v0, v2, v3, v8}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v3

    sget-object v5, Ldev/flexy/controlcenter/FeatureEdit$T;->SEARCH:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 486
    const/high16 v5, 0x41980000    # 19.0f

    mul-float v5, v5, v16

    .line 487
    const v6, 0x4144cccd    # 12.3f

    mul-float v6, v6, v16

    .line 488
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v9

    const v10, 0x420b3333    # 34.8f

    mul-float v10, v10, v16

    sub-float/2addr v9, v10

    add-float v10, v5, v6

    add-float/2addr v3, v10

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 489
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v3, v10

    sub-float v3, v9, v3

    .line 490
    const-string v11, "search"

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v5, v9

    add-float v12, v3, v9

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    move v14, v7

    move v15, v8

    invoke-virtual/range {v9 .. v15}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 491
    sget-object v11, Ldev/flexy/controlcenter/FeatureEdit$T;->SEARCH:Ljava/lang/String;

    add-float v7, v3, v5

    add-float v12, v7, v6

    .line 492
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    const v9, 0x3eb5c28f    # 0.355f

    mul-float/2addr v9, v2

    mul-float v9, v9, v16

    add-float v13, v7, v9

    const/16 v15, 0x190

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v5

    add-float/2addr v3, v6

    sub-float v3, v4, v3

    const/high16 v4, 0x41400000    # 12.0f

    mul-float v4, v4, v16

    sub-float v17, v3, v4

    const/16 v18, 0x0

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    move v14, v2

    move/from16 v16, v8

    .line 491
    invoke-virtual/range {v9 .. v18}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto/16 :goto_5

    .line 496
    :cond_a
    const-string v11, "search"

    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x41980000    # 19.0f

    mul-float v5, v5, v16

    add-float v12, v2, v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    move v14, v7

    move v15, v8

    invoke-virtual/range {v9 .. v15}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 497
    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x42100000    # 36.0f

    mul-float v5, v5, v16

    add-float v8, v2, v5

    .line 498
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v5, v5, v16

    add-float v9, v2, v5

    const/high16 v10, 0x41880000    # 17.0f

    const/16 v11, 0x190

    const/4 v2, -0x1

    .line 499
    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v12

    iget v2, v4, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x42200000    # 40.0f

    mul-float v5, v5, v16

    sub-float/2addr v2, v5

    sub-float v13, v2, v8

    const/4 v14, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    move-object v7, v3

    .line 498
    invoke-virtual/range {v5 .. v14}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 501
    iget v2, v4, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x41900000    # 18.0f

    mul-float v3, v3, v16

    sub-float v7, v2, v3

    .line 502
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    const/high16 v2, 0x41080000    # 8.5f

    mul-float v9, v2, v16

    const v2, -0x6614140b

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v10}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 503
    const-string v6, "xmark"

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    const/high16 v2, 0x41500000    # 13.0f

    mul-float v9, v2, v16

    const v2, -0xc6c4c9

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v10}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto/16 :goto_5
.end method

.method private drawSection(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Section;F)V
    .locals 11

    .prologue
    const/4 v9, 0x1

    const/4 v10, -0x1

    const/high16 v6, 0x40000000    # 2.0f

    .line 507
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v7

    .line 508
    const v0, 0x43b73666

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v8

    .line 509
    iget-boolean v0, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->hairline:Z

    if-eqz v0, :cond_0

    .line 511
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3f2e147b    # 0.68f

    mul-float/2addr v1, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 512
    const v1, 0x41cf3330    # 25.899994f

    invoke-virtual {p2, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    iget v2, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->hairY:F

    div-float v3, v0, v6

    sub-float/2addr v2, v3

    const v3, 0x43b78ccd    # 367.1f

    invoke-virtual {p2, v3}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    iget v4, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->hairY:F

    div-float/2addr v0, v6

    add-float/2addr v4, v0

    const v0, 0x29ffffff

    .line 513
    invoke-static {v0, p4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v5

    move-object v0, p1

    .line 512
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 515
    :cond_0
    iget-object v0, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 530
    :goto_0
    return-void

    .line 518
    :cond_1
    const/high16 v0, 0x42000000    # 32.0f

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v0

    .line 519
    const/high16 v1, 0x41ec0000    # 29.5f

    mul-float/2addr v1, v7

    .line 520
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    iget v3, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    div-float v4, v1, v6

    sub-float/2addr v3, v4

    add-float v4, v0, v1

    iget v5, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    div-float/2addr v1, v6

    add-float/2addr v1, v5

    invoke-virtual {v2, v0, v3, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 521
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    const v0, 0x40d66666    # 6.7f

    mul-float v3, v0, v7

    iget v0, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->color:I

    invoke-static {v0, p4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    move-object v0, p2

    move-object v1, p1

    move v5, v9

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 522
    iget-object v0, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->glyph:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 523
    iget-object v2, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->glyph:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v0, 0x41b10000    # 22.125f

    mul-float v5, v0, v7

    .line 524
    invoke-static {v10, p4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p2

    move-object v1, p1

    .line 523
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 527
    :cond_2
    const/high16 v0, 0x428e0000    # 71.0f

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    .line 528
    iget-object v2, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    iget v0, p3, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    const v1, 0x40aa6666    # 5.325f

    mul-float/2addr v1, v7

    add-float v4, v0, v1

    const/high16 v5, 0x41700000    # 15.0f

    const/16 v6, 0x258

    .line 529
    invoke-static {v10, p4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    sub-float/2addr v8, v3

    move-object v0, p2

    move-object v1, p1

    .line 528
    invoke-virtual/range {v0 .. v9}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_0
.end method

.method private drawSections(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 401
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    .line 402
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float v6, v0, p4

    .line 403
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float v7, v0, p4

    move v2, v3

    .line 404
    :goto_0
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    .line 405
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 406
    iget-boolean v1, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->shown:Z

    if-eqz v1, :cond_0

    iget v1, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->bottom:F

    const/high16 v4, 0x42700000    # 60.0f

    mul-float/2addr v4, v5

    sub-float v4, v6, v4

    cmpg-float v1, v1, v4

    if-ltz v1, :cond_0

    iget v1, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    const/high16 v4, 0x42200000    # 40.0f

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    cmpl-float v1, v1, v4

    if-lez v1, :cond_1

    .line 404
    :cond_0
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    .line 409
    :cond_1
    invoke-direct {p0, p1, p2, v0, p3}, Ldev/flexy/controlcenter/EditGallery;->drawSection(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Section;F)V

    move v4, v3

    .line 410
    :goto_1
    iget-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_0

    .line 411
    iget-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 412
    iget-boolean v8, v1, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    if-eqz v8, :cond_2

    iget-object v8, v1, Ldev/flexy/controlcenter/EditCatalog$Item;->hit:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    cmpg-float v8, v8, v6

    if-ltz v8, :cond_2

    iget-object v8, v1, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    cmpl-float v8, v8, v7

    if-lez v8, :cond_3

    .line 410
    :cond_2
    :goto_2
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_1

    .line 413
    :cond_3
    invoke-direct {p0, p1, p2, v1, p3}, Ldev/flexy/controlcenter/EditGallery;->drawItem(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;F)V

    goto :goto_2

    .line 416
    :cond_4
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/EditCatalog;->nothing:Z

    if-eqz v0, :cond_5

    .line 417
    sget-object v2, Ldev/flexy/controlcenter/FeatureEdit$T;->NOTHING:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget v4, v0, Ldev/flexy/controlcenter/EditCatalog;->nothingY:F

    const/high16 v5, 0x41880000    # 17.0f

    const/16 v6, 0x190

    const v0, 0x6effffff

    .line 418
    invoke-static {v0, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object v0, p2

    move-object v1, p1

    .line 417
    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 420
    :cond_5
    return-void
.end method

.method private drawSteps(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FIF)V
    .locals 12

    .prologue
    .line 642
    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 643
    iget v2, p3, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v3, v4

    sub-float v10, v2, v3

    .line 644
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    .line 645
    const/4 v2, 0x1

    move v8, v2

    :goto_0
    move/from16 v0, p5

    if-ge v8, v0, :cond_5

    .line 646
    iget v2, p3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v3

    int-to-float v4, v8

    mul-float/2addr v3, v4

    move/from16 v0, p5

    int-to-float v4, v0

    div-float/2addr v3, v4

    add-float v6, v2, v3

    .line 648
    sub-float v2, v6, v10

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v9

    if-gez v2, :cond_1

    .line 645
    :cond_0
    :goto_1
    add-int/lit8 v2, v8, 0x1

    move v8, v2

    goto :goto_0

    .line 649
    :cond_1
    iget v2, p3, Landroid/graphics/RectF;->top:F

    add-float v2, v2, p4

    cmpg-float v2, v6, v2

    if-gez v2, :cond_2

    iget v2, p3, Landroid/graphics/RectF;->top:F

    add-float v2, v2, p4

    sub-float/2addr v2, v6

    .line 651
    :goto_2
    cmpl-float v3, v2, p4

    if-gez v3, :cond_0

    .line 652
    mul-float v3, p4, p4

    mul-float/2addr v2, v2

    sub-float v2, v3, v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v5, v2

    .line 653
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v5, v2

    if-ltz v2, :cond_0

    .line 654
    cmpg-float v2, v6, v10

    if-gez v2, :cond_4

    const v2, 0x29ffffff

    .line 655
    :goto_3
    sub-float v3, v11, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v9, v4

    sub-float v4, v6, v4

    add-float/2addr v5, v11

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v9, v7

    add-float/2addr v6, v7

    .line 656
    move/from16 v0, p6

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {p2, v2}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v7

    move-object v2, p1

    .line 655
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 650
    :cond_2
    iget v2, p3, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v2, p4

    cmpl-float v2, v6, v2

    if-lez v2, :cond_3

    iget v2, p3, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v2, p4

    sub-float v2, v6, v2

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    goto :goto_2

    .line 654
    :cond_4
    const/high16 v2, 0x29000000

    goto :goto_3

    .line 658
    :cond_5
    return-void
.end method

.method private endTouch()V
    .locals 6

    .prologue
    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 892
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    .line 893
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_0

    .line 894
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    .line 895
    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    .line 897
    :cond_0
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    if-eqz v1, :cond_2

    .line 898
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v2, 0x0

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 899
    iget v1, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    :cond_1
    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 901
    :cond_2
    iput-boolean v5, p0, Ldev/flexy/controlcenter/EditGallery;->draggingSheet:Z

    .line 902
    iput-boolean v5, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    .line 903
    iput v5, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    .line 904
    return-void
.end method

.method private field(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 5

    .prologue
    .line 306
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 307
    const v1, 0x41cf3330    # 25.899994f

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 308
    const v2, 0x4206cccd    # 33.7f

    mul-float/2addr v2, v0

    const v3, 0x43aa999a    # 341.2f

    mul-float/2addr v3, v0

    add-float/2addr v3, v1

    const v4, 0x429d999a    # 78.8f

    mul-float/2addr v0, v4

    invoke-virtual {p2, v1, v2, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 309
    return-object p2
.end method

.method static forgetScroll()V
    .locals 1

    .prologue
    .line 274
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/EditGallery;->savedScroll:F

    .line 275
    return-void
.end method

.method private itemAt(FF)Ldev/flexy/controlcenter/EditCatalog$Item;
    .locals 4

    .prologue
    .line 907
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 908
    iget-boolean v2, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->shown:Z

    if-eqz v2, :cond_0

    .line 909
    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 910
    iget-boolean v3, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    if-eqz v3, :cond_1

    iget-object v3, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->hit:Landroid/graphics/RectF;

    invoke-virtual {v3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 913
    :goto_0
    return-object v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic lambda$sectionMenu$0(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V
    .locals 2

    .prologue
    .line 973
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    .line 974
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    .line 975
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 976
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V

    .line 977
    return-void
.end method

.method static synthetic lambda$sectionMenu$1(Ldev/flexy/controlcenter/EditGallery;Ljava/lang/String;Ldev/flexy/controlcenter/CCView;)V
    .locals 2

    .prologue
    .line 981
    iput-object p1, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    .line 982
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    .line 983
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 984
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V

    .line 985
    return-void
.end method

.method static open(Ldev/flexy/controlcenter/CCView;)V
    .locals 4

    .prologue
    .line 209
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ldev/flexy/controlcenter/EditGallery;->current:Ldev/flexy/controlcenter/EditGallery;

    if-eqz v0, :cond_1

    .line 221
    :cond_0
    :goto_0
    return-void

    .line 210
    :cond_1
    new-instance v0, Ldev/flexy/controlcenter/EditGallery;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/EditGallery;-><init>(Ldev/flexy/controlcenter/CCView;)V

    .line 211
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V

    .line 212
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 213
    sput-object v0, Ldev/flexy/controlcenter/EditGallery;->openNow:Ldev/flexy/controlcenter/EditGallery;

    .line 214
    sput-object v0, Ldev/flexy/controlcenter/EditGallery;->current:Ldev/flexy/controlcenter/EditGallery;

    .line 216
    iget-object v1, v0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v2, 0x0

    iget v0, v0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    sget v3, Ldev/flexy/controlcenter/EditGallery;->savedScroll:F

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 218
    :catch_0
    move-exception v0

    .line 219
    const-string v1, "gallery open"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method private relayoutContent(Ldev/flexy/controlcenter/CCView;)V
    .locals 3

    .prologue
    .line 295
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/EditCatalog;->layout(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->updateMax(Ldev/flexy/controlcenter/CCView;)V

    .line 297
    return-void
.end method

.method private releasePress()V
    .locals 4

    .prologue
    .line 887
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    .line 888
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 889
    :cond_0
    return-void
.end method

.method private sectionMenu(Ldev/flexy/controlcenter/CCView;)V
    .locals 5

    .prologue
    .line 968
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->closing:Z

    if-eqz v0, :cond_0

    .line 988
    :goto_0
    return-void

    .line 969
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/EditGallery;->field(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    .line 970
    const/4 v1, 0x0

    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 971
    new-instance v1, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Menu;-><init>()V

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Ldev/flexy/controlcenter/Menu;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "search"

    sget-object v2, Ldev/flexy/controlcenter/FeatureEdit$T;->SECTIONS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->header(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Menu;

    move-result-object v1

    .line 972
    sget-object v2, Ldev/flexy/controlcenter/FeatureEdit$T;->ALL:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/EditGallery$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    .line 978
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/EditCatalog;->sectionTitles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 980
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {p0, v0, p1}, Ldev/flexy/controlcenter/EditGallery$$Lambda$2;->lambdaFactory$(Ldev/flexy/controlcenter/EditGallery;Ljava/lang/String;Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-virtual {v1, v0, v3, v4}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    goto :goto_2

    .line 972
    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    .line 987
    :cond_2
    invoke-virtual {v1, p1}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;

    goto :goto_0
.end method

.method private settleScroll(F)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 842
    iput-boolean v1, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    .line 843
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 844
    cmpg-float v3, v2, v0

    if-ltz v3, :cond_0

    iget v3, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    cmpl-float v3, v2, v3

    if-lez v3, :cond_2

    .line 845
    :cond_0
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iput p1, v1, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 846
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    cmpg-float v2, v2, v0

    if-gez v2, :cond_1

    :goto_0
    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 852
    :goto_1
    return-void

    .line 846
    :cond_1
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    goto :goto_0

    .line 848
    :cond_2
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 849
    iput p1, p0, Ldev/flexy/controlcenter/EditGallery;->flingV:F

    .line 850
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x42480000    # 50.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    const/4 v0, 0x1

    :goto_2
    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    goto :goto_1

    :cond_3
    move v0, v1

    goto :goto_2
.end method

.method static sheetProgress()F
    .locals 1

    .prologue
    .line 262
    sget-object v0, Ldev/flexy/controlcenter/EditGallery;->current:Ldev/flexy/controlcenter/EditGallery;

    .line 263
    if-eqz v0, :cond_0

    iget-object v0, v0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static sheetRising()Z
    .locals 1

    .prologue
    .line 268
    sget-object v0, Ldev/flexy/controlcenter/EditGallery;->current:Ldev/flexy/controlcenter/EditGallery;

    .line 269
    if-eqz v0, :cond_0

    iget-boolean v0, v0, Ldev/flexy/controlcenter/EditGallery;->closing:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private startScroll(F)V
    .locals 1

    .prologue
    .line 836
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    .line 837
    iput p1, p0, Ldev/flexy/controlcenter/EditGallery;->dragStart:F

    .line 838
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->scrollStart:F

    .line 839
    return-void
.end method

.method private startSheetDrag(F)V
    .locals 1

    .prologue
    .line 831
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->draggingSheet:Z

    .line 832
    iput p1, p0, Ldev/flexy/controlcenter/EditGallery;->dragStart:F

    .line 833
    return-void
.end method

.method private startTyping(Ldev/flexy/controlcenter/CCView;)V
    .locals 8

    .prologue
    .line 919
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->available()Z

    move-result v0

    if-nez v0, :cond_0

    .line 920
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->sectionMenu(Ldev/flexy/controlcenter/CCView;)V

    .line 964
    :goto_0
    return-void

    .line 923
    :cond_0
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 924
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->field:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/EditGallery;->field(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 928
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    .line 929
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 930
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    .line 931
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x42100000    # 36.0f

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iget v5, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v2

    iget v6, v1, Landroid/graphics/RectF;->right:F

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v0, v7

    sub-float v0, v6, v0

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v2

    invoke-virtual {v3, v4, v5, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 932
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    new-instance v2, Ldev/flexy/controlcenter/EditGallery$1;

    invoke-direct {v2, p0, p1}, Ldev/flexy/controlcenter/EditGallery$1;-><init>(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V

    invoke-static {p1, v0, v1, v2}, Ldev/flexy/controlcenter/EditSearch;->show(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Ljava/lang/String;Ldev/flexy/controlcenter/EditSearch$Listener;)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    .line 956
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    if-eqz v0, :cond_1

    .line 957
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    .line 958
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V

    .line 963
    :goto_1
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_0

    .line 961
    :cond_1
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->sectionMenu(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_1
.end method

.method private tap(Ldev/flexy/controlcenter/CCView;FF)V
    .locals 2

    .prologue
    .line 855
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    packed-switch v0, :pswitch_data_0

    .line 876
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 857
    :pswitch_1
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    goto :goto_0

    .line 860
    :pswitch_2
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->startTyping(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_0

    .line 863
    :pswitch_3
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    .line 864
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    .line 865
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 866
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_0

    .line 869
    :pswitch_4
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->contentTop()F

    move-result v0

    sub-float v0, p3, v0

    invoke-direct {p0, p2, v0}, Ldev/flexy/controlcenter/EditGallery;->itemAt(FF)Ldev/flexy/controlcenter/EditCatalog$Item;

    move-result-object v0

    .line 870
    if-eqz v0, :cond_0

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/EditGallery;->add(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/EditCatalog$Item;)V

    goto :goto_0

    .line 855
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method private touch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .locals 11

    .prologue
    const v8, 0x3ed70a3d    # 0.42f

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    .line 698
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 699
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 700
    const/4 v5, 0x6

    if-ne v0, v5, :cond_0

    .line 704
    iget v5, p0, Ldev/flexy/controlcenter/EditGallery;->lastY:F

    sub-float v5, p4, v5

    .line 705
    iget v6, p0, Ldev/flexy/controlcenter/EditGallery;->downX:F

    iget v7, p0, Ldev/flexy/controlcenter/EditGallery;->lastX:F

    sub-float v7, p3, v7

    add-float/2addr v6, v7

    iput v6, p0, Ldev/flexy/controlcenter/EditGallery;->downX:F

    .line 706
    iget v6, p0, Ldev/flexy/controlcenter/EditGallery;->downY:F

    add-float/2addr v6, v5

    iput v6, p0, Ldev/flexy/controlcenter/EditGallery;->downY:F

    .line 707
    iget v6, p0, Ldev/flexy/controlcenter/EditGallery;->dragStart:F

    add-float/2addr v5, v6

    iput v5, p0, Ldev/flexy/controlcenter/EditGallery;->dragStart:F

    .line 709
    :cond_0
    iput p3, p0, Ldev/flexy/controlcenter/EditGallery;->lastX:F

    .line 710
    iput p4, p0, Ldev/flexy/controlcenter/EditGallery;->lastY:F

    .line 711
    packed-switch v0, :pswitch_data_0

    .line 828
    :cond_1
    :goto_0
    return-void

    .line 713
    :pswitch_0
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->endTouch()V

    .line 714
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    .line 715
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 716
    iput p3, p0, Ldev/flexy/controlcenter/EditGallery;->downX:F

    .line 717
    iput p4, p0, Ldev/flexy/controlcenter/EditGallery;->downY:F

    .line 718
    iput-boolean v1, p0, Ldev/flexy/controlcenter/EditGallery;->moved:Z

    .line 720
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    if-eqz v0, :cond_2

    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 723
    :cond_2
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float/2addr v5, v4

    cmpl-float v0, v0, v5

    if-lez v0, :cond_5

    :cond_3
    move v0, v2

    .line 724
    :goto_1
    iget-boolean v5, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    if-eqz v5, :cond_6

    .line 725
    iput-boolean v1, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    .line 726
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v5, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v3, v5}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 730
    :cond_4
    :goto_2
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    cmpg-float v3, p4, v3

    if-gez v3, :cond_7

    .line 731
    iput v2, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    goto :goto_0

    :cond_5
    move v0, v1

    .line 723
    goto :goto_1

    .line 727
    :cond_6
    iget-object v5, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpl-float v3, v5, v3

    if-ltz v3, :cond_4

    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v5, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_4

    .line 728
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v5, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v3, v5}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    goto :goto_2

    .line 734
    :cond_7
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    cmpg-float v3, p4, v3

    if-gez v3, :cond_8

    .line 735
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    goto :goto_0

    .line 738
    :cond_8
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->contentTop()F

    move-result v3

    sub-float v3, p4, v3

    .line 739
    iget-object v5, p0, Ldev/flexy/controlcenter/EditGallery;->field:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v5}, Ldev/flexy/controlcenter/EditGallery;->field(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v5

    .line 741
    iget-object v6, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float v6, p4, v6

    invoke-virtual {v5, p3, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 742
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    if-nez v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    :cond_9
    move v1, v2

    .line 743
    :cond_a
    if-eqz v1, :cond_b

    iget v0, v5, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    cmpl-float v0, p3, v0

    if-lez v0, :cond_b

    const/4 v0, 0x4

    :goto_3
    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    goto/16 :goto_0

    :cond_b
    const/4 v0, 0x3

    goto :goto_3

    .line 746
    :cond_c
    invoke-direct {p0, p3, v3}, Ldev/flexy/controlcenter/EditGallery;->itemAt(FF)Ldev/flexy/controlcenter/EditCatalog$Item;

    move-result-object v1

    .line 747
    if-eqz v1, :cond_e

    .line 748
    const/4 v2, 0x5

    iput v2, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    .line 749
    iput-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 752
    if-eqz v0, :cond_d

    const-wide/16 v0, 0x0

    :goto_4
    iput-wide v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    .line 753
    iget-wide v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 752
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x64

    add-long/2addr v0, v2

    goto :goto_4

    .line 756
    :cond_e
    const/4 v0, 0x6

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    goto/16 :goto_0

    .line 760
    :pswitch_1
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 761
    :cond_f
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->downX:F

    sub-float v0, p3, v0

    .line 762
    iget v1, p0, Ldev/flexy/controlcenter/EditGallery;->downY:F

    sub-float v1, p4, v1

    .line 763
    iget-boolean v5, p0, Ldev/flexy/controlcenter/EditGallery;->moved:Z

    if-nez v5, :cond_10

    float-to-double v6, v0

    float-to-double v8, v1

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    iget v5, p0, Ldev/flexy/controlcenter/EditGallery;->slop:I

    int-to-double v8, v5

    cmpl-double v5, v6, v8

    if-lez v5, :cond_10

    .line 764
    iput-boolean v2, p0, Ldev/flexy/controlcenter/EditGallery;->moved:Z

    .line 765
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->releasePress()V

    .line 766
    iget v5, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_11

    .line 767
    invoke-direct {p0, p4}, Ldev/flexy/controlcenter/EditGallery;->startSheetDrag(F)V

    .line 773
    :cond_10
    :goto_5
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->draggingSheet:Z

    if-eqz v0, :cond_14

    .line 774
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x42400000    # 48.0f

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 775
    iget v1, p0, Ldev/flexy/controlcenter/EditGallery;->dragStart:F

    sub-float v1, p4, v1

    .line 776
    cmpl-float v2, v1, v3

    if-ltz v2, :cond_13

    div-float v0, v1, v0

    sub-float v0, v10, v0

    .line 777
    :goto_6
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 778
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 768
    :cond_11
    iget v5, p0, Ldev/flexy/controlcenter/EditGallery;->zone:I

    if-eq v5, v2, :cond_10

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_10

    .line 769
    cmpl-float v0, v1, v3

    if-lez v0, :cond_12

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_12

    invoke-direct {p0, p4}, Ldev/flexy/controlcenter/EditGallery;->startSheetDrag(F)V

    goto :goto_5

    .line 770
    :cond_12
    invoke-direct {p0, p4}, Ldev/flexy/controlcenter/EditGallery;->startScroll(F)V

    goto :goto_5

    .line 776
    :cond_13
    neg-float v1, v1

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v1

    div-float v0, v1, v0

    add-float/2addr v0, v10

    goto :goto_6

    .line 779
    :cond_14
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    if-eqz v0, :cond_1

    .line 780
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->scrollStart:F

    iget v1, p0, Ldev/flexy/controlcenter/EditGallery;->dragStart:F

    sub-float v1, p4, v1

    sub-float/2addr v0, v1

    .line 781
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 782
    cmpg-float v2, v0, v3

    if-gez v2, :cond_16

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    .line 785
    :cond_15
    :goto_7
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 786
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 783
    :cond_16
    iget v2, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    cmpl-float v2, v0, v2

    if-lez v2, :cond_15

    iget v2, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    iget v3, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    sub-float/2addr v0, v3

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    add-float/2addr v0, v2

    goto :goto_7

    .line 791
    :pswitch_2
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 793
    :cond_17
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_20

    .line 794
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v0, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 795
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    .line 797
    :goto_8
    iget-boolean v3, p0, Ldev/flexy/controlcenter/EditGallery;->draggingSheet:Z

    if-eqz v3, :cond_1c

    .line 798
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v5, 0x42400000    # 48.0f

    mul-float/2addr v5, v4

    sub-float/2addr v3, v5

    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 800
    iget-object v5, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/high16 v6, 0x3f400000    # 0.75f

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_18

    const/high16 v5, 0x44480000    # 800.0f

    mul-float/2addr v4, v5

    cmpl-float v4, v0, v4

    if-lez v4, :cond_19

    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpg-float v4, v4, v10

    if-gez v4, :cond_19

    :cond_18
    move v1, v2

    .line 803
    :cond_19
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    neg-float v0, v0

    div-float/2addr v0, v3

    iput v0, v2, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 804
    if-eqz v1, :cond_1b

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpg-float v0, v0, v10

    if-gez v0, :cond_1b

    .line 805
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    .line 814
    :cond_1a
    :goto_9
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->endTouch()V

    .line 815
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 807
    :cond_1b
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v10, v8, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_9

    .line 809
    :cond_1c
    iget-boolean v1, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    if-eqz v1, :cond_1d

    .line 810
    neg-float v0, v0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/EditGallery;->settleScroll(F)V

    goto :goto_9

    .line 811
    :cond_1d
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->moved:Z

    if-nez v0, :cond_1a

    .line 812
    invoke-direct {p0, p1, p3, p4}, Ldev/flexy/controlcenter/EditGallery;->tap(Ldev/flexy/controlcenter/CCView;FF)V

    goto :goto_9

    .line 819
    :pswitch_3
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->draggingSheet:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v10, v8, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 820
    :cond_1e
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    if-eqz v0, :cond_1f

    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/EditGallery;->settleScroll(F)V

    .line 821
    :cond_1f
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->endTouch()V

    .line 822
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    :cond_20
    move v0, v3

    goto :goto_8

    .line 711
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method private updateMax(Ldev/flexy/controlcenter/CCView;)V
    .locals 3

    .prologue
    .line 300
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->imeHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 301
    const/4 v1, 0x0

    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->cat:Ldev/flexy/controlcenter/EditCatalog;

    iget v2, v2, Ldev/flexy/controlcenter/EditCatalog;->height:F

    sub-float v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    .line 302
    return-void
.end method


# virtual methods
.method closeDamping()F
    .locals 1

    .prologue
    .line 244
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method closeResponse()F
    .locals 1

    .prologue
    .line 239
    const v0, 0x3e8f5c29    # 0.28f

    return v0
.end method

.method contains(FF)Z
    .locals 1

    .prologue
    .line 684
    const/4 v0, 0x1

    return v0
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .locals 11

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v1, 0x0

    .line 358
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 359
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 360
    const v2, 0x3a83126f    # 0.001f

    cmpg-float v2, p3, v2

    if-gtz v2, :cond_0

    .line 397
    :goto_0
    return-void

    .line 361
    :cond_0
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    int-to-float v3, v2

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    int-to-float v4, v2

    const/high16 v2, -0x67000000

    mul-float/2addr v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v5

    move-object v0, p1

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 362
    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x42180000    # 38.0f

    mul-float v5, v0, v9

    const v0, -0xdddbdf

    invoke-static {v0, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v2, p2

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 363
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 364
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    .line 365
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 364
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {p1, v0, v3, v4, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    const/high16 v4, 0x42180000    # 38.0f

    mul-float/2addr v3, v4

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-static {p1, v0, v3, v4}, Ldev/flexy/controlcenter/NcIcons;->clipSheet(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 366
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->contentTop()F

    move-result v3

    .line 369
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->nodesFailed:Z

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v7

    .line 370
    :goto_1
    if-eqz v0, :cond_1

    .line 372
    :try_start_0
    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->glassNodes:Ldev/flexy/controlcenter/GalleryGlass;

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ldev/flexy/controlcenter/GalleryGlass;->begin(II)Landroid/graphics/Canvas;

    move-result-object v4

    .line 373
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 374
    invoke-direct {p0, v4, p2, p3, v3}, Ldev/flexy/controlcenter/EditGallery;->drawSections(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 375
    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->glassNodes:Ldev/flexy/controlcenter/GalleryGlass;

    invoke-virtual {v4, p1}, Ldev/flexy/controlcenter/GalleryGlass;->end(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 383
    :cond_1
    :goto_2
    if-nez v0, :cond_2

    .line 384
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 385
    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 386
    invoke-direct {p0, p1, p2, p3, v3}, Ldev/flexy/controlcenter/EditGallery;->drawSections(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 387
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 389
    :cond_2
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 390
    invoke-direct {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/EditGallery;->drawSearch(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V

    .line 392
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, v9

    add-float/2addr v0, v1

    .line 393
    const/high16 v1, 0x42700000    # 60.0f

    mul-float/2addr v1, v9

    .line 394
    const/high16 v2, 0x40900000    # 4.5f

    mul-float v3, v2, v9

    .line 395
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    div-float v5, v1, v10

    sub-float/2addr v4, v5

    div-float v5, v3, v10

    sub-float v5, v0, v5

    iget-object v6, p0, Ldev/flexy/controlcenter/EditGallery;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    div-float/2addr v1, v10

    add-float/2addr v1, v6

    div-float v6, v3, v10

    add-float/2addr v0, v6

    invoke-virtual {v2, v4, v5, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 396
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->tmp:Landroid/graphics/RectF;

    div-float/2addr v3, v10

    const v0, 0x48ffffff

    invoke-static {v0, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    move-object v0, p2

    move-object v1, p1

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    goto/16 :goto_0

    :cond_3
    move v0, v8

    .line 369
    goto :goto_1

    .line 376
    :catch_0
    move-exception v0

    .line 377
    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->glassNodes:Ldev/flexy/controlcenter/GalleryGlass;

    invoke-virtual {v4}, Ldev/flexy/controlcenter/GalleryGlass;->abandon()V

    .line 378
    iput-boolean v7, p0, Ldev/flexy/controlcenter/EditGallery;->nodesFailed:Z

    .line 380
    const-string v4, "gallery: no glass capsule from now on"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v8

    goto :goto_2
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .locals 0

    .prologue
    .line 425
    return-void
.end method

.method keepsOnRotation()Z
    .locals 1

    .prologue
    .line 1007
    const/4 v0, 0x0

    return v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 281
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 282
    invoke-virtual {p1, v7}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 283
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    .line 284
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v0

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    .line 286
    iget-object v4, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    const v5, 0x426c6666    # 59.1f

    invoke-virtual {p1, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v6, v0

    add-float/2addr v6, v3

    invoke-virtual {v4, v1, v5, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 287
    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->toRadius:F

    .line 288
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->from:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 289
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->from:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->to:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float v1, v3, v1

    invoke-virtual {v0, v7, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 290
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->toRadius:F

    iput v0, p0, Ldev/flexy/controlcenter/EditGallery;->fromRadius:F

    .line 291
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V

    .line 292
    return-void
.end method

.method onBack(Ldev/flexy/controlcenter/CCView;)Z
    .locals 1

    .prologue
    .line 1012
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    if-nez v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->showing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1013
    :cond_0
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 1014
    const/4 v0, 0x1

    .line 1016
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 1021
    sget-object v1, Ldev/flexy/controlcenter/EditGallery;->openNow:Ldev/flexy/controlcenter/EditGallery;

    if-ne v1, p0, :cond_0

    sput-object v3, Ldev/flexy/controlcenter/EditGallery;->openNow:Ldev/flexy/controlcenter/EditGallery;

    .line 1022
    :cond_0
    sget-object v1, Ldev/flexy/controlcenter/EditGallery;->current:Ldev/flexy/controlcenter/EditGallery;

    if-ne v1, p0, :cond_1

    sput-object v3, Ldev/flexy/controlcenter/EditGallery;->current:Ldev/flexy/controlcenter/EditGallery;

    .line 1025
    :cond_1
    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 1026
    iget v1, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :cond_2
    sput v0, Ldev/flexy/controlcenter/EditGallery;->savedScroll:F

    .line 1027
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 1028
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    .line 1029
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->endTouch()V

    .line 1030
    iput-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 1033
    :try_start_0
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->prune(Ldev/flexy/controlcenter/Layout;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 1037
    :goto_0
    return-void

    .line 1034
    :catch_0
    move-exception v0

    .line 1035
    const-string v1, "gallery tiles"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .locals 2

    .prologue
    .line 690
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/EditGallery;->touch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 695
    :goto_0
    return-void

    .line 691
    :catch_0
    move-exception v0

    .line 692
    const-string v1, "gallery touch"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 693
    invoke-direct {p0}, Ldev/flexy/controlcenter/EditGallery;->endTouch()V

    goto :goto_0
.end method

.method openDamping()F
    .locals 1

    .prologue
    .line 233
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method openResponse()F
    .locals 1

    .prologue
    .line 228
    const v0, 0x3ed70a3d    # 0.42f

    return v0
.end method

.method restGone()F
    .locals 1

    .prologue
    .line 254
    const/4 v0, 0x0

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .locals 12

    .prologue
    const/4 v1, 0x1

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 320
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v2

    .line 321
    iget-boolean v3, p0, Ldev/flexy/controlcenter/EditGallery;->typing:Z

    if-eqz v3, :cond_0

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/EditGallery;->updateMax(Ldev/flexy/controlcenter/CCView;)V

    .line 322
    :cond_0
    iget-boolean v3, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    if-eqz v3, :cond_6

    .line 323
    iget v2, p0, Ldev/flexy/controlcenter/EditGallery;->flingV:F

    .line 324
    iget-object v3, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float v4, v2, p2

    add-float/2addr v3, v4

    .line 326
    const-wide v4, 0x3fefef9db22d0e56L    # 0.998

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float/2addr v6, p2

    float-to-double v6, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v2, v4

    iput v2, p0, Ldev/flexy/controlcenter/EditGallery;->flingV:F

    .line 327
    cmpg-float v2, v3, v0

    if-ltz v2, :cond_1

    iget v2, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    cmpl-float v2, v3, v2

    if-lez v2, :cond_5

    .line 328
    :cond_1
    iput-boolean v9, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    .line 329
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 330
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, p0, Ldev/flexy/controlcenter/EditGallery;->flingV:F

    iput v4, v2, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 331
    iget-object v2, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    cmpg-float v3, v3, v0

    if-gez v3, :cond_4

    :goto_0
    const v3, 0x3ee66666    # 0.45f

    invoke-virtual {v2, v0, v3, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    :cond_2
    :goto_1
    move v0, v1

    .line 340
    :goto_2
    iget-wide v2, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    cmp-long v2, v2, v10

    if-eqz v2, :cond_8

    .line 342
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->pressed:Ldev/flexy/controlcenter/EditCatalog$Item;

    if-nez v0, :cond_7

    .line 343
    iput-wide v10, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    .line 350
    :cond_3
    :goto_3
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    or-int/2addr v0, v1

    .line 351
    return v0

    .line 331
    :cond_4
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->maxScroll:F

    goto :goto_0

    .line 333
    :cond_5
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 334
    iget v0, p0, Ldev/flexy/controlcenter/EditGallery;->flingV:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v2, v3

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    iput-boolean v9, p0, Ldev/flexy/controlcenter/EditGallery;->flinging:Z

    goto :goto_1

    .line 337
    :cond_6
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditGallery;->scrolling:Z

    if-nez v0, :cond_9

    .line 338
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    or-int/2addr v0, v2

    goto :goto_2

    .line 344
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_3

    .line 345
    iput-wide v10, p0, Ldev/flexy/controlcenter/EditGallery;->pressAt:J

    .line 346
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery;->press:Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3e19999a    # 0.15f

    invoke-virtual {v0, v8, v2, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_3

    :cond_8
    move v1, v0

    goto :goto_3

    :cond_9
    move v0, v2

    goto :goto_2
.end method
