.class final Ldev/flexy/controlcenter/FocusList;
.super Ldev/flexy/controlcenter/Panel;
.source "FocusList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/FocusList$Row;
    }
.end annotation


# static fields
.field static final BAND:I = 0x1c000000

.field static final BOTTOM_MAX:F = 721.0f

.field static final CAPTION_BASE:F = 804.4f

.field static final CAPTION_PT:F = 12.0f

.field static final CARD_DOTS_D:F = 30.0f

.field static final CARD_DOTS_X:F = 34.7f

.field static final CARD_GLYPH_X:F = 35.7f

.field static final CARD_R:F = 34.0f

.field static final CARD_W:F = 306.0f

.field static final CARD_X:F = 43.0f

.field static final CLOSE_DAMPING:F = 1.0f

.field static final CLOSE_GONE:F = 0.5f

.field static final CLOSE_RESPONSE:F = 0.22f

.field static final DOTS_FILL:I = 0x4dffffff

.field static final DOTS_ON:I = 0x59000000

.field static final DOTS_X:F = 36.7f

.field static final DOT_D:F = 3.9f

.field static final DOT_GAP:F = 7.6f

.field static final EVENT_LINE:I = -0x66000001

.field static final EVENT_PT:F = 15.0f

.field static final FOOTER:F = 48.0f

.field static FOR_HOUR:Ljava/lang/String; = null

.field static final GLYPH_BOX:F = 22.0f

.field static final GLYPH_X:F = 36.7f

.field static final HEADER:F = 70.0f

.field static final LAND_CAPTION_BELOW:F = 5.5f

.field static final LAND_CAPTION_DY:F = 43.0f

.field static final LAND_PLUS_GAP:F = 24.0f

.field static final LAND_TAIL:F = 98.1f

.field private static final LOOK_ON:Ldev/flexy/controlcenter/Glass$Look;

.field static final MASK_PT:F = 19.0f

.field static NEW_MODE:Ljava/lang/String; = null

.field static final ON_FROM:F = 0.7f

.field static final ON_FROM_CLOSE:F = 0.5f

.field static final OPEN_DAMPING:F = 0.82f

.field static final OPEN_RESPONSE:F = 0.32f

.field static final OPTION:F = 43.5f

.field static final OPTION_PT:F = 17.0f

.field static final OPTION_X:F = 24.7f

.field private static final O_DAYPART:I = 0x1

.field private static final O_EVENT:I = 0x2

.field private static final O_HOUR:I = 0x0

.field static final PITCH:F = 86.4f

.field static final PLUS_BOX:F = 22.5f

.field static final PLUS_CX:F = 196.5f

.field static final PLUS_CY:F = 760.2f

.field static final PLUS_D:F = 51.2f

.field static final REST_GONE_AT:F = 0.6f

.field static final ROW_DAMPING:F = 0.77f

.field static final ROW_DELAY:F = 0.057f

.field static final ROW_FADE_FROM:F = 0.45f

.field static final ROW_H:F = 74.4f

.field static final ROW_ON_FILL:I = -0x9000001

.field static final ROW_RESPONSE:F = 0.57f

.field static final ROW_STAGGER:F = 0.026f

.field static final ROW_W:F = 308.4f

.field static final ROW_X:F = 42.3f

.field static final SETTINGS_PT:F = 15.0f

.field static final SOURCE_OUT:F = 0.5f

.field static final SOURCE_RETURN:F = 0.6f

.field static final STACK_DY:F = 1.9f

.field static final SUB1_BASE:F = 12.2f

.field static final SUB_PT:F = 12.0f

.field static final SUB_WHITE:I = -0x4c000001

.field static final TEXT_SIDE:F = 56.0f

.field static final TITLE_PT:F = 15.0f

.field static final TOP_MIN:F = 52.0f

.field static final TWO_SUB1_BASE:F = 7.3f

.field static final TWO_SUB2_BASE:F = 18.6f

.field static final TWO_TITLE_BASE:F = -6.7f

.field private static final T_CARD_BODY:I = 0x8

.field private static final T_CARD_DOTS:I = 0x5

.field private static final T_DOTS:I = 0x2

.field private static final T_HEADER:I = 0x4

.field private static final T_NONE:I = 0x0

.field private static final T_OPTION:I = 0x6

.field private static final T_PLUS:I = 0x3

.field private static final T_ROW:I = 0x1

.field private static final T_SETTINGS:I = 0x7

.field static UNTIL_EVENING:Ljava/lang/String;

.field static UNTIL_EVENT:Ljava/lang/String;

.field static UNTIL_MORNING:Ljava/lang/String;

.field static UNTIL_TOMORROW:Ljava/lang/String;


# instance fields
.field private final area:Landroid/graphics/RectF;

.field private boundVersion:I

.field private cardIndex:I

.field private cardOpen:Z

.field private final cardT:Ldev/flexy/controlcenter/Glass$Spring;

.field private final clip:Landroid/graphics/Path;

.field private final clipOf:Landroid/graphics/RectF;

.field private clipRad:F

.field private collapsed:Z

.field private downKind:I

.field private downX:F

.field private downY:F

.field private eventEnd:J

.field private hitIndex:I

.field private hitRow:Ldev/flexy/controlcenter/FocusList$Row;

.field private final hl:Landroid/graphics/RectF;

.field private land:Z

.field private lastX:F

.field private lastY:F

.field private listScroll:F

.field private final maskPaint:Landroid/graphics/Paint;

.field private final maskRect:Landroid/graphics/RectF;

.field private maxScroll:F

.field private maxScrollCard:F

.field private maxScrollList:F

.field private moved:Z

.field private openClock:F

.field private optCount:I

.field private final optKind:[I

.field private final optLine:[Ljava/lang/String;

.field private final optText:[Ljava/lang/String;

.field private placedOnce:Z

.field private final plus:Landroid/graphics/RectF;

.field private plusCX:F

.field private plusCardY:F

.field private plusListY:F

.field private plusNowX:F

.field private plusNowY:F

.field private final plusPress:Ldev/flexy/controlcenter/Glass$Press;

.field private final plusQ:Ldev/flexy/controlcenter/Glass$Spring;

.field private final plusShape:Landroid/graphics/RectF;

.field private plusStarted:Z

.field private plusVis:F

.field private pressIndex:I

.field private pressKind:I

.field private pressRow:Ldev/flexy/controlcenter/FocusList$Row;

.field private regionBottom:F

.field private regionTop:F

.field private final rows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusList$Row;",
            ">;"
        }
    .end annotation
.end field

.field private final scroll:Ldev/flexy/controlcenter/Glass$Spring;

.field private scrollStart:F

.field private scrolling:Z

.field private seenDown:Z

.field private slop:F

.field private sourceFailed:Z

.field private final tmp:Landroid/graphics/RectF;

.field private final xf:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 160
    invoke-static {}, Ldev/flexy/controlcenter/FocusList;->onLook()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->LOOK_ON:Ldev/flexy/controlcenter/Glass$Look;

    .line 218
    invoke-static {}, Ldev/flexy/controlcenter/FocusList;->loadText()V

    .line 219
    return-void
.end method

.method constructor <init>()V
    .locals 6

    .prologue
    const/4 v5, -0x1

    const v4, 0x3a83126f    # 0.001f

    const/4 v3, 0x3

    .line 369
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 283
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    .line 284
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->boundVersion:I

    .line 286
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->maskPaint:Landroid/graphics/Paint;

    .line 289
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->maskRect:Landroid/graphics/RectF;

    .line 290
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    .line 291
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusShape:Landroid/graphics/RectF;

    .line 292
    new-instance v0, Ldev/flexy/controlcenter/Glass$Press;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Press;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    .line 297
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f451eb8    # 0.77f

    const v2, 0x3f11eb85    # 0.57f

    .line 298
    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusQ:Ldev/flexy/controlcenter/Glass$Spring;

    .line 308
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f51eb85    # 0.82f

    const v2, 0x3ec28f5c    # 0.38f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    .line 310
    iput v5, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    .line 312
    new-array v0, v3, [Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->optText:[Ljava/lang/String;

    .line 313
    new-array v0, v3, [Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->optLine:[Ljava/lang/String;

    .line 314
    new-array v0, v3, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->optKind:[I

    .line 319
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f666666    # 0.9f

    const v2, 0x3ee66666    # 0.45f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    .line 337
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->plusVis:F

    .line 340
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->area:Landroid/graphics/RectF;

    .line 342
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->clip:Landroid/graphics/Path;

    .line 343
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->clipOf:Landroid/graphics/RectF;

    .line 344
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->clipRad:F

    .line 346
    const/high16 v0, 0x41c00000    # 24.0f

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->slop:F

    .line 360
    iput v5, p0, Ldev/flexy/controlcenter/FocusList;->pressIndex:I

    .line 364
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    .line 365
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->tmp:Landroid/graphics/RectF;

    .line 366
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->hl:Landroid/graphics/RectF;

    .line 370
    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->look:Ldev/flexy/controlcenter/Glass$Look;

    .line 371
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->continuous:Z

    .line 372
    return-void
.end method

.method private activeScroll(Ldev/flexy/controlcenter/CCView;)F
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 633
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    move v0, v2

    .line 641
    :goto_0
    return v0

    .line 634
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 635
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 636
    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-boolean v3, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-nez v3, :cond_1

    .line 634
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 637
    :cond_1
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v1, :cond_2

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->regionBottom:F

    .line 638
    :goto_2
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    sub-float/2addr v0, v1

    .line 639
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_0

    .line 637
    :cond_2
    const v1, 0x44344000    # 721.0f

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    goto :goto_2

    :cond_3
    move v0, v2

    .line 641
    goto :goto_0
.end method

.method private bind(Ldev/flexy/controlcenter/CCView;)V
    .locals 13

    .prologue
    const/4 v6, -0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 399
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->now()Ldev/flexy/controlcenter/FocusModes$Snapshot;

    move-result-object v8

    .line 400
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->version()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->boundVersion:I

    .line 401
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v0, :cond_2

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 402
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    move-object v1, v0

    .line 403
    :goto_0
    new-instance v9, Ljava/util/ArrayList;

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-direct {v9, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 404
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    move v3, v4

    move v5, v6

    .line 406
    :goto_1
    iget-object v0, v8, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v0, v0

    if-ge v3, v0, :cond_4

    .line 407
    iget-object v0, v8, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v10, v0, v3

    move v7, v4

    .line 409
    :goto_2
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_9

    .line 410
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 411
    iget-object v11, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v11, :cond_3

    iget-object v11, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-object v11, v11, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v12, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 413
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 417
    :goto_3
    if-nez v0, :cond_0

    new-instance v0, Ldev/flexy/controlcenter/FocusList$Row;

    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/FocusList$Row;-><init>(Ldev/flexy/controlcenter/FocusList$1;)V

    .line 418
    :cond_0
    iput-object v10, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 419
    iget-object v7, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v5, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 420
    :cond_1
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusList;->fit(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;)V

    .line 421
    iget-object v7, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 406
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_2
    move-object v1, v2

    .line 402
    goto :goto_0

    .line 409
    :cond_3
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_2

    .line 423
    :cond_4
    if-eqz v1, :cond_6

    .line 424
    if-ltz v5, :cond_5

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;->hasOptions()Z

    move-result v0

    if-nez v0, :cond_8

    .line 425
    :cond_5
    iput v6, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    .line 426
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    .line 427
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 433
    :cond_6
    :goto_4
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    if-eqz v0, :cond_7

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 434
    iput-object v2, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 435
    iput v4, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    .line 437
    :cond_7
    return-void

    .line 429
    :cond_8
    iput v5, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    goto :goto_4

    :cond_9
    move-object v0, v2

    goto :goto_3
.end method

.method private cardHeight()F
    .locals 3

    .prologue
    .line 680
    const/high16 v0, 0x428c0000    # 70.0f

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    int-to-float v1, v1

    const/high16 v2, 0x422e0000    # 43.5f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    add-float/2addr v0, v1

    return v0
.end method

.method private cardScroll(Ldev/flexy/controlcenter/CCView;I)F
    .locals 5

    .prologue
    const v4, 0x42accccd    # 86.4f

    const/4 v3, 0x0

    .line 646
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 647
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v1, :cond_0

    .line 649
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    .line 650
    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->regionBottom:F

    sub-float/2addr v1, v2

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 651
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 655
    :goto_0
    return v0

    .line 654
    :cond_0
    const/high16 v1, 0x42500000    # 52.0f

    int-to-float v2, p2

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->cardHeight()F

    move-result v2

    add-float/2addr v1, v2

    const v2, 0x44344000    # 721.0f

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    .line 655
    int-to-float v2, p2

    mul-float/2addr v2, v4

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_0
.end method

.method private static centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V
    .locals 3

    .prologue
    .line 1256
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1260
    :cond_0
    :goto_0
    return-void

    .line 1257
    :cond_1
    invoke-virtual {p1, p5, p6, p7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v0

    .line 1258
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 1259
    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v1, p3, v1

    invoke-virtual {p0, p2, v1, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_0
.end method

.method private closeCard()V
    .locals 6

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const v4, 0x3e99999a    # 0.3f

    const/4 v3, 0x0

    .line 839
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-nez v0, :cond_0

    .line 844
    :goto_0
    return-void

    .line 840
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    .line 841
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    .line 842
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->listScroll:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 843
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_0
.end method

.method private drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V
    .locals 5

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 1198
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 1199
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 1200
    if-lez v0, :cond_0

    if-gtz v1, :cond_1

    .line 1207
    :cond_0
    :goto_0
    return-void

    .line 1201
    :cond_1
    const/high16 v2, 0x41980000    # 19.0f

    mul-float/2addr v2, p5

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 1202
    int-to-float v0, v0

    mul-float/2addr v0, v2

    div-float/2addr v0, v4

    .line 1203
    int-to-float v1, v1

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    .line 1204
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->maskRect:Landroid/graphics/RectF;

    sub-float v3, p3, v0

    sub-float v4, p4, v1

    add-float/2addr v0, p3

    add-float/2addr v1, p4

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1205
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1206
    const/4 v0, 0x0

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->maskRect:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0
.end method

.method private drawOptions(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;FFF)V
    .locals 31

    .prologue
    .line 1144
    const v2, 0x3ecccccd    # 0.4f

    sub-float v2, p4, v2

    const v3, 0x3ee66666    # 0.45f

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float v26, p6, v2

    .line 1145
    const v2, 0x3a83126f    # 0.001f

    cmpg-float v2, v26, v2

    if-gtz v2, :cond_0

    .line 1190
    :goto_0
    return-void

    .line 1146
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v27

    .line 1147
    move-object/from16 v0, p3

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v28, v0

    .line 1148
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->clipRad:F

    cmpl-float v2, p5, v2

    if-nez v2, :cond_1

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->clipOf:Landroid/graphics/RectF;

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1149
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->clip:Landroid/graphics/Path;

    move-object/from16 v0, v28

    move/from16 v1, p5

    invoke-static {v2, v0, v1}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 1150
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->clipOf:Landroid/graphics/RectF;

    move-object/from16 v0, v28

    invoke-virtual {v2, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1151
    move/from16 v0, p5

    move-object/from16 v1, p0

    iput v0, v1, Ldev/flexy/controlcenter/FocusList;->clipRad:F

    .line 1153
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v29

    .line 1154
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->clip:Landroid/graphics/Path;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1155
    move-object/from16 v0, v28

    iget v2, v0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x428c0000    # 70.0f

    mul-float v3, v3, v27

    add-float v4, v2, v3

    .line 1156
    const/high16 v2, 0x422e0000    # 43.5f

    mul-float v30, v2, v27

    .line 1157
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    int-to-float v2, v2

    mul-float v2, v2, v30

    add-float v6, v4, v2

    .line 1158
    move-object/from16 v0, v28

    iget v3, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v28

    iget v5, v0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x1c000000

    move/from16 v0, v26

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v7

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1159
    const/4 v2, -0x1

    move/from16 v0, v26

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    .line 1160
    invoke-virtual/range {v28 .. v28}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x4245999a    # 49.4f

    mul-float v3, v3, v27

    sub-float v15, v2, v3

    .line 1161
    const/4 v2, 0x0

    :goto_1
    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    if-ge v2, v3, :cond_6

    .line 1162
    int-to-float v3, v2

    mul-float v3, v3, v30

    add-float/2addr v3, v4

    .line 1163
    if-lez v2, :cond_3

    .line 1164
    move-object/from16 v0, v28

    iget v8, v0, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float v9, v3, v5

    move-object/from16 v0, v28

    iget v10, v0, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x3f000000    # 0.5f

    add-float v11, v3, v5

    const v5, 0x26ffffff

    .line 1165
    move/from16 v0, v26

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p2

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v12

    move-object/from16 v7, p1

    .line 1164
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1167
    :cond_3
    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    const/4 v7, 0x6

    if-ne v5, v7, :cond_4

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/FocusList;->pressIndex:I

    if-ne v5, v2, :cond_4

    .line 1168
    move-object/from16 v0, v28

    iget v8, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v28

    iget v10, v0, Landroid/graphics/RectF;->right:F

    add-float v11, v3, v30

    const v5, 0x1fffffff

    move/from16 v0, v26

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p2

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v12

    move-object/from16 v7, p1

    move v9, v3

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1170
    :cond_4
    move-object/from16 v0, v28

    iget v5, v0, Landroid/graphics/RectF;->left:F

    const v7, 0x41c5999a    # 24.7f

    mul-float v7, v7, v27

    add-float v10, v5, v7

    .line 1171
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->optLine:[Ljava/lang/String;

    aget-object v5, v5, v2

    if-nez v5, :cond_5

    .line 1172
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->optText:[Ljava/lang/String;

    aget-object v9, v5, v2

    const v5, 0x41e1999a    # 28.2f

    mul-float v5, v5, v27

    add-float v11, v3, v5

    const/high16 v12, 0x41880000    # 17.0f

    const/16 v13, 0x190

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 1161
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 1175
    :cond_5
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->optText:[Ljava/lang/String;

    aget-object v9, v5, v2

    const v5, 0x419b3333    # 19.4f

    mul-float v5, v5, v27

    add-float v11, v3, v5

    const/high16 v12, 0x41880000    # 17.0f

    const/16 v13, 0x190

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 1177
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->optLine:[Ljava/lang/String;

    aget-object v18, v5, v2

    const/high16 v5, 0x42140000    # 37.0f

    mul-float v5, v5, v27

    add-float v20, v3, v5

    const/high16 v21, 0x41700000    # 15.0f

    const/16 v22, 0x258

    const v3, -0x66000001

    .line 1178
    move/from16 v0, v26

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v23

    const/16 v25, 0x1

    move-object/from16 v16, p2

    move-object/from16 v17, p1

    move/from16 v19, v10

    move/from16 v24, v15

    .line 1177
    invoke-virtual/range {v16 .. v25}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_2

    .line 1181
    :cond_6
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    const/4 v3, 0x7

    if-ne v2, v3, :cond_7

    .line 1182
    const/high16 v2, 0x40c00000    # 6.0f

    mul-float v2, v2, v27

    .line 1183
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->hl:Landroid/graphics/RectF;

    move-object/from16 v0, v28

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v2

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v5, v5, v27

    add-float/2addr v5, v6

    move-object/from16 v0, v28

    iget v7, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v7, v2

    move-object/from16 v0, v28

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x42400000    # 48.0f

    mul-float v9, v9, v27

    add-float/2addr v9, v6

    .line 1184
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    sub-float/2addr v8, v2

    .line 1183
    invoke-virtual {v3, v4, v5, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1185
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/FocusList;->hl:Landroid/graphics/RectF;

    const/high16 v3, 0x42080000    # 34.0f

    mul-float v3, v3, v27

    sub-float v10, v3, v2

    const v2, 0x1fffffff

    move/from16 v0, v26

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v11

    const/4 v12, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v12}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 1187
    :cond_7
    sget-object v9, Ldev/flexy/controlcenter/Text;->SETTINGS:Ljava/lang/String;

    invoke-virtual/range {v28 .. v28}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float v2, v2, v27

    add-float v11, v6, v2

    const/high16 v12, 0x41700000    # 15.0f

    const/16 v13, 0x190

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 1189
    move-object/from16 v0, p1

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_0
.end method

.method private drawPlus(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FLdev/flexy/controlcenter/FocusList$Row;F)V
    .locals 16

    .prologue
    .line 1217
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 1218
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->plusQ:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 1219
    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 1220
    move-object/from16 v0, p4

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->slot:Landroid/graphics/RectF;

    .line 1221
    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/FocusList;->fromWidth(Landroid/graphics/RectF;)F

    move-result v4

    .line 1222
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    .line 1223
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    .line 1225
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-nez v6, :cond_1

    .line 1226
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-static {v6, v10, v1}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v6

    move-object/from16 v0, p0

    iput v6, v0, Ldev/flexy/controlcenter/FocusList;->plusNowY:F

    .line 1227
    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    add-float/2addr v3, v4

    invoke-static {v3, v5, v2}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->plusNowX:F

    .line 1228
    invoke-static {v1}, Ldev/flexy/controlcenter/FocusList;->rowAlpha(F)F

    move-result v1

    .line 1236
    :goto_0
    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v2, :cond_0

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->plusVis:F

    mul-float/2addr v1, v2

    .line 1237
    :cond_0
    mul-float v7, v1, p3

    .line 1238
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v7, v1

    if-gtz v1, :cond_2

    .line 1251
    :goto_1
    return-void

    .line 1230
    :cond_1
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    .line 1231
    move-object/from16 v0, p4

    iget-object v7, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float v3, v10, v3

    mul-float/2addr v3, v1

    mul-float/2addr v3, v6

    add-float/2addr v3, v7

    move-object/from16 v0, p0

    iput v3, v0, Ldev/flexy/controlcenter/FocusList;->plusNowY:F

    .line 1232
    move-object/from16 v0, p4

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    add-float/2addr v3, v4

    mul-float/2addr v2, v6

    invoke-static {v3, v5, v2}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->plusNowX:F

    .line 1233
    invoke-static {v1}, Ldev/flexy/controlcenter/FocusList;->rowAlpha(F)F

    move-result v1

    mul-float v1, v1, p5

    goto :goto_0

    .line 1239
    :cond_2
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 1240
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->tmp:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/FocusList;->plusNowX:F

    sub-float/2addr v3, v1

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/FocusList;->plusNowY:F

    sub-float/2addr v4, v1

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/FocusList;->plusNowX:F

    add-float/2addr v5, v1

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/FocusList;->plusNowY:F

    add-float/2addr v1, v6

    invoke-virtual {v2, v3, v4, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1241
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->tmp:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->plusShape:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    invoke-virtual {v1, v2, v3, v9, v4}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    .line 1242
    sget-object v3, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusList;->plusShape:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->plusShape:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v5, v1, v2

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v8}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 1244
    const/4 v1, -0x1

    invoke-static {v1, v7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    .line 1245
    const-string v3, "plus"

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->plusShape:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->plusShape:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v1, 0x41b40000    # 22.5f

    mul-float/2addr v1, v9

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v6, 0x0

    aget v2, v2, v6

    mul-float v6, v1, v2

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v7}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 1248
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v1, :cond_3

    const/high16 v1, 0x422c0000    # 43.0f

    mul-float/2addr v1, v9

    .line 1249
    :goto_2
    sget-object v10, Ldev/flexy/controlcenter/FocusList;->NEW_MODE:Ljava/lang/String;

    move-object/from16 v0, p0

    iget v11, v0, Ldev/flexy/controlcenter/FocusList;->plusNowX:F

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->plusNowY:F

    add-float v12, v2, v1

    const/high16 v13, 0x41400000    # 12.0f

    const/16 v14, 0x1f4

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move v15, v7

    invoke-virtual/range {v8 .. v15}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    goto/16 :goto_1

    .line 1248
    :cond_3
    const v1, 0x4449199a    # 804.4f

    move-object/from16 v0, p2

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    sub-float/2addr v1, v10

    goto :goto_2
.end method

.method private drawRow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;FFFFZ)V
    .locals 22

    .prologue
    .line 1064
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v11

    .line 1065
    move-object/from16 v0, p3

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    move-object/from16 v20, v0

    .line 1066
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-eqz v1, :cond_2

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float v1, p5, v1

    const/high16 v2, 0x3f000000    # 0.5f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 1068
    :goto_0
    const/4 v2, 0x0

    move-object/from16 v0, p3

    iget v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v3, p4

    mul-float/2addr v2, v3

    mul-float v21, v2, v1

    .line 1069
    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-lez v1, :cond_3

    .line 1070
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList$Row;->shape:Landroid/graphics/RectF;

    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1071
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    .line 1072
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    .line 1073
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v2, 0x2

    const/4 v3, 0x0

    aput v3, v1, v2

    .line 1074
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v2, 0x3

    const/4 v3, 0x0

    aput v3, v1, v2

    .line 1078
    :goto_1
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList$Row;->shape:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->shape:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 1081
    if-eqz p8, :cond_4

    .line 1082
    :goto_2
    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->fromRadius:F

    const v3, 0x4214cccd    # 37.2f

    const/high16 v4, 0x42080000    # 34.0f

    .line 1083
    move/from16 v0, p4

    invoke-static {v3, v4, v0}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v3

    mul-float/2addr v3, v11

    move/from16 v0, p5

    invoke-static {v2, v3, v0}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    mul-float/2addr v2, v3

    .line 1082
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1086
    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-gtz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, p5, v1

    if-gez v1, :cond_5

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_5

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->source:Ldev/flexy/controlcenter/Module;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Module;->continuous()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_0
    const/4 v6, 0x1

    .line 1087
    :goto_3
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList$Row;->look:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v3, Ldev/flexy/controlcenter/FocusList;->LOOK_ON:Ldev/flexy/controlcenter/Glass$Look;

    move/from16 v0, v21

    invoke-virtual {v1, v2, v3, v0}, Ldev/flexy/controlcenter/Glass$Look;->lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;

    .line 1088
    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->look:Ldev/flexy/controlcenter/Glass$Look;

    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusList$Row;->shape:Landroid/graphics/RectF;

    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-lez v1, :cond_6

    const/4 v8, 0x0

    :goto_4
    move-object/from16 v1, p2

    move-object/from16 v2, p1

    move/from16 v7, p6

    invoke-virtual/range {v1 .. v8}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 1089
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, p7, v1

    if-gtz v1, :cond_7

    .line 1140
    :cond_1
    :goto_5
    return-void

    .line 1067
    :cond_2
    const v1, 0x3f333333    # 0.7f

    sub-float v1, p5, v1

    const v2, 0x3e99999a    # 0.3f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    goto/16 :goto_0

    .line 1076
    :cond_3
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->shape:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    invoke-virtual {v1, v2, v3, v11, v4}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    goto/16 :goto_1

    .line 1081
    :cond_4
    const/high16 p5, 0x3f800000    # 1.0f

    goto/16 :goto_2

    .line 1086
    :cond_5
    const/4 v6, 0x0

    goto :goto_3

    .line 1088
    :cond_6
    move-object/from16 v0, p3

    iget-object v8, v0, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    goto :goto_4

    .line 1090
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 1091
    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-gtz v1, :cond_8

    .line 1092
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v3, 0x2

    aget v1, v1, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1093
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v3, 0x0

    aget v1, v1, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->xf:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    move-object/from16 v0, p3

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v3, v4, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 1095
    :cond_8
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    .line 1096
    iget v3, v1, Landroid/graphics/RectF;->top:F

    const v4, 0x4214cccd    # 37.2f

    const/high16 v6, 0x420c0000    # 35.0f

    move/from16 v0, p4

    invoke-static {v4, v6, v0}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v4

    mul-float/2addr v4, v11

    add-float v10, v3, v4

    .line 1097
    const/4 v3, -0x1

    move-object/from16 v0, v20

    iget v4, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    move/from16 v0, v21

    invoke-static {v3, v4, v0}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v3

    move/from16 v0, p7

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v12

    .line 1098
    const/4 v3, -0x1

    const/high16 v4, -0x1000000

    move/from16 v0, v21

    invoke-static {v3, v4, v0}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v3

    move/from16 v0, p7

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    .line 1099
    const v4, -0x4c000001

    const v6, -0x757572

    move/from16 v0, v21

    invoke-static {v4, v6, v0}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v4

    move/from16 v0, p7

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    .line 1100
    iget v6, v1, Landroid/graphics/RectF;->left:F

    const v7, 0x4212cccd    # 36.7f

    const v8, 0x420ecccd    # 35.7f

    move/from16 v0, p4

    invoke-static {v7, v8, v0}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v7

    mul-float/2addr v7, v11

    add-float v9, v6, v7

    .line 1101
    move-object/from16 v0, v20

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_b

    .line 1102
    move-object/from16 v0, v20

    iget-object v8, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v12}, Ldev/flexy/controlcenter/FocusList;->drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    .line 1106
    :goto_6
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    .line 1107
    move-object/from16 v0, p3

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    if-eqz v6, :cond_9

    move-object/from16 v0, p3

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 1108
    :cond_9
    move-object/from16 v0, p3

    iget-object v14, v0, Ldev/flexy/controlcenter/FocusList$Row;->title:Ljava/lang/String;

    const v4, 0x40a9999a    # 5.3f

    mul-float/2addr v4, v11

    add-float v16, v10, v4

    const/high16 v17, 0x41700000    # 15.0f

    const/16 v18, 0x258

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v19, v3

    invoke-static/range {v12 .. v19}, Ldev/flexy/controlcenter/FocusList;->centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V

    .line 1124
    :goto_7
    invoke-virtual/range {v20 .. v20}, Ldev/flexy/controlcenter/FocusModes$Mode;->hasDots()Z

    move-result v3

    if-eqz v3, :cond_10

    .line 1125
    iget v3, v1, Landroid/graphics/RectF;->right:F

    const v4, 0x4212cccd    # 36.7f

    mul-float/2addr v4, v11

    sub-float/2addr v3, v4

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const v4, 0x420acccd    # 34.7f

    mul-float/2addr v4, v11

    sub-float/2addr v1, v4

    move/from16 v0, p4

    invoke-static {v3, v1, v0}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v14

    .line 1126
    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-lez v1, :cond_a

    .line 1127
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    const/4 v3, 0x5

    if-ne v1, v3, :cond_e

    const v1, 0x3f8a3d71    # 1.08f

    .line 1128
    :goto_8
    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v3, v11

    mul-float v16, v3, v1

    const v1, 0x4dffffff    # 5.3687088E8f

    mul-float v3, p7, p4

    .line 1129
    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v17

    move-object/from16 v12, p2

    move-object/from16 v13, p1

    move v15, v10

    .line 1128
    invoke-virtual/range {v12 .. v17}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 1132
    :cond_a
    const/4 v1, -0x1

    const/high16 v3, 0x59000000

    move/from16 v0, v21

    invoke-static {v1, v3, v0}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v3

    .line 1133
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_f

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    move-object/from16 v0, p3

    if-ne v1, v0, :cond_f

    const/high16 v1, 0x3f000000    # 0.5f

    :goto_9
    mul-float v1, v1, p7

    .line 1132
    invoke-static {v3, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v20

    .line 1134
    const/4 v1, -0x1

    :goto_a
    const/4 v3, 0x1

    if-gt v1, v3, :cond_10

    .line 1135
    int-to-float v3, v1

    const v4, 0x40f33333    # 7.6f

    mul-float/2addr v3, v4

    mul-float/2addr v3, v11

    add-float v17, v14, v3

    const v3, 0x3ff9999a    # 1.95f

    mul-float v19, v3, v11

    move-object/from16 v15, p2

    move-object/from16 v16, p1

    move/from16 v18, v10

    invoke-virtual/range {v15 .. v20}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 1134
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 1104
    :cond_b
    move-object/from16 v0, v20

    iget-object v15, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    move-object/from16 v0, v20

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    invoke-static {v6}, Ldev/flexy/controlcenter/FocusList;->glyphBox(Ljava/lang/String;)F

    move-result v6

    mul-float v18, v6, v11

    move-object/from16 v13, p2

    move-object/from16 v14, p1

    move/from16 v16, v9

    move/from16 v17, v10

    move/from16 v19, v12

    invoke-virtual/range {v13 .. v19}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto/16 :goto_6

    .line 1109
    :cond_c
    move-object/from16 v0, p3

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList$Row;->sub2:Ljava/lang/String;

    if-nez v6, :cond_d

    .line 1111
    move-object/from16 v0, p3

    iget-object v14, v0, Ldev/flexy/controlcenter/FocusList$Row;->title:Ljava/lang/String;

    const v6, 0x3fd9999a    # 1.7f

    mul-float/2addr v6, v11

    sub-float v16, v10, v6

    const/high16 v17, 0x41700000    # 15.0f

    const/16 v18, 0x258

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v19, v3

    invoke-static/range {v12 .. v19}, Ldev/flexy/controlcenter/FocusList;->centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V

    .line 1112
    move-object/from16 v0, p3

    iget-object v14, v0, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    const v3, 0x41433333    # 12.2f

    const v6, 0x4144cccd    # 12.3f

    move/from16 v0, p4

    invoke-static {v3, v6, v0}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v3

    mul-float/2addr v3, v11

    add-float v16, v10, v3

    const/high16 v17, 0x41400000    # 12.0f

    const/16 v18, 0x190

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v19, v4

    invoke-static/range {v12 .. v19}, Ldev/flexy/controlcenter/FocusList;->centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V

    goto/16 :goto_7

    .line 1117
    :cond_d
    move-object/from16 v0, p3

    iget-object v14, v0, Ldev/flexy/controlcenter/FocusList$Row;->title:Ljava/lang/String;

    const v6, -0x3f29999a    # -6.7f

    mul-float/2addr v6, v11

    add-float v16, v10, v6

    const/high16 v17, 0x41700000    # 15.0f

    const/16 v18, 0x258

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v19, v3

    invoke-static/range {v12 .. v19}, Ldev/flexy/controlcenter/FocusList;->centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V

    .line 1119
    move-object/from16 v0, p3

    iget-object v14, v0, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    const v3, 0x40e9999a    # 7.3f

    mul-float/2addr v3, v11

    add-float v16, v10, v3

    const/high16 v17, 0x41400000    # 12.0f

    const/16 v18, 0x190

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v19, v4

    invoke-static/range {v12 .. v19}, Ldev/flexy/controlcenter/FocusList;->centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V

    .line 1120
    move-object/from16 v0, p3

    iget-object v14, v0, Ldev/flexy/controlcenter/FocusList$Row;->sub2:Ljava/lang/String;

    const v3, 0x4194cccd    # 18.6f

    mul-float/2addr v3, v11

    add-float v16, v10, v3

    const/high16 v17, 0x41400000    # 12.0f

    const/16 v18, 0x190

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v19, v4

    invoke-static/range {v12 .. v19}, Ldev/flexy/controlcenter/FocusList;->centered(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFII)V

    goto/16 :goto_7

    .line 1127
    :cond_e
    const/high16 v1, 0x3f800000    # 1.0f

    goto/16 :goto_8

    .line 1133
    :cond_f
    const/high16 v1, 0x3f800000    # 1.0f

    goto/16 :goto_9

    .line 1138
    :cond_10
    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1139
    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-lez v1, :cond_1

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v10, p4

    move v11, v5

    move/from16 v12, p7

    invoke-direct/range {v6 .. v12}, Ldev/flexy/controlcenter/FocusList;->drawOptions(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;FFF)V

    goto/16 :goto_5
.end method

.method private drawRowAt(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IFZ)V
    .locals 9

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const v1, 0x3a83126f    # 0.001f

    .line 991
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/FocusList$Row;

    .line 992
    iget-object v0, v3, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_0

    iget-object v0, v3, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_0

    iget v0, v3, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 996
    :cond_0
    :goto_0
    return-void

    .line 993
    :cond_1
    iget v0, v3, Ldev/flexy/controlcenter/FocusList$Row;->drawGlass:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    iget v0, v3, Ldev/flexy/controlcenter/FocusList$Row;->drawContent:F

    cmpg-float v0, v0, v1

    if-lez v0, :cond_0

    .line 994
    :cond_2
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ne p3, v0, :cond_3

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    :goto_1
    iget v6, v3, Ldev/flexy/controlcenter/FocusList$Row;->drawGlass:F

    iget v7, v3, Ldev/flexy/controlcenter/FocusList$Row;->drawContent:F

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/FocusList;->drawRow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;FFFFZ)V

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    goto :goto_1
.end method

.method private drawSource(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;FF)V
    .locals 8

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    .line 1015
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->source:Ldev/flexy/controlcenter/Module;

    .line 1016
    if-eqz v1, :cond_0

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->hideSource:Z

    if-eqz v0, :cond_0

    iget-boolean v0, v1, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-eqz v0, :cond_1

    .line 1041
    :cond_0
    :goto_0
    return-void

    .line 1017
    :cond_1
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-eqz v0, :cond_2

    .line 1019
    sub-float v0, v5, p5

    const v2, 0x3ecccccc    # 0.39999998f

    div-float/2addr v0, v2

    .line 1018
    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    const v2, 0x3f19999a    # 0.6f

    div-float v2, p5, v2

    .line 1019
    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float/2addr v0, v2

    .line 1021
    :goto_1
    iget v2, p3, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    mul-float/2addr v2, p4

    mul-float/2addr v2, v0

    .line 1022
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, v2, v0

    if-lez v0, :cond_0

    .line 1023
    iget-object v0, v1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 1024
    iget-object v3, p3, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    .line 1025
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v4

    cmpg-float v4, v4, v5

    if-ltz v4, :cond_0

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v4, v4, v5

    if-ltz v4, :cond_0

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1026
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 1028
    :try_start_0
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 1030
    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v6, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v6

    .line 1031
    iget v6, v1, Ldev/flexy/controlcenter/Module;->h:I

    const/4 v7, 0x2

    if-lt v6, v7, :cond_3

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float v0, v3, v0

    .line 1030
    :goto_2
    invoke-virtual {p1, v5, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1032
    invoke-virtual {v1, p1, p2, v2}, Ldev/flexy/controlcenter/Module;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1039
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_0

    .line 1020
    :cond_2
    const/high16 v0, 0x3f000000    # 0.5f

    div-float v0, p5, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    sub-float v0, v5, v0

    goto :goto_1

    .line 1031
    :cond_3
    :try_start_1
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v0

    sub-float v0, v3, v0

    goto :goto_2

    .line 1033
    :catch_0
    move-exception v0

    .line 1034
    :try_start_2
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->sourceFailed:Z

    if-nez v1, :cond_4

    .line 1035
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->sourceFailed:Z

    .line 1036
    const-string v1, "focus list source"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1039
    :cond_4
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1040
    throw v0
.end method

.method private static fit(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;)V
    .locals 11

    .prologue
    const/16 v10, 0x20

    const/4 v9, 0x0

    const/4 v3, -0x1

    .line 441
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 442
    const v1, 0x43446666    # 196.4f

    mul-float v5, v1, v0

    .line 443
    iget-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 444
    :goto_0
    iget-object v1, p1, Ldev/flexy/controlcenter/FocusList$Row;->titleOf:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 445
    iput-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->titleOf:Ljava/lang/String;

    .line 446
    const/high16 v1, 0x41700000    # 15.0f

    const/16 v2, 0x258

    invoke-virtual {p0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 447
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v1, v5, v2}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->title:Ljava/lang/String;

    .line 449
    :cond_0
    iget-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;->subtitle()Ljava/lang/String;

    move-result-object v0

    .line 450
    if-nez v0, :cond_1

    const-string v0, ""

    .line 451
    :cond_1
    iget-object v1, p1, Ldev/flexy/controlcenter/FocusList$Row;->subOf:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 479
    :goto_1
    return-void

    .line 443
    :cond_2
    const-string v0, ""

    goto :goto_0

    .line 452
    :cond_3
    iput-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->subOf:Ljava/lang/String;

    .line 453
    const/high16 v1, 0x41400000    # 12.0f

    const/16 v2, 0x190

    invoke-virtual {p0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v6

    .line 454
    const/4 v1, 0x0

    iput-object v1, p1, Ldev/flexy/controlcenter/FocusList$Row;->sub2:Ljava/lang/String;

    .line 455
    invoke-virtual {v6, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpg-float v1, v1, v5

    if-gtz v1, :cond_4

    .line 456
    iput-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    goto :goto_1

    .line 461
    :cond_4
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 462
    invoke-virtual {v0, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    :goto_2
    if-lez v4, :cond_5

    .line 463
    invoke-virtual {v6, v0, v9, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;II)F

    move-result v1

    .line 464
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v6, v0, v7, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;II)F

    move-result v7

    .line 465
    cmpl-float v8, v1, v5

    if-lez v8, :cond_6

    .line 472
    :cond_5
    if-gez v3, :cond_7

    .line 473
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v6, v5, v1}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    goto :goto_1

    .line 466
    :cond_6
    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 467
    cmpg-float v7, v1, v2

    if-gez v7, :cond_8

    move v3, v4

    .line 462
    :goto_3
    add-int/lit8 v2, v4, 0x1

    invoke-virtual {v0, v10, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    move v2, v1

    goto :goto_2

    .line 476
    :cond_7
    invoke-virtual {v0, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    .line 477
    add-int/lit8 v1, v3, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v6, v5, v1}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 478
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/FocusList$Row;->sub2:Ljava/lang/String;

    goto :goto_1

    :cond_8
    move v1, v2

    goto :goto_3
.end method

.method private fromWidth(Landroid/graphics/RectF;)F
    .locals 2

    .prologue
    const/high16 v1, 0x40000000    # 2.0f

    .line 1004
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, v1

    goto :goto_0
.end method

.method private static glyphBox(Ljava/lang/String;)F
    .locals 2

    .prologue
    .line 1264
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    :goto_0
    packed-switch v0, :pswitch_data_0

    .line 1273
    const/high16 v0, 0x41b00000    # 22.0f

    :goto_1
    return v0

    .line 1264
    :sswitch_0
    const-string v1, "bed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :sswitch_1
    const-string v1, "person"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "focus.gamecontroller"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "focus.book"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    .line 1266
    :pswitch_0
    const/high16 v0, 0x41c80000    # 25.0f

    goto :goto_1

    .line 1268
    :pswitch_1
    const/high16 v0, 0x41ac0000    # 21.5f

    goto :goto_1

    .line 1271
    :pswitch_2
    const/high16 v0, 0x41c00000    # 24.0f

    goto :goto_1

    .line 1264
    nop

    :sswitch_data_0
    .sparse-switch
        -0x40cf99c1 -> :sswitch_3
        -0x3b1c64ab -> :sswitch_1
        0x17c81 -> :sswitch_0
        0x3e1a60e4 -> :sswitch_2
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private hit(Ldev/flexy/controlcenter/CCView;FF)I
    .locals 8

    .prologue
    const/4 v1, -0x1

    const/high16 v7, 0x422e0000    # 43.5f

    const/high16 v5, 0x428c0000    # 70.0f

    const/high16 v6, 0x3f000000    # 0.5f

    .line 1285
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 1286
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1287
    iput v1, p0, Ldev/flexy/controlcenter/FocusList;->hitIndex:I

    .line 1288
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v0, :cond_4

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v0, :cond_4

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 1289
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 1290
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    .line 1291
    invoke-virtual {v2, p2, p3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1292
    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1293
    iget v0, v2, Landroid/graphics/RectF;->top:F

    sub-float v0, p3, v0

    .line 1294
    mul-float v1, v5, v4

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1

    .line 1295
    iget v0, v2, Landroid/graphics/RectF;->right:F

    const v1, 0x420acccd    # 34.7f

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    sub-float v0, p2, v0

    .line 1296
    iget v1, v2, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x420c0000    # 35.0f

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    sub-float v1, p3, v1

    .line 1297
    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v4

    .line 1298
    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    mul-float v1, v2, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x5

    .line 1334
    :goto_0
    return v0

    .line 1298
    :cond_0
    const/4 v0, 0x4

    goto :goto_0

    .line 1300
    :cond_1
    mul-float v1, v5, v4

    sub-float v1, v0, v1

    mul-float v2, v7, v4

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 1301
    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    if-ge v1, v2, :cond_2

    .line 1302
    iput v1, p0, Ldev/flexy/controlcenter/FocusList;->hitIndex:I

    .line 1303
    const/4 v0, 0x6

    goto :goto_0

    .line 1305
    :cond_2
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    int-to-float v1, v1

    mul-float/2addr v1, v7

    add-float/2addr v1, v5

    const/high16 v2, 0x42400000    # 48.0f

    add-float/2addr v1, v2

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    const/4 v0, 0x7

    goto :goto_0

    .line 1306
    :cond_3
    const/16 v0, 0x8

    goto :goto_0

    .line 1311
    :cond_4
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->lead()I

    move-result v3

    .line 1312
    :goto_1
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_b

    .line 1313
    if-gez v1, :cond_6

    move v2, v3

    .line 1314
    :goto_2
    if-ltz v2, :cond_5

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_5

    if-ltz v1, :cond_7

    if-ne v2, v3, :cond_7

    .line 1312
    :cond_5
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_6
    move v2, v1

    .line 1313
    goto :goto_2

    .line 1315
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 1316
    iget v5, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ne v2, v5, :cond_8

    iget-boolean v5, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-nez v5, :cond_5

    .line 1317
    :cond_8
    iget v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_5

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    invoke-virtual {v5, p2, p3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1318
    if-eq v2, v3, :cond_9

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->q:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v5}, Ldev/flexy/controlcenter/FocusList;->rowAlpha(F)F

    move-result v5

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_5

    .line 1319
    :cond_9
    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1320
    iput v2, p0, Ldev/flexy/controlcenter/FocusList;->hitIndex:I

    .line 1321
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-nez v1, :cond_a

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/FocusModes$Mode;->hasDots()Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x42800000    # 64.0f

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_a

    const/4 v0, 0x2

    goto/16 :goto_0

    .line 1322
    :cond_a
    const/4 v0, 0x1

    goto/16 :goto_0

    .line 1324
    :cond_b
    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, v4

    .line 1327
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->plusNowX:F

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v1, v2

    .line 1328
    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->plusNowY:F

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    .line 1329
    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->plusVis:F

    cmpl-float v3, v3, v6

    if-ltz v3, :cond_c

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->plusQ:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v3}, Ldev/flexy/controlcenter/FocusList;->rowAlpha(F)F

    move-result v3

    cmpl-float v3, v3, v6

    if-ltz v3, :cond_c

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v1

    sub-float/2addr v3, v0

    cmpl-float v3, p2, v3

    if-ltz v3, :cond_c

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v3

    add-float/2addr v1, v0

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_c

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v2

    sub-float/2addr v1, v0

    cmpl-float v1, p3, v1

    if-ltz v1, :cond_c

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_c

    .line 1332
    const/4 v0, 0x3

    goto/16 :goto_0

    .line 1334
    :cond_c
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method private lead()I
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1050
    move v1, v2

    :goto_0
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 1051
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_0

    .line 1053
    :goto_1
    return v1

    .line 1050
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, v2

    .line 1053
    goto :goto_1
.end method

.method static loadText()V
    .locals 2

    .prologue
    .line 224
    const-string v0, "\u041d\u043e\u0432\u043e\u0435 \u0444\u043e\u043a\u0443\u0441\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435"

    const-string v1, "New Focus"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->NEW_MODE:Ljava/lang/String;

    .line 225
    const-string v0, "\u041d\u0430 1 \u0447\u0430\u0441"

    const-string v1, "For 1 hour"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->FOR_HOUR:Ljava/lang/String;

    .line 226
    const-string v0, "\u0414\u043e \u0432\u0435\u0447\u0435\u0440\u0430"

    const-string v1, "Until this evening"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_EVENING:Ljava/lang/String;

    .line 227
    const-string v0, "\u0414\u043e \u0443\u0442\u0440\u0430"

    const-string v1, "Until this morning"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_MORNING:Ljava/lang/String;

    .line 228
    const-string v0, "\u0414\u043e \u0437\u0430\u0432\u0442\u0440\u0430\u0448\u043d\u0435\u0433\u043e \u0443\u0442\u0440\u0430"

    const-string v1, "Until tomorrow morning"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_TOMORROW:Ljava/lang/String;

    .line 229
    const-string v0, "\u0414\u043e \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f \u0441\u043e\u0431\u044b\u0442\u0438\u044f"

    const-string v1, "Until the end of this event"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_EVENT:Ljava/lang/String;

    .line 230
    return-void
.end method

.method private static mix(FFF)F
    .locals 1

    .prologue
    .line 1278
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr v0, p0

    return v0
.end method

.method private static onLook()Ldev/flexy/controlcenter/Glass$Look;
    .locals 2

    .prologue
    .line 163
    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_SELECTED:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Look;->copy()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    .line 164
    const v1, -0x9000001

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 165
    return-object v0
.end method

.method private openCard(Ldev/flexy/controlcenter/CCView;I)V
    .locals 4

    .prologue
    const v3, 0x3f51eb85    # 0.82f

    const v2, 0x3ec28f5c    # 0.38f

    .line 825
    if-ltz p2, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;->hasOptions()Z

    move-result v0

    if-nez v0, :cond_1

    .line 836
    :cond_0
    :goto_0
    return-void

    .line 826
    :cond_1
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->options()V

    .line 827
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-gez v0, :cond_2

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->listScroll:F

    .line 828
    :cond_2
    iput p2, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    .line 829
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    .line 830
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 831
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->place(Ldev/flexy/controlcenter/CCView;)V

    .line 834
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/FocusList;->cardScroll(Ldev/flexy/controlcenter/CCView;I)F

    move-result v1

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 835
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_0
.end method

.method private option(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .prologue
    .line 869
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->optText:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    .line 874
    :goto_0
    return-void

    .line 870
    :cond_0
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->optText:[Ljava/lang/String;

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    aput-object p1, v0, v1

    .line 871
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->optLine:[Ljava/lang/String;

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    aput-object p2, v0, v1

    .line 872
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->optKind:[I

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    aput p3, v0, v1

    .line 873
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    goto :goto_0
.end method

.method private optionEnd(I)J
    .locals 8

    .prologue
    const-wide/16 v0, 0x0

    const/16 v7, 0x13

    const/16 v6, 0x8

    const/4 v5, 0x0

    const/16 v4, 0xb

    .line 882
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 883
    packed-switch p1, :pswitch_data_0

    .line 906
    :cond_0
    :goto_0
    return-wide v0

    .line 885
    :pswitch_0
    const-wide/32 v0, 0x36ee80

    add-long/2addr v0, v2

    goto :goto_0

    .line 887
    :pswitch_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 888
    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 889
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 890
    const/16 v2, 0xc

    invoke-virtual {v0, v2, v5}, Ljava/util/Calendar;->set(II)V

    .line 891
    const/16 v2, 0xd

    invoke-virtual {v0, v2, v5}, Ljava/util/Calendar;->set(II)V

    .line 892
    const/16 v2, 0xe

    invoke-virtual {v0, v2, v5}, Ljava/util/Calendar;->set(II)V

    .line 893
    if-ge v1, v6, :cond_1

    .line 894
    invoke-virtual {v0, v4, v6}, Ljava/util/Calendar;->set(II)V

    .line 901
    :goto_1
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    goto :goto_0

    .line 895
    :cond_1
    if-ge v1, v7, :cond_2

    .line 896
    invoke-virtual {v0, v4, v7}, Ljava/util/Calendar;->set(II)V

    goto :goto_1

    .line 898
    :cond_2
    const/4 v1, 0x6

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 899
    invoke-virtual {v0, v4, v6}, Ljava/util/Calendar;->set(II)V

    goto :goto_1

    .line 904
    :pswitch_2
    iget-wide v4, p0, Ldev/flexy/controlcenter/FocusList;->eventEnd:J

    const-wide/32 v6, 0xea60

    add-long/2addr v2, v6

    cmp-long v2, v4, v2

    if-lez v2, :cond_0

    iget-wide v0, p0, Ldev/flexy/controlcenter/FocusList;->eventEnd:J

    goto :goto_0

    .line 883
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private options()V
    .locals 8

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    .line 853
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 854
    iput v4, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    .line 855
    sget-object v0, Ldev/flexy/controlcenter/FocusList;->FOR_HOUR:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v4}, Ldev/flexy/controlcenter/FocusList;->option(Ljava/lang/String;Ljava/lang/String;I)V

    .line 856
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v4, 0xb

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 857
    const/16 v4, 0x8

    if-ge v0, v4, :cond_2

    sget-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_MORNING:Ljava/lang/String;

    :goto_0
    const/4 v4, 0x1

    invoke-direct {p0, v0, v1, v4}, Ldev/flexy/controlcenter/FocusList;->option(Ljava/lang/String;Ljava/lang/String;I)V

    .line 859
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->event()Ldev/flexy/controlcenter/FocusModes$Event;

    move-result-object v0

    .line 860
    if-eqz v0, :cond_1

    iget-wide v4, v0, Ldev/flexy/controlcenter/FocusModes$Event;->end:J

    const-wide/32 v6, 0xea60

    add-long/2addr v2, v6

    cmp-long v2, v4, v2

    if-lez v2, :cond_1

    .line 861
    iget-wide v2, v0, Ldev/flexy/controlcenter/FocusModes$Event;->end:J

    iput-wide v2, p0, Ldev/flexy/controlcenter/FocusList;->eventEnd:J

    .line 862
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusModes$Event;->line:Ljava/lang/String;

    .line 863
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->secure()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    .line 864
    :cond_0
    sget-object v1, Ldev/flexy/controlcenter/FocusList;->UNTIL_EVENT:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-direct {p0, v1, v0, v2}, Ldev/flexy/controlcenter/FocusList;->option(Ljava/lang/String;Ljava/lang/String;I)V

    .line 866
    :cond_1
    return-void

    .line 857
    :cond_2
    const/16 v4, 0x13

    if-ge v0, v4, :cond_3

    sget-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_EVENING:Ljava/lang/String;

    goto :goto_0

    :cond_3
    sget-object v0, Ldev/flexy/controlcenter/FocusList;->UNTIL_TOMORROW:Ljava/lang/String;

    goto :goto_0
.end method

.method private perform(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/FocusList$Row;I)V
    .locals 6

    .prologue
    .line 1500
    if-eqz p3, :cond_2

    :try_start_0
    iget-object v0, p3, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 1501
    :goto_0
    packed-switch p2, :pswitch_data_0

    .line 1563
    :cond_0
    :goto_1
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1564
    :cond_1
    :goto_2
    return-void

    .line 1500
    :cond_2
    const/4 v0, 0x0

    goto :goto_0

    .line 1503
    :pswitch_0
    if-eqz v0, :cond_1

    .line 1504
    :try_start_1
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v1, :cond_3

    .line 1505
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 1560
    :catch_0
    move-exception v0

    .line 1561
    const-string v1, "focus list"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 1508
    :cond_3
    :try_start_2
    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    if-nez v1, :cond_4

    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-nez v1, :cond_4

    .line 1510
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FocusList;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1511
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->openSettings(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_2

    .line 1514
    :cond_4
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->toggle(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_1

    .line 1517
    :pswitch_1
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v1, :cond_5

    .line 1518
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V

    goto :goto_1

    .line 1519
    :cond_5
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;->hasOptions()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1520
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/FocusList;->openCard(Ldev/flexy/controlcenter/CCView;I)V

    goto :goto_1

    .line 1521
    :cond_6
    if-eqz v0, :cond_0

    .line 1525
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FocusList;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1526
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->openSettings(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_2

    .line 1532
    :pswitch_2
    if-eqz v0, :cond_7

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->toggle(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    .line 1533
    :cond_7
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V

    goto :goto_1

    .line 1536
    :pswitch_3
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V

    goto :goto_1

    .line 1539
    :pswitch_4
    if-eqz v0, :cond_8

    if-ltz p4, :cond_8

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->optCount:I

    if-ge p4, v1, :cond_8

    .line 1541
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->optKind:[I

    aget v1, v1, p4

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/FocusList;->optionEnd(I)J

    move-result-wide v2

    .line 1542
    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_8

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/FocusModes;->activate(Ldev/flexy/controlcenter/FocusModes$Mode;J)V

    .line 1544
    :cond_8
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V

    goto :goto_1

    .line 1547
    :pswitch_5
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FocusList;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1548
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->openSettings(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_1

    .line 1553
    :pswitch_6
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FocusList;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1554
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->present()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->openApp()V

    goto/16 :goto_1

    .line 1555
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->openModesSettings()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_1

    .line 1501
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_6
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method private place(Ldev/flexy/controlcenter/CCView;)V
    .locals 11

    .prologue
    .line 483
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    .line 484
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 485
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    .line 486
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->plusVis:F

    .line 487
    :cond_0
    if-nez v4, :cond_2

    .line 540
    :cond_1
    :goto_0
    return-void

    .line 488
    :cond_2
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v0, :cond_3

    .line 489
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->placeLand(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_0

    .line 492
    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->placedOnce:Z

    .line 493
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    .line 494
    int-to-float v1, v4

    const v2, 0x42accccd    # 86.4f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41400000    # 12.0f

    sub-float v2, v1, v2

    .line 495
    const v5, 0x44274000    # 669.0f

    .line 497
    cmpg-float v1, v2, v5

    if-gtz v1, :cond_4

    .line 500
    sub-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const v1, 0x3ff33333    # 1.9f

    add-float/2addr v0, v1

    .line 501
    const/high16 v1, 0x42500000    # 52.0f

    const v6, 0x44344000    # 721.0f

    sub-float/2addr v6, v2

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v6, p0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    invoke-static {p1, v6, v0, v2}, Ldev/flexy/controlcenter/PanelPlace;->shiftPt(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F

    move-result v0

    move v1, v0

    .line 505
    :goto_1
    const/4 v0, 0x0

    sub-float/2addr v2, v5

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v3

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    .line 506
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    .line 507
    const/4 v0, 0x0

    move v2, v0

    :goto_2
    if-ge v2, v4, :cond_5

    .line 508
    const v0, 0x42accccd    # 86.4f

    int-to-float v6, v2

    mul-float/2addr v0, v6

    add-float v6, v1, v0

    .line 509
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    const v7, 0x42293333    # 42.3f

    invoke-virtual {p1, v7}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v7

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v8

    const v9, 0x43af5999    # 350.69998f

    invoke-virtual {p1, v9}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v9

    const v10, 0x4294cccd    # 74.4f

    add-float/2addr v6, v10

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v6

    invoke-virtual {v0, v7, v8, v9, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 507
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 503
    :cond_4
    const/high16 v0, 0x42500000    # 52.0f

    move v1, v0

    goto :goto_1

    .line 511
    :cond_5
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v0, :cond_7

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ge v0, v4, :cond_7

    .line 515
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->cardHeight()F

    move-result v6

    .line 516
    const/4 v0, 0x0

    add-int/lit8 v1, v4, -0x1

    int-to-float v1, v1

    const v2, 0x42accccd    # 86.4f

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    sub-float/2addr v1, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v3

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    .line 517
    const/high16 v2, 0x42500000    # 52.0f

    .line 518
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, v4, :cond_8

    .line 519
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 520
    iget v5, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ne v1, v5, :cond_6

    .line 521
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    const/high16 v5, 0x422c0000    # 43.0f

    invoke-virtual {p1, v5}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v5

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v7

    const v8, 0x43ae8000    # 349.0f

    invoke-virtual {p1, v8}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v8

    add-float v9, v2, v6

    invoke-virtual {p1, v9}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v9

    invoke-virtual {v0, v5, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 522
    const/high16 v0, 0x41400000    # 12.0f

    add-float/2addr v0, v6

    add-float/2addr v0, v2

    .line 518
    :goto_4
    add-int/lit8 v1, v1, 0x1

    move v2, v0

    goto :goto_3

    .line 524
    :cond_6
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    const v5, 0x42293333    # 42.3f

    invoke-virtual {p1, v5}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v5

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v7

    const v8, 0x43af5999    # 350.69998f

    invoke-virtual {p1, v8}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v8

    const v9, 0x4294cccd    # 74.4f

    add-float/2addr v9, v2

    invoke-virtual {p1, v9}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v9

    invoke-virtual {v0, v5, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 525
    const v0, 0x42accccd    # 86.4f

    add-float/2addr v0, v2

    goto :goto_4

    .line 529
    :cond_7
    const/4 v0, 0x0

    move v1, v0

    :goto_5
    if-ge v1, v4, :cond_8

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    invoke-virtual {v2, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 531
    :cond_8
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    :goto_6
    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    .line 532
    const v0, 0x41cccccd    # 25.6f

    .line 533
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    const v2, 0x43448000    # 196.5f

    sub-float/2addr v2, v0

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    const v5, 0x443e0ccd    # 760.2f

    sub-float/2addr v5, v0

    invoke-virtual {p1, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    const v6, 0x43448000    # 196.5f

    add-float/2addr v6, v0

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v6

    const v7, 0x443e0ccd    # 760.2f

    add-float/2addr v0, v7

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    invoke-virtual {v1, v2, v5, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 534
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->to:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v6, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    add-int/lit8 v4, v4, -0x1

    .line 535
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    .line 534
    invoke-virtual {v1, v2, v5, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 536
    const v0, 0x4214cccd    # 37.2f

    mul-float/2addr v0, v3

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->toRadius:F

    .line 537
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 538
    :cond_9
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3ee66666    # 0.45f

    const v3, 0x3f666666    # 0.9f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto/16 :goto_0

    .line 531
    :cond_a
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    goto/16 :goto_6
.end method

.method private placeLand(Ldev/flexy/controlcenter/CCView;)V
    .locals 18

    .prologue
    .line 550
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    .line 551
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 552
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->area:Landroid/graphics/RectF;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v2

    .line 553
    iget v3, v2, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iput v3, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    .line 554
    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->regionBottom:F

    .line 555
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/FocusList;->regionBottom:F

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 556
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v8

    .line 557
    const v2, 0x431a3333    # 154.2f

    mul-float/2addr v2, v5

    sub-float v9, v8, v2

    .line 558
    const v2, 0x431a3333    # 154.2f

    mul-float/2addr v2, v5

    add-float v10, v8, v2

    .line 559
    const v2, 0x4294cccd    # 74.4f

    mul-float v11, v2, v5

    .line 560
    const v2, 0x42accccd    # 86.4f

    mul-float v12, v2, v5

    .line 561
    const/high16 v2, 0x41400000    # 12.0f

    mul-float v13, v2, v5

    .line 562
    const v2, 0x42c43333    # 98.1f

    mul-float v14, v2, v5

    .line 563
    int-to-float v2, v6

    mul-float/2addr v2, v12

    sub-float v15, v2, v13

    .line 564
    add-float v4, v15, v14

    .line 565
    cmpg-float v2, v4, v7

    if-gtz v2, :cond_0

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    sub-float v3, v7, v4

    const/high16 v16, 0x40000000    # 2.0f

    div-float v3, v3, v16

    add-float/2addr v2, v3

    move v3, v2

    .line 566
    :goto_0
    const/4 v2, 0x0

    sub-float/2addr v4, v7

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    .line 567
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    .line 568
    const/4 v2, 0x0

    move v4, v2

    :goto_1
    if-ge v4, v6, :cond_1

    .line 569
    int-to-float v2, v4

    mul-float/2addr v2, v12

    add-float v16, v3, v2

    .line 570
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    add-float v17, v16, v11

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v2, v9, v0, v10, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 568
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_1

    .line 565
    :cond_0
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    move v3, v2

    goto :goto_0

    .line 572
    :cond_1
    move-object/from16 v0, p0

    iput v8, v0, Ldev/flexy/controlcenter/FocusList;->plusCX:F

    .line 573
    add-float v2, v3, v15

    const v3, 0x42466666    # 49.6f

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->plusListY:F

    .line 574
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v2, :cond_6

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ge v2, v6, :cond_6

    .line 575
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/FocusList;->cardHeight()F

    move-result v2

    mul-float v15, v2, v5

    .line 576
    add-int/lit8 v2, v6, -0x1

    int-to-float v2, v2

    mul-float/2addr v2, v12

    add-float/2addr v2, v15

    add-float/2addr v2, v14

    .line 577
    const/4 v3, 0x0

    sub-float v4, v2, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    .line 578
    cmpg-float v3, v2, v7

    if-gtz v3, :cond_2

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    sub-float v2, v7, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    add-float/2addr v2, v3

    .line 580
    :goto_2
    const/high16 v3, 0x43190000    # 153.0f

    mul-float/2addr v3, v5

    sub-float v7, v8, v3

    .line 581
    const/high16 v3, 0x43190000    # 153.0f

    mul-float/2addr v3, v5

    add-float/2addr v8, v3

    .line 582
    const/4 v3, 0x0

    move v4, v2

    :goto_3
    if-ge v3, v6, :cond_4

    .line 583
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    .line 584
    move-object/from16 v0, p0

    iget v14, v0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ne v3, v14, :cond_3

    .line 585
    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    add-float v14, v4, v15

    invoke-virtual {v2, v7, v4, v8, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 586
    add-float v2, v15, v13

    add-float/2addr v2, v4

    .line 582
    :goto_4
    add-int/lit8 v3, v3, 0x1

    move v4, v2

    goto :goto_3

    .line 579
    :cond_2
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    goto :goto_2

    .line 588
    :cond_3
    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    add-float v14, v4, v11

    invoke-virtual {v2, v9, v4, v10, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 589
    add-float v2, v4, v12

    goto :goto_4

    .line 592
    :cond_4
    sub-float v2, v4, v13

    const v3, 0x42466666    # 49.6f

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->plusCardY:F

    .line 597
    :goto_5
    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v2, :cond_8

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v2, :cond_8

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    :goto_6
    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    .line 599
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/FocusList;->placePlus(Ldev/flexy/controlcenter/CCView;FF)V

    .line 600
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusList;->to:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v7, v2, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v8, v2, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    add-int/lit8 v6, v6, -0x1

    .line 601
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    .line 600
    invoke-virtual {v3, v4, v7, v8, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 602
    const v2, 0x4214cccd    # 37.2f

    mul-float/2addr v2, v5

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->toRadius:F

    .line 603
    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/FocusList;->placedOnce:Z

    if-nez v2, :cond_9

    .line 605
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/FocusList;->placedOnce:Z

    .line 606
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/FocusList;->activeScroll(Ldev/flexy/controlcenter/CCView;)F

    move-result v3

    invoke-virtual {v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 610
    :cond_5
    :goto_7
    return-void

    .line 594
    :cond_6
    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v6, :cond_7

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v4, v2, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    invoke-virtual {v4, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_8

    .line 595
    :cond_7
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->plusListY:F

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/FocusList;->plusCardY:F

    goto/16 :goto_5

    .line 597
    :cond_8
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    goto/16 :goto_6

    .line 607
    :cond_9
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_a

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_5

    .line 608
    :cond_a
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x3ee66666    # 0.45f

    const v5, 0x3f666666    # 0.9f

    invoke-virtual {v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_7
.end method

.method private placePlus(Ldev/flexy/controlcenter/CCView;FF)V
    .locals 9

    .prologue
    const/high16 v8, 0x3f800000    # 1.0f

    .line 618
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 619
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->plusListY:F

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->plusCardY:F

    invoke-static {v1, v2, p2}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v1

    sub-float/2addr v1, p3

    .line 620
    const v2, 0x41cccccd    # 25.6f

    mul-float/2addr v2, v0

    .line 621
    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->plus:Landroid/graphics/RectF;

    iget v4, p0, Ldev/flexy/controlcenter/FocusList;->plusCX:F

    sub-float/2addr v4, v2

    sub-float v5, v1, v2

    iget v6, p0, Ldev/flexy/controlcenter/FocusList;->plusCX:F

    add-float/2addr v6, v2

    add-float v7, v1, v2

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 622
    sub-float v2, v1, v2

    .line 623
    const/high16 v3, 0x42420000    # 48.5f

    mul-float/2addr v0, v3

    add-float/2addr v0, v1

    .line 624
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    sub-float/2addr v1, v2

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->regionBottom:F

    sub-float v3, v0, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 625
    sub-float/2addr v0, v2

    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v1, v0

    sub-float v0, v8, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->plusVis:F

    .line 626
    return-void
.end method

.method private press(ILdev/flexy/controlcenter/FocusList$Row;IFF)V
    .locals 1

    .prologue
    .line 1338
    iput p1, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    .line 1339
    iput-object p2, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1340
    iput p3, p0, Ldev/flexy/controlcenter/FocusList;->pressIndex:I

    .line 1341
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_1

    iget-object v0, p2, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p4, p5}, Ldev/flexy/controlcenter/Glass$Press;->down(FF)V

    .line 1343
    :cond_0
    :goto_0
    return-void

    .line 1342
    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p4, p5}, Ldev/flexy/controlcenter/Glass$Press;->down(FF)V

    goto :goto_0
.end method

.method private release()V
    .locals 1

    .prologue
    .line 1346
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 1347
    :cond_0
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 1348
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    .line 1349
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1350
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->pressIndex:I

    .line 1351
    return-void
.end method

.method private static rowAlpha(F)F
    .locals 2

    .prologue
    .line 727
    const v0, 0x3ee66666    # 0.45f

    sub-float v0, p0, v0

    const v1, 0x3f0ccccd    # 0.55f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    return v0
.end method

.method private static rowDelay(I)F
    .locals 4

    .prologue
    .line 722
    const v0, 0x3d6978d5    # 0.057f

    const v1, 0x3cd4fdf4    # 0.026f

    const/4 v2, 0x0

    add-int/lit8 v3, p0, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private settleScroll()V
    .locals 4

    .prologue
    .line 1495
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3ee66666    # 0.45f

    const v3, 0x3f666666    # 0.9f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1496
    return-void
.end method

.method private slide(Ldev/flexy/controlcenter/CCView;FF)V
    .locals 6

    .prologue
    const/4 v0, 0x1

    .line 1478
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/FocusList;->hit(Ldev/flexy/controlcenter/CCView;FF)I

    move-result v1

    .line 1479
    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    move v1, v0

    .line 1480
    :cond_0
    if-eq v1, v0, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v1, 0x0

    .line 1481
    :cond_1
    if-ne v1, v0, :cond_4

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1482
    :goto_0
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    if-ne v1, v0, :cond_2

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    if-eq v2, v0, :cond_5

    .line 1483
    :cond_2
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1484
    if-eqz v1, :cond_3

    .line 1485
    const/4 v3, -0x1

    move-object v0, p0

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusList;->press(ILdev/flexy/controlcenter/FocusList$Row;IFF)V

    .line 1486
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 1491
    :cond_3
    :goto_1
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1492
    return-void

    .line 1481
    :cond_4
    const/4 v2, 0x0

    goto :goto_0

    .line 1488
    :cond_5
    if-eqz v2, :cond_3

    .line 1489
    iget-object v0, v2, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p2, p3}, Ldev/flexy/controlcenter/Glass$Press;->move(FF)V

    goto :goto_1
.end method

.method private stepRows(F)Z
    .locals 10

    .prologue
    const v9, 0x3f451eb8    # 0.77f

    const v8, 0x3f11eb85    # 0.57f

    const/4 v0, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    .line 737
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-eqz v1, :cond_0

    .line 765
    :goto_0
    return v0

    .line 738
    :cond_0
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->openClock:F

    add-float/2addr v1, p1

    iput v1, p0, Ldev/flexy/controlcenter/FocusList;->openClock:F

    .line 740
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->lead()I

    move-result v4

    move v1, v0

    move v2, v0

    .line 741
    :goto_1
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 742
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 743
    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->started:Z

    if-nez v5, :cond_1

    .line 744
    if-ne v1, v4, :cond_2

    .line 745
    iput-boolean v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->started:Z

    .line 746
    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->q:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v7}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 754
    :cond_1
    :goto_2
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->q:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    or-int/2addr v2, v0

    .line 741
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 747
    :cond_2
    iget v5, p0, Ldev/flexy/controlcenter/FocusList;->openClock:F

    sub-int v6, v1, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-static {v6}, Ldev/flexy/controlcenter/FocusList;->rowDelay(I)F

    move-result v6

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_3

    .line 748
    iput-boolean v3, v0, Ldev/flexy/controlcenter/FocusList$Row;->started:Z

    .line 749
    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->q:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v7, v8, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_2

    :cond_3
    move v2, v3

    .line 751
    goto :goto_2

    .line 756
    :cond_4
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->plusStarted:Z

    if-nez v0, :cond_5

    .line 757
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->openClock:F

    invoke-static {v3}, Ldev/flexy/controlcenter/FocusList;->rowDelay(I)F

    move-result v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_6

    .line 758
    iput-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->plusStarted:Z

    .line 759
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusQ:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v7, v8, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 764
    :cond_5
    :goto_3
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusQ:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    or-int/2addr v0, v2

    .line 765
    goto :goto_0

    :cond_6
    move v2, v3

    .line 761
    goto :goto_3
.end method

.method private stillOn(Ldev/flexy/controlcenter/CCView;FF)Z
    .locals 3

    .prologue
    .line 1354
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/FocusList;->hit(Ldev/flexy/controlcenter/CCView;FF)I

    move-result v0

    .line 1355
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    if-ne v1, v2, :cond_1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->hitIndex:I

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->pressIndex:I

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method closeDamping()F
    .locals 1

    .prologue
    .line 702
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method closeResponse()F
    .locals 1

    .prologue
    .line 697
    const v0, 0x3e6147ae    # 0.22f

    return v0
.end method

.method contains(FF)Z
    .locals 1

    .prologue
    .line 805
    const/4 v0, 0x1

    return v0
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .locals 23

    .prologue
    .line 914
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 915
    if-nez v11, :cond_0

    .line 987
    :goto_0
    return-void

    .line 916
    :cond_0
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v10, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 917
    invoke-static {v10}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v14

    .line 918
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/FocusList;->contentAlpha()F

    move-result v5

    mul-float v12, v5, p3

    .line 919
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v13, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 920
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v15, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 921
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/FocusList;->lead()I

    move-result v7

    .line 922
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 924
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v5, :cond_1

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/FocusList;->regionTop:F

    move v6, v5

    .line 925
    :goto_1
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v5, :cond_2

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/FocusList;->regionBottom:F

    move v8, v5

    .line 926
    :goto_2
    if-lt v7, v11, :cond_c

    const/4 v5, 0x0

    move/from16 v16, v5

    .line 927
    :goto_3
    const/4 v5, 0x0

    move v7, v5

    :goto_4
    if-ge v7, v11, :cond_3

    .line 928
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/FocusList$Row;

    .line 929
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/RectF;->top:F

    move/from16 v17, v0

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/RectF;->top:F

    move/from16 v18, v0

    move/from16 v0, v17

    move/from16 v1, v18

    invoke-static {v0, v1, v13}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v17

    sub-float v17, v17, v15

    .line 930
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v18, v0

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v0, v1, v13}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v18

    sub-float v18, v18, v15

    .line 931
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->slot:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Landroid/graphics/RectF;->left:F

    move/from16 v20, v0

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/RectF;->left:F

    move/from16 v21, v0

    move/from16 v0, v20

    move/from16 v1, v21

    invoke-static {v0, v1, v13}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v20

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v21, v0

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v22, v0

    .line 932
    move/from16 v0, v21

    move/from16 v1, v22

    invoke-static {v0, v1, v13}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v21

    .line 931
    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v17

    move/from16 v3, v21

    move/from16 v4, v18

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 936
    sub-float v19, v6, v17

    sub-float v20, v18, v8

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->max(FF)F

    move-result v19

    .line 937
    const/high16 v20, 0x3f800000    # 1.0f

    const v21, 0x4294cccd    # 74.4f

    mul-float v21, v21, v9

    sub-float v17, v18, v17

    move/from16 v0, v21

    move/from16 v1, v17

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v17

    div-float v17, v19, v17

    sub-float v17, v20, v17

    invoke-static/range {v17 .. v17}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v17

    move/from16 v0, v17

    iput v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    .line 927
    add-int/lit8 v5, v7, 0x1

    move v7, v5

    goto/16 :goto_4

    .line 924
    :cond_1
    const/high16 v5, 0x42500000    # 52.0f

    move-object/from16 v0, p2

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    move v6, v5

    goto/16 :goto_1

    .line 925
    :cond_2
    const v5, 0x44344000    # 721.0f

    move-object/from16 v0, p2

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    move v8, v5

    goto/16 :goto_2

    .line 940
    :cond_3
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldev/flexy/controlcenter/FocusList$Row;

    .line 941
    iget-object v8, v9, Ldev/flexy/controlcenter/FocusList$Row;->slot:Landroid/graphics/RectF;

    .line 942
    iget-object v5, v9, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget v7, v8, Landroid/graphics/RectF;->left:F

    invoke-static {v6, v7, v10}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v6

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget v0, v8, Landroid/graphics/RectF;->top:F

    move/from16 v17, v0

    move/from16 v0, v17

    invoke-static {v7, v0, v10}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v7

    move-object/from16 v0, p0

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v17, v0

    iget v0, v8, Landroid/graphics/RectF;->right:F

    move/from16 v18, v0

    .line 943
    move/from16 v0, v17

    move/from16 v1, v18

    invoke-static {v0, v1, v10}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v17

    move-object/from16 v0, p0

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v18, v0

    iget v0, v8, Landroid/graphics/RectF;->bottom:F

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v0, v1, v10}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v10

    .line 942
    move/from16 v0, v17

    invoke-virtual {v5, v6, v7, v0, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 944
    iget v5, v9, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    mul-float v6, p3, v5

    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-eqz v5, :cond_4

    const v5, 0x3f19999a    # 0.6f

    div-float v5, v14, v5

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    :goto_5
    mul-float/2addr v5, v6

    iput v5, v9, Ldev/flexy/controlcenter/FocusList$Row;->drawGlass:F

    .line 945
    iget v5, v9, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    mul-float/2addr v5, v12

    iput v5, v9, Ldev/flexy/controlcenter/FocusList$Row;->drawContent:F

    .line 947
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-eqz v5, :cond_5

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float v5, v14, v5

    const/high16 v6, 0x3f000000    # 0.5f

    div-float/2addr v5, v6

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v10

    .line 948
    :goto_6
    const/4 v5, 0x0

    move v7, v5

    :goto_7
    if-ge v7, v11, :cond_8

    .line 949
    move/from16 v0, v16

    if-ne v7, v0, :cond_6

    .line 948
    :goto_8
    add-int/lit8 v5, v7, 0x1

    move v7, v5

    goto :goto_7

    .line 944
    :cond_4
    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_5

    .line 947
    :cond_5
    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_6

    .line 950
    :cond_6
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/FocusList$Row;

    .line 951
    iget-object v6, v5, Ldev/flexy/controlcenter/FocusList$Row;->slot:Landroid/graphics/RectF;

    .line 952
    iget-object v12, v5, Ldev/flexy/controlcenter/FocusList$Row;->q:Ldev/flexy/controlcenter/Glass$Spring;

    iget v12, v12, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 953
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Ldev/flexy/controlcenter/FocusList;->fromWidth(Landroid/graphics/RectF;)F

    move-result v17

    .line 955
    move-object/from16 v0, p0

    iget-boolean v0, v0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    move/from16 v18, v0

    if-nez v18, :cond_7

    .line 959
    iget v0, v8, Landroid/graphics/RectF;->top:F

    move/from16 v18, v0

    iget v0, v6, Landroid/graphics/RectF;->top:F

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v0, v1, v12}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v18

    .line 960
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v19

    invoke-static {v12}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v20

    move/from16 v0, v17

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v17

    .line 961
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    iget v0, v6, Landroid/graphics/RectF;->left:F

    move/from16 v20, v0

    iget v0, v6, Landroid/graphics/RectF;->left:F

    move/from16 v21, v0

    add-float v17, v17, v21

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    add-float v6, v6, v18

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v18

    move/from16 v3, v17

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 962
    invoke-static {v12}, Ldev/flexy/controlcenter/FocusList;->rowAlpha(F)F

    move-result v6

    .line 974
    :goto_9
    iget v12, v5, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    mul-float v12, v12, p3

    mul-float/2addr v12, v6

    iput v12, v5, Ldev/flexy/controlcenter/FocusList$Row;->drawGlass:F

    .line 975
    iget v12, v5, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    mul-float v12, v12, p3

    mul-float/2addr v6, v12

    iput v6, v5, Ldev/flexy/controlcenter/FocusList$Row;->drawContent:F

    goto :goto_8

    .line 967
    :cond_7
    invoke-static {v12}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v18

    mul-float v18, v18, v14

    .line 968
    iget-object v0, v9, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/RectF;->top:F

    move/from16 v19, v0

    iget v0, v6, Landroid/graphics/RectF;->top:F

    move/from16 v20, v0

    iget v0, v8, Landroid/graphics/RectF;->top:F

    move/from16 v21, v0

    sub-float v20, v20, v21

    mul-float v20, v20, v12

    mul-float v20, v20, v14

    add-float v19, v19, v20

    .line 969
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v20

    move/from16 v0, v17

    move/from16 v1, v20

    move/from16 v2, v18

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v17

    .line 970
    move-object/from16 v0, p0

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList;->from:Landroid/graphics/RectF;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/RectF;->height()F

    move-result v18

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    move/from16 v0, v18

    invoke-static {v0, v6, v14}, Ldev/flexy/controlcenter/FocusList;->mix(FFF)F

    move-result v6

    .line 971
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v18, v0

    iget-object v0, v9, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Landroid/graphics/RectF;->left:F

    move/from16 v20, v0

    iget-object v0, v9, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/RectF;->left:F

    move/from16 v21, v0

    add-float v17, v17, v21

    add-float v6, v6, v19

    move-object/from16 v0, v18

    move/from16 v1, v20

    move/from16 v2, v19

    move/from16 v3, v17

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 972
    invoke-static {v12}, Ldev/flexy/controlcenter/FocusList;->rowAlpha(F)F

    move-result v6

    mul-float/2addr v6, v10

    goto :goto_9

    .line 978
    :cond_8
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v5, :cond_9

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0, v1, v13, v15}, Ldev/flexy/controlcenter/FocusList;->placePlus(Ldev/flexy/controlcenter/CCView;FF)V

    :cond_9
    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p3

    .line 982
    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/FocusList;->drawPlus(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FLdev/flexy/controlcenter/FocusList$Row;F)V

    .line 983
    add-int/lit8 v13, v11, -0x1

    :goto_a
    move/from16 v0, v16

    if-le v13, v0, :cond_a

    const/4 v15, 0x0

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    invoke-direct/range {v10 .. v15}, Ldev/flexy/controlcenter/FocusList;->drawRowAt(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IFZ)V

    add-int/lit8 v13, v13, -0x1

    goto :goto_a

    .line 984
    :cond_a
    const/4 v13, 0x0

    :goto_b
    move/from16 v0, v16

    if-ge v13, v0, :cond_b

    const/4 v15, 0x0

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    invoke-direct/range {v10 .. v15}, Ldev/flexy/controlcenter/FocusList;->drawRowAt(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IFZ)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_b

    .line 985
    :cond_b
    const/4 v15, 0x1

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move/from16 v13, v16

    invoke-direct/range {v10 .. v15}, Ldev/flexy/controlcenter/FocusList;->drawRowAt(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IFZ)V

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v10, p3

    move v11, v14

    .line 986
    invoke-direct/range {v6 .. v11}, Ldev/flexy/controlcenter/FocusList;->drawSource(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/FocusList$Row;FF)V

    goto/16 :goto_0

    :cond_c
    move/from16 v16, v7

    goto/16 :goto_3
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .locals 0

    .prologue
    .line 1046
    return-void
.end method

.method from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/FocusList;
    .locals 0

    .prologue
    .line 376
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;

    .line 377
    return-object p0
.end method

.method bridge synthetic from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;
    .locals 1

    .prologue
    .line 64
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/FocusList;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/FocusList;

    move-result-object v0

    return-object v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .locals 1

    .prologue
    .line 390
    :try_start_0
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->slop:F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 393
    :goto_0
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->bind(Ldev/flexy/controlcenter/CCView;)V

    .line 394
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->place(Ldev/flexy/controlcenter/CCView;)V

    .line 395
    return-void

    .line 391
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method onBack(Ldev/flexy/controlcenter/CCView;)Z
    .locals 1

    .prologue
    .line 810
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v0, :cond_0

    .line 811
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V

    .line 812
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 813
    const/4 v0, 0x1

    .line 815
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .locals 1

    .prologue
    .line 820
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 821
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    .line 822
    return-void
.end method

.method onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    .locals 2

    .prologue
    .line 665
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 666
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 677
    :goto_0
    return-void

    .line 667
    :cond_0
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v0, :cond_2

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v0, :cond_2

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 668
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->activeScroll(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->listScroll:F

    .line 669
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollCard:F

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    .line 670
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/FocusList;->cardScroll(Ldev/flexy/controlcenter/CCView;I)F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 675
    :goto_1
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/FocusList;->placePlus(Ldev/flexy/controlcenter/CCView;FF)V

    .line 676
    :cond_1
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_0

    .line 672
    :cond_2
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScrollList:F

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    .line 673
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->activeScroll(Ldev/flexy/controlcenter/CCView;)F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    goto :goto_1
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .locals 11

    .prologue
    const/high16 v10, 0x40800000    # 4.0f

    const/4 v9, 0x0

    const/4 v8, 0x3

    const/4 v4, 0x0

    const/4 v0, 0x1

    .line 1360
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 1361
    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    .line 1364
    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->downX:F

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->lastX:F

    sub-float v3, p3, v3

    add-float/2addr v2, v3

    iput v2, p0, Ldev/flexy/controlcenter/FocusList;->downX:F

    .line 1365
    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->downY:F

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->lastY:F

    sub-float v3, p4, v3

    add-float/2addr v2, v3

    iput v2, p0, Ldev/flexy/controlcenter/FocusList;->downY:F

    .line 1367
    :cond_0
    iput p3, p0, Ldev/flexy/controlcenter/FocusList;->lastX:F

    .line 1368
    iput p4, p0, Ldev/flexy/controlcenter/FocusList;->lastY:F

    .line 1369
    packed-switch v1, :pswitch_data_0

    .line 1474
    :cond_1
    :goto_0
    return-void

    .line 1371
    :pswitch_0
    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->seenDown:Z

    .line 1372
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->moved:Z

    .line 1373
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    .line 1374
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->collapsed:Z

    .line 1375
    iput p3, p0, Ldev/flexy/controlcenter/FocusList;->downX:F

    .line 1376
    iput p4, p0, Ldev/flexy/controlcenter/FocusList;->downY:F

    .line 1377
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->scrollStart:F

    .line 1378
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1379
    invoke-direct {p0, p1, p3, p4}, Ldev/flexy/controlcenter/FocusList;->hit(Ldev/flexy/controlcenter/CCView;FF)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    .line 1380
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    if-eqz v0, :cond_2

    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_2

    .line 1381
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->hitIndex:I

    move-object v0, p0

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusList;->press(ILdev/flexy/controlcenter/FocusList$Row;IFF)V

    .line 1383
    :cond_2
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_0

    .line 1387
    :pswitch_1
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->seenDown:Z

    if-nez v1, :cond_3

    .line 1388
    invoke-direct {p0, p1, p3, p4}, Ldev/flexy/controlcenter/FocusList;->slide(Ldev/flexy/controlcenter/CCView;FF)V

    goto :goto_0

    .line 1391
    :cond_3
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->downX:F

    sub-float v1, p3, v1

    .line 1392
    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->downY:F

    sub-float v2, p4, v2

    .line 1393
    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->moved:Z

    if-nez v3, :cond_4

    float-to-double v4, v1

    float-to-double v6, v2

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->slop:F

    float-to-double v6, v3

    cmpl-double v3, v4, v6

    if-lez v3, :cond_4

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->moved:Z

    .line 1394
    :cond_4
    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->moved:Z

    if-eqz v3, :cond_1

    .line 1397
    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    if-nez v3, :cond_7

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    cmpl-float v3, v3, v9

    if-lez v3, :cond_7

    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-nez v3, :cond_5

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-gez v3, :cond_7

    .line 1398
    :cond_5
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7

    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->land:Z

    if-nez v3, :cond_6

    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    if-eq v3, v8, :cond_7

    .line 1399
    :cond_6
    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    .line 1400
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1402
    :cond_7
    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    if-eqz v3, :cond_a

    .line 1403
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->scrollStart:F

    sub-float/2addr v0, v2

    .line 1404
    cmpg-float v1, v0, v9

    if-gez v1, :cond_9

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v10

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    .line 1408
    :cond_8
    :goto_1
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1409
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 1405
    :cond_9
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    cmpl-float v1, v0, v1

    if-lez v1, :cond_8

    .line 1406
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->maxScroll:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v10

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    add-float/2addr v0, v1

    goto :goto_1

    .line 1412
    :cond_a
    iget v3, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    if-nez v3, :cond_b

    .line 1414
    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusList;->collapsed:Z

    if-nez v3, :cond_1

    const/high16 v3, -0x3f400000    # -6.0f

    iget v4, p0, Ldev/flexy/controlcenter/FocusList;->slop:F

    mul-float/2addr v3, v4

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v2, v1

    if-lez v1, :cond_1

    .line 1415
    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->collapsed:Z

    .line 1416
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    goto/16 :goto_0

    .line 1420
    :cond_b
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    if-eqz v1, :cond_d

    .line 1421
    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    if-ne v1, v0, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p3, p4}, Ldev/flexy/controlcenter/Glass$Press;->move(FF)V

    .line 1424
    :cond_c
    :goto_2
    invoke-direct {p0, p1, p3, p4}, Ldev/flexy/controlcenter/FocusList;->stillOn(Ldev/flexy/controlcenter/CCView;FF)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1426
    :cond_d
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 1422
    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    if-ne v0, v8, :cond_c

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p3, p4}, Ldev/flexy/controlcenter/Glass$Press;->move(FF)V

    goto :goto_2

    .line 1430
    :pswitch_2
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->seenDown:Z

    if-nez v1, :cond_13

    .line 1434
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1435
    invoke-direct {p0, p1, p3, p4}, Ldev/flexy/controlcenter/FocusList;->hit(Ldev/flexy/controlcenter/CCView;FF)I

    move-result v1

    .line 1436
    const/4 v2, 0x2

    if-ne v1, v2, :cond_f

    move v1, v0

    .line 1437
    :cond_f
    if-eq v1, v0, :cond_10

    if-ne v1, v8, :cond_11

    .line 1438
    :cond_10
    if-ne v1, v0, :cond_12

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->hitRow:Ldev/flexy/controlcenter/FocusList$Row;

    :goto_3
    const/4 v2, -0x1

    invoke-direct {p0, p1, v1, v0, v2}, Ldev/flexy/controlcenter/FocusList;->perform(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/FocusList$Row;I)V

    .line 1440
    :cond_11
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 1438
    :cond_12
    const/4 v0, 0x0

    goto :goto_3

    .line 1443
    :cond_13
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->seenDown:Z

    .line 1444
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    if-eqz v0, :cond_15

    .line 1445
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    .line 1446
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->settleScroll()V

    .line 1458
    :cond_14
    :goto_4
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1459
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 1447
    :cond_15
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    if-eqz v0, :cond_16

    invoke-direct {p0, p1, p3, p4}, Ldev/flexy/controlcenter/FocusList;->stillOn(Ldev/flexy/controlcenter/CCView;FF)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1448
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->pressKind:I

    .line 1449
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->pressRow:Ldev/flexy/controlcenter/FocusList$Row;

    .line 1450
    iget v2, p0, Ldev/flexy/controlcenter/FocusList;->pressIndex:I

    .line 1451
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1452
    invoke-direct {p0, p1, v0, v1, v2}, Ldev/flexy/controlcenter/FocusList;->perform(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/FocusList$Row;I)V

    goto :goto_4

    .line 1453
    :cond_16
    iget v0, p0, Ldev/flexy/controlcenter/FocusList;->downKind:I

    if-nez v0, :cond_14

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->moved:Z

    if-nez v0, :cond_14

    .line 1455
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-eqz v0, :cond_17

    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->closeCard()V

    goto :goto_4

    .line 1456
    :cond_17
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FocusList;->close(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_4

    .line 1463
    :pswitch_3
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->release()V

    .line 1464
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->seenDown:Z

    .line 1465
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    if-eqz v0, :cond_18

    .line 1466
    iput-boolean v4, p0, Ldev/flexy/controlcenter/FocusList;->scrolling:Z

    .line 1467
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList;->settleScroll()V

    .line 1469
    :cond_18
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_0

    .line 1369
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method openDamping()F
    .locals 1

    .prologue
    .line 692
    const v0, 0x3f51eb85    # 0.82f

    return v0
.end method

.method openResponse()F
    .locals 1

    .prologue
    .line 687
    const v0, 0x3ea3d70a    # 0.32f

    return v0
.end method

.method restGone()F
    .locals 2

    .prologue
    .line 711
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 712
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->closing:Z

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const v1, 0x3f19999a    # 0.6f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    goto :goto_0
.end method

.method show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/FocusList;
    .locals 0

    .prologue
    .line 381
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V

    .line 382
    return-object p0
.end method

.method sourceReturn()F
    .locals 1

    .prologue
    .line 717
    const v0, 0x3f19999a    # 0.6f

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 772
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->version()I

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->boundVersion:I

    if-eq v0, v1, :cond_0

    .line 773
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->bind(Ldev/flexy/controlcenter/CCView;)V

    .line 774
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->place(Ldev/flexy/controlcenter/CCView;)V

    .line 776
    :cond_0
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v0

    .line 777
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/FocusList;->stepRows(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 778
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 779
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusList;->cardOpen:Z

    if-nez v1, :cond_1

    iget v1, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    if-ltz v1, :cond_1

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->cardT:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Glass$Spring;->settled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 780
    const/4 v1, -0x1

    iput v1, p0, Ldev/flexy/controlcenter/FocusList;->cardIndex:I

    .line 781
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusList;->place(Ldev/flexy/controlcenter/CCView;)V

    .line 783
    :cond_1
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 784
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 785
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusList;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v1, v6, v7}, Ldev/flexy/controlcenter/Glass$Press;->step(J)Z

    move-result v1

    or-int v2, v0, v1

    .line 786
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    .line 787
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusList;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusList$Row;

    .line 788
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v4, v6, v7}, Ldev/flexy/controlcenter/Glass$Press;->step(J)Z

    move-result v4

    or-int/2addr v4, v2

    .line 789
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->mode:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v2, :cond_2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 790
    :goto_1
    iget v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    cmpg-float v5, v5, v3

    if-gez v5, :cond_3

    .line 791
    iput v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    move v2, v4

    .line 786
    :goto_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    move v2, v3

    .line 789
    goto :goto_1

    .line 792
    :cond_3
    iget v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    cmpl-float v5, v5, v2

    if-eqz v5, :cond_6

    .line 793
    const v4, 0x3e3851ec    # 0.18f

    div-float v4, p2, v4

    .line 794
    iget v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    cmpg-float v5, v5, v2

    if-gez v5, :cond_4

    iget v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    add-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :goto_3
    iput v2, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    .line 795
    const/4 v2, 0x1

    goto :goto_2

    .line 794
    :cond_4
    iget v5, v0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    sub-float v4, v5, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_3

    .line 798
    :cond_5
    return v2

    :cond_6
    move v2, v4

    goto :goto_2
.end method
