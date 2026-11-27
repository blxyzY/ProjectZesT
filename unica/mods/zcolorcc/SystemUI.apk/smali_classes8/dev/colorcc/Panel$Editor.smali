.class final Ldev/colorcc/Panel$Editor;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Editor"
.end annotation


# static fields
.field private static final BADGE:Ljava/lang/String; = "badge"

.field private static final GROW_LISTENER:I = 0x7e000004

.field private static final GROW_TURN:I = 0x7e000005

.field private static final HANDLE:Ljava/lang/String; = "handle"

.field private static final PIN:C = 'p'

.field private static final PIN_SPEC:I = 0x7e000003

.field private static final RESIZE_ACTION:I = 0x7e000002


# instance fields
.field private final TILES_TAG:Ljava/lang/String;

.field private active:Z

.field private final allIn:Landroid/widget/TextView;

.field private final availableGrid:Ldev/colorcc/Panel$TileGrid;

.field private before:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final bindings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/colorcc/Panel$Bound;",
            ">;"
        }
    .end annotation
.end field

.field private final blockGrid:Ldev/colorcc/Panel$TileGrid;

.field private blurBefore:I

.field private blurBox:Landroid/widget/LinearLayout;

.field private final blurChoice:Ldev/colorcc/Panel$Segmented;

.field private blurCustomBefore:F

.field private blurLine:Ldev/colorcc/Panel$SeekLine;

.field private final body:Landroid/widget/LinearLayout;

.field private final cardsHint:Landroid/widget/TextView;

.field private final chosenGrid:Ldev/colorcc/Panel$TileGrid;

.field private colourRows:Landroid/widget/LinearLayout;

.field private final created:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private draftFooter:Z

.field private final draftHsv:[F

.field private draftIconMode:I

.field private draftLook:I

.field private draftNames:Z

.field private draftNotif:Z

.field private draftRows:I

.field private draftSwipe:Z

.field private edgeCell:Landroid/view/View;

.field private edgeGrid:Ldev/colorcc/Panel$TileGrid;

.field private final edgeStep:Ljava/lang/Runnable;

.field private edgeX:F

.field private edgeY:F

.field private fills:I

.field private final fixed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private footerChoice:Ldev/colorcc/Panel$Segmented;

.field private headerAway:Ldev/colorcc/Motion$Value;

.field private final hiddenGrid:Ldev/colorcc/Panel$TileGrid;

.field private hueLine:Ldev/colorcc/Panel$SeekLine;

.field private iconChoice:Ldev/colorcc/Panel$Segmented;

.field private jellyBefore:F

.field private jellyLine:Ldev/colorcc/Panel$SeekLine;

.field private lastSeen:I

.field private layered:Z

.field private live:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private lookBefore:I

.field private final lookChoice:Ldev/colorcc/Panel$Segmented;

.field private final lookScroll:Landroid/widget/ScrollView;

.field private namesChoice:Ldev/colorcc/Panel$Segmented;

.field private notifChoice:Ldev/colorcc/Panel$Segmented;

.field private final page:Landroid/widget/LinearLayout;

.field private final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private previewOff:Ldev/colorcc/Panel$Disc;

.field private previewOn:Ldev/colorcc/Panel$Disc;

.field private rowsChoice:Ldev/colorcc/Panel$Segmented;

.field private satLine:Ldev/colorcc/Panel$SeekLine;

.field scale:F

.field private final scroll:Landroid/widget/ScrollView;

.field private final shown:Ldev/colorcc/Motion$Value;

.field private swatch:Landroid/view/View;

.field private swipeChoice:Ldev/colorcc/Panel$Segmented;

.field private tab:I

.field private final tabAt:Ldev/colorcc/Motion$Value;

.field private tabs:Ldev/colorcc/Panel$Segmented;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private final tilesHint:Landroid/widget/TextView;

.field private final top:Landroid/view/View;

.field private tuneBefore:[[F

.field private tuneBox:Landroid/widget/LinearLayout;

.field private final tuneLines:[Ldev/colorcc/Panel$SeekLine;

.field private valLine:Ldev/colorcc/Panel$SeekLine;

.field private wide:Z


# direct methods
.method public static synthetic $r8$lambda$0W7M6s86ilDNm5KPDMOdqslIP8Q(Ldev/colorcc/Panel$Editor;FF)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Editor;->applyShown(FF)V

    return-void
.end method

.method public static synthetic $r8$lambda$MwKGRuJZn3bkHdhSOWrK5eNfSbI(Ldev/colorcc/Panel$Editor;I)V
    .locals 0

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->setLook(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$myPsbznWMwnrP0dF5YKChzPemaI(Ldev/colorcc/Panel$Editor;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->resetLook()V

    return-void
.end method

.method public static synthetic $r8$lambda$uBNyqQ0Cs1qR0jbX5E5eL-stmZY(Ldev/colorcc/Panel$Editor;I)V
    .locals 0

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->setBlur(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$xHSP2EficYKjf_JxDt28lR9IcNY(Ldev/colorcc/Panel$Editor;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->stepEdge()V

    return-void
.end method

.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 30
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

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v1, p2

    .line 7420
    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    .line 7421
    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x3

    .line 7359
    iput v3, v0, Ldev/colorcc/Panel$Editor;->draftRows:I

    .line 7363
    new-array v4, v3, [F

    fill-array-data v4, :array_0

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    const/4 v9, 0x7

    .line 7368
    new-array v4, v9, [Ldev/colorcc/Panel$SeekLine;

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->tuneLines:[Ldev/colorcc/Panel$SeekLine;

    const/4 v10, 0x1

    .line 7378
    iput-boolean v10, v0, Ldev/colorcc/Panel$Editor;->draftNames:Z

    const/4 v11, 0x0

    .line 7380
    iput-boolean v11, v0, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    .line 7388
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->bindings:Ljava/util/List;

    .line 7389
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->created:Ljava/util/List;

    .line 7390
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->fixed:Ljava/util/List;

    .line 7391
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    .line 7393
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->live:Ljava/util/Map;

    .line 7397
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->parts:Ljava/util/List;

    const/high16 v12, 0x3f800000    # 1.0f

    .line 7802
    iput v12, v0, Ldev/colorcc/Panel$Editor;->scale:F

    .line 8155
    const-string v5, "g41"

    iput-object v5, v0, Ldev/colorcc/Panel$Editor;->TILES_TAG:Ljava/lang/String;

    .line 8758
    new-instance v5, Ldev/colorcc/Panel$Editor$31;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Editor$31;-><init>(Ldev/colorcc/Panel$Editor;)V

    iput-object v5, v0, Ldev/colorcc/Panel$Editor;->edgeStep:Ljava/lang/Runnable;

    const/16 v5, 0x8

    .line 7422
    invoke-virtual {v0, v5}, Ldev/colorcc/Panel$Editor;->setVisibility(I)V

    .line 7423
    invoke-virtual {v0, v10}, Ldev/colorcc/Panel$Editor;->setClickable(Z)V

    .line 7424
    new-instance v5, Ldev/colorcc/Panel$Editor$1;

    invoke-direct {v5, v0, v1, v2}, Ldev/colorcc/Panel$Editor$1;-><init>(Ldev/colorcc/Panel$Editor;Landroid/content/Context;Ldev/colorcc/Panel;)V

    iput-object v5, v0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    .line 7436
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7438
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 7441
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 7444
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 7445
    new-instance v6, Ldev/colorcc/Panel$Disc;

    const/high16 v14, 0x41600000    # 14.0f

    invoke-static {v2, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v6, v2, v1, v7}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    .line 7446
    iget-object v7, v6, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    const-string v8, "M19,6.41L17.59,5 12,10.59 6.41,5 5,6.41 10.59,12 5,17.59 6.41,19 12,13.41 17.59,19 19,17.59 13.41,12z"

    invoke-static {v8}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7447
    const-string v7, "cancel"

    new-array v8, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v7, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ldev/colorcc/Panel$Disc;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 7448
    new-instance v7, Ldev/colorcc/Panel$Editor$42;

    invoke-direct {v7, v0}, Ldev/colorcc/Panel$Editor$42;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v6, v7}, Ldev/colorcc/Panel$Disc;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 7449
    invoke-static {v2, v6}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 7450
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-static {v2, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    invoke-static {v2, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    const v12, 0x800013

    invoke-direct {v7, v15, v8, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41880000    # 17.0f

    const/4 v12, -0x1

    .line 7451
    invoke-static {v2, v1, v6, v12, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v6

    .line 7452
    const-string v7, "edit"

    new-array v8, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v7, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7453
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v7, 0x11

    .line 7454
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 7455
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v8, v15, v15, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7456
    const-string v6, "done"

    new-array v7, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v6, v7}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v1, v6, v14, v10}, Ldev/colorcc/Panel$Editor;->pill(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v6

    .line 7457
    new-instance v7, Ldev/colorcc/Panel$Editor$47;

    invoke-direct {v7, v0}, Ldev/colorcc/Panel$Editor$47;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 7458
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42980000    # 76.0f

    invoke-static {v2, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    const/high16 v9, 0x42080000    # 34.0f

    invoke-static {v2, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    const v15, 0x800015

    invoke-direct {v7, v8, v9, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7459
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-static {v2, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v6, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7460
    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 7464
    new-instance v6, Ldev/colorcc/Panel$Segmented;

    const-string v7, "layout"

    new-array v8, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v7, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "look"

    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v8, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ldev/colorcc/Panel$Editor$48;

    invoke-direct {v8, v0}, Ldev/colorcc/Panel$Editor$48;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v6, v2, v1, v7, v8}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v6, v0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    .line 7473
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42180000    # 38.0f

    invoke-static {v2, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v6, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40800000    # 4.0f

    .line 7474
    invoke-static {v2, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 7475
    iget-object v7, v0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7476
    iget-object v5, v0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 7478
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 7479
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7480
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 7481
    const-string v5, "edit_how"

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v1, v5}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 7482
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 7483
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 7484
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7485
    const-string v3, "in_panel"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xa

    invoke-direct {v0, v1, v3, v5}, Ldev/colorcc/Panel$Editor;->section(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7487
    new-instance v1, Ldev/colorcc/Panel$TileGrid;

    const/high16 v3, 0x427c0000    # 63.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-static {v2, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    const/4 v8, 0x1

    move-object/from16 v17, v4

    const/4 v4, 0x1

    move/from16 v18, v5

    const/4 v5, 0x4

    move v9, v3

    move-object/from16 v15, v17

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v8}, Ldev/colorcc/Panel$TileGrid;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;ZIIIZ)V

    iput-object v1, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    .line 7488
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7489
    new-instance v1, Ldev/colorcc/Panel$TileGrid;

    const/high16 v3, 0x42c40000    # 98.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x1

    move v10, v3

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v8}, Ldev/colorcc/Panel$TileGrid;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;ZIIIZ)V

    move-object/from16 v29, v3

    move-object v3, v1

    move-object/from16 v1, v29

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    .line 7490
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 7491
    invoke-static {v2, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 7492
    invoke-virtual {v15, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7495
    const-string v3, "tap_to_add"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1a

    invoke-direct {v0, v1, v3, v4}, Ldev/colorcc/Panel$Editor;->section(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7496
    const-string v3, "cards_sliders"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->cardsHint:Landroid/widget/TextView;

    .line 7497
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7498
    new-instance v1, Ldev/colorcc/Panel$TileGrid;

    invoke-static {v2, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-static {v2, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    const/4 v8, 0x1

    const/4 v4, 0x0

    move v3, v5

    const/4 v5, 0x4

    move v9, v3

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v8}, Ldev/colorcc/Panel$TileGrid;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;ZIIIZ)V

    move-object/from16 v29, v3

    move-object v3, v1

    move-object/from16 v1, v29

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    .line 7499
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7500
    const-string v3, "tiles"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->tilesHint:Landroid/widget/TextView;

    .line 7501
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7502
    new-instance v1, Ldev/colorcc/Panel$TileGrid;

    invoke-static {v2, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v8}, Ldev/colorcc/Panel$TileGrid;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;ZIIIZ)V

    move-object v7, v2

    move-object v2, v1

    move-object v1, v3

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    .line 7503
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7504
    const-string v2, "all_in"

    new-array v3, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->allIn:Landroid/widget/TextView;

    .line 7505
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7508
    new-array v2, v11, [Ljava/lang/Object;

    const-string v8, "reset"

    invoke-virtual {v7, v8, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2, v14, v11}, Ldev/colorcc/Panel$Editor;->pill(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v10, 0x41a00000    # 20.0f

    .line 7509
    invoke-static {v7, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    invoke-static {v7, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-virtual {v2, v3, v11, v4, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 7510
    new-instance v3, Ldev/colorcc/Panel$Editor$49;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Editor$49;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 7511
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v7, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x1

    .line 7512
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v6, 0x41d00000    # 26.0f

    .line 7513
    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 7514
    invoke-virtual {v15, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7515
    const-string v2, "reset_how"

    new-array v3, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 7516
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 7517
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v2, v11

    .line 7518
    :goto_0
    invoke-virtual {v15}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_0

    iget-object v3, v0, Ldev/colorcc/Panel$Editor;->parts:Ljava/util/List;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 7521
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 7522
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7523
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 7524
    const-string v3, "appearance"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xa

    invoke-direct {v0, v1, v3, v4}, Ldev/colorcc/Panel$Editor;->section(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7525
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 7526
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7527
    new-instance v21, Ldev/colorcc/Glass;

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v25, 0x3f000000    # 0.5f

    const/high16 v26, 0x3f000000    # 0.5f

    const v23, 0x1affffff

    const v24, 0x1affffff

    move/from16 v22, v4

    invoke-direct/range {v21 .. v26}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    move-object/from16 v4, v21

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7528
    invoke-static {v7, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-static {v7, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-static {v7, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-virtual {v3, v4, v5, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 7529
    const-string v4, "glass"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7530
    new-instance v4, Ldev/colorcc/Panel$Segmented;

    const-string v5, "liquid"

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "frosted"

    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "opaque"

    new-array v10, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v9, v10}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "none"

    new-array v14, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v10, v14}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v5, v6, v9, v10}, [Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ldev/colorcc/Panel$Editor$50;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Editor$50;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v4, v7, v1, v5, v6}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->lookChoice:Ldev/colorcc/Panel$Segmented;

    .line 7531
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-direct {v5, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7534
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Ldev/colorcc/Panel$Editor;->tuneBox:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    .line 7535
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7536
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->tuneBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 7537
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->tuneBox:Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Ldev/colorcc/Panel$Editor;->preview(Landroid/content/Context;)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42900000    # 72.0f

    invoke-static {v7, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-direct {v6, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7538
    const-string v4, "glass_tint"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v22

    const-string v4, "edge_shine"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v23

    const-string v4, "rim_width"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v24

    const-string v4, "rim_glow"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v25

    const-string v4, "frost"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v26

    const-string v4, "colour_strength"

    new-array v5, v11, [Ljava/lang/Object;

    .line 7539
    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v27

    const-string v4, "thickness"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v28

    filled-new-array/range {v22 .. v28}, [Ljava/lang/String;

    move-result-object v9

    move v10, v11

    :goto_1
    const/4 v14, 0x7

    if-ge v10, v14, :cond_1

    .line 7543
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->tuneLines:[Ldev/colorcc/Panel$SeekLine;

    move-object v5, v2

    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->tuneBox:Landroid/widget/LinearLayout;

    move-object v6, v3

    aget-object v3, v9, v10

    sget-object v16, Ldev/colorcc/Glass;->TUNE_RANGE:[[F

    aget-object v16, v16, v10

    aget v16, v16, v11

    const/high16 v22, 0x42c80000    # 100.0f

    mul-float v16, v16, v22

    sget-object v22, Ldev/colorcc/Glass;->TUNE_RANGE:[[F

    aget-object v22, v22, v10

    const/16 v19, 0x1

    aget v22, v22, v19

    const/high16 v23, 0x42c80000    # 100.0f

    mul-float v22, v22, v23

    move-object/from16 v23, v6

    new-instance v6, Ldev/colorcc/Panel$Editor$51;

    invoke-direct {v6, v0, v10}, Ldev/colorcc/Panel$Editor$51;-><init>(Ldev/colorcc/Panel$Editor;I)V

    move-object/from16 v20, v4

    move-object v14, v5

    move/from16 v4, v16

    move/from16 v5, v22

    move-object/from16 v11, v23

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Editor;->tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;

    move-result-object v2

    aput-object v2, v20, v10

    add-int/lit8 v10, v10, 0x1

    move-object v3, v11

    move-object v2, v14

    const/4 v11, 0x0

    goto :goto_1

    :cond_1
    move-object v14, v2

    move-object v11, v3

    .line 7550
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->tuneBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7551
    const-string v2, "background_blur"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7552
    new-instance v2, Ldev/colorcc/Panel$Segmented;

    const-string v4, "light"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "normal"

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "strong"

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-array v9, v3, [Ljava/lang/Object;

    const-string v10, "custom"

    invoke-virtual {v7, v10, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v5, v6, v3}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/colorcc/Panel$Editor$52;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Editor$52;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v2, v7, v1, v3, v4}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->blurChoice:Ldev/colorcc/Panel$Segmented;

    .line 7553
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7556
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->blurBox:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    .line 7557
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7558
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->blurBox:Landroid/widget/LinearLayout;

    const-string v3, "blur_strength"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ldev/colorcc/Panel$Editor$53;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Editor$53;-><init>(Ldev/colorcc/Panel$Editor;)V

    const/4 v4, 0x0

    const/high16 v5, 0x437a0000    # 250.0f

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Editor;->tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->blurLine:Ldev/colorcc/Panel$SeekLine;

    .line 7562
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->blurBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7564
    const-string v2, "tile_rows"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7565
    new-instance v2, Ldev/colorcc/Panel$Segmented;

    const-string v3, "3"

    const-string v4, "4"

    const-string v5, "1"

    const-string v6, "2"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/colorcc/Panel$Editor$54;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Editor$54;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v2, v7, v1, v3, v4}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->rowsChoice:Ldev/colorcc/Panel$Segmented;

    .line 7569
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7571
    const-string v2, "icon_colours"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7572
    new-instance v2, Ldev/colorcc/Panel$Segmented;

    const-string v4, "system"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v10, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "ColorOS"

    filled-new-array {v5, v4, v3}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/colorcc/Panel$Editor$32;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Editor$32;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v2, v7, v1, v3, v4}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->iconChoice:Ldev/colorcc/Panel$Segmented;

    .line 7577
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7578
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    .line 7579
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 7580
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->swatch:Landroid/view/View;

    .line 7581
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 7582
    invoke-virtual {v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v3, 0x3fc00000    # 1.5f

    .line 7583
    invoke-static {v7, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    const v4, -0x7f000001

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 7584
    iget-object v3, v0, Ldev/colorcc/Panel$Editor;->swatch:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7585
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v7, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v7, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x1

    .line 7586
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v3, 0x41200000    # 10.0f

    .line 7587
    invoke-static {v7, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 7588
    iget-object v3, v0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->swatch:Landroid/view/View;

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7589
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    const-string v3, "hue"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ldev/colorcc/Panel$Editor$33;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Editor$33;-><init>(Ldev/colorcc/Panel$Editor;)V

    const/4 v4, 0x0

    const/high16 v5, 0x43b40000    # 360.0f

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Editor;->tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->hueLine:Ldev/colorcc/Panel$SeekLine;

    .line 7590
    const-string v1, "\u00b0"

    iput-object v1, v2, Ldev/colorcc/Panel$SeekLine;->unit:Ljava/lang/String;

    .line 7591
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    const-string v1, "saturation"

    const/4 v9, 0x0

    new-array v3, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v1, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ldev/colorcc/Panel$Editor$34;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Editor$34;-><init>(Ldev/colorcc/Panel$Editor;)V

    const/high16 v5, 0x42c80000    # 100.0f

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Editor;->tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->satLine:Ldev/colorcc/Panel$SeekLine;

    .line 7592
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    const-string v1, "lightness"

    new-array v3, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v1, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ldev/colorcc/Panel$Editor$35;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Editor$35;-><init>(Ldev/colorcc/Panel$Editor;)V

    const/high16 v4, 0x41c80000    # 25.0f

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Editor;->tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->valLine:Ldev/colorcc/Panel$SeekLine;

    .line 7593
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7594
    const-string v2, "tile_names"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7595
    new-instance v2, Ldev/colorcc/Panel$Segmented;

    const-string v4, "show"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "hide"

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/colorcc/Panel$Editor$36;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Editor$36;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v2, v7, v1, v3, v4}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->namesChoice:Ldev/colorcc/Panel$Segmented;

    .line 7599
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7601
    const-string v2, "slider_jelly"

    const/4 v9, 0x0

    new-array v3, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ldev/colorcc/Panel$Editor$37;

    invoke-direct {v6}, Ldev/colorcc/Panel$Editor$37;-><init>()V

    const/4 v4, 0x0

    const/high16 v5, 0x43160000    # 150.0f

    move-object v2, v11

    invoke-direct/range {v0 .. v6}, Ldev/colorcc/Panel$Editor;->tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->jellyLine:Ldev/colorcc/Panel$SeekLine;

    .line 7603
    const-string v3, "notifications"

    new-array v4, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7604
    new-instance v3, Ldev/colorcc/Panel$Segmented;

    const-string v4, "notif_stock"

    new-array v5, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "notif_match"

    new-array v6, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Editor$38;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Editor$38;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v3, v7, v1, v4, v5}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->notifChoice:Ldev/colorcc/Panel$Segmented;

    .line 7608
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7610
    const-string v3, "notif_buttons"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7611
    new-instance v3, Ldev/colorcc/Panel$Segmented;

    const-string v5, "notif_stock"

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "notif_match"

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Editor$39;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Editor$39;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v3, v7, v1, v4, v5}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->footerChoice:Ldev/colorcc/Panel$Segmented;

    .line 7615
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7616
    const-string v3, "notif_swipe"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7617
    new-instance v3, Ldev/colorcc/Panel$Segmented;

    const-string v5, "on"

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "off"

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Editor$40;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Editor$40;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-direct {v3, v7, v1, v4, v5}, Ldev/colorcc/Panel$Segmented;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->swipeChoice:Ldev/colorcc/Panel$Segmented;

    .line 7621
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v7, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7622
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x0

    .line 7624
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v1, v2, v4, v3}, Ldev/colorcc/Panel$Editor;->pill(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41a00000    # 20.0f

    .line 7625
    invoke-static {v7, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-static {v7, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-virtual {v2, v5, v3, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 7626
    new-instance v3, Ldev/colorcc/Panel$Editor$41;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Editor$41;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 7627
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x1

    .line 7628
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 7629
    invoke-static {v7, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 7630
    invoke-virtual {v14, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7631
    const-string v2, "reset_look_how"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v2, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 7632
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 7633
    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x7f000001

    .line 7635
    invoke-static {v7, v1, v2, v3, v5}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    .line 7636
    const-string v3, "Made by Guest"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7637
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 7638
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 7639
    invoke-static {v7, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 7640
    invoke-virtual {v14, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    .line 7641
    :goto_2
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    iget-object v3, v0, Ldev/colorcc/Panel$Editor;->parts:Ljava/util/List;

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 7644
    :cond_2
    invoke-static {v1}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->body:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    .line 7647
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 7648
    invoke-direct {v0, v1, v15}, Ldev/colorcc/Panel$Editor;->scroller(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    .line 7649
    invoke-direct {v0, v1, v14}, Ldev/colorcc/Panel$Editor;->scroller(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v1

    iput-object v1, v0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    .line 7650
    invoke-direct {v0}, Ldev/colorcc/Panel$Editor;->paneParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7651
    invoke-direct {v0}, Ldev/colorcc/Panel$Editor;->paneParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7652
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct {v4, v12, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 7653
    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v5, 0x41600000    # 14.0f

    .line 7654
    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    neg-int v5, v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 7657
    iget-object v5, v0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7658
    iput-object v13, v0, Ldev/colorcc/Panel$Editor;->top:Landroid/view/View;

    .line 7659
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x43aa0000    # 340.0f

    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    const/4 v6, 0x1

    invoke-direct {v4, v5, v12, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v4}, Ldev/colorcc/Panel$Editor;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7660
    invoke-static {v7}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v2

    sget-object v4, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance v5, Ldev/colorcc/Panel$Editor$43;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Editor$43;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v2, v4, v5}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->tabAt:Ldev/colorcc/Motion$Value;

    const/4 v4, 0x0

    .line 7661
    invoke-direct {v0, v4, v4}, Ldev/colorcc/Panel$Editor;->showTab(IZ)V

    .line 7662
    invoke-static {v7}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v2

    sget-object v5, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    new-instance v6, Ldev/colorcc/Panel$Editor$44;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Editor$44;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v2, v5, v6}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Editor;->headerAway:Ldev/colorcc/Motion$Value;

    const/4 v2, 0x2

    .line 7663
    new-array v5, v2, [Landroid/widget/ScrollView;

    aput-object v3, v5, v4

    const/16 v19, 0x1

    aput-object v1, v5, v19

    move v11, v4

    :goto_3
    if-ge v11, v2, :cond_3

    aget-object v1, v5, v11

    .line 7666
    new-instance v3, Ldev/colorcc/Panel$Editor$45;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Editor$45;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 7671
    :cond_3
    invoke-static {v7}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v1

    sget-object v2, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    new-instance v3, Ldev/colorcc/Panel$Editor$46;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Editor$46;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object v1

    iput-object v1, v0, Ldev/colorcc/Panel$Editor;->shown:Ldev/colorcc/Motion$Value;

    return-void

    nop

    :array_0
    .array-data 4
        0x435c0000    # 220.0f
        0x3f666666    # 0.9f
        0x3f666666    # 0.9f
    .end array-data
.end method

.method static synthetic access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;
    .locals 0

    .line 7337
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->body:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$12100(Ldev/colorcc/Panel$Editor;)Landroid/view/View;
    .locals 0

    .line 7337
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->top:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$13600(Ldev/colorcc/Panel$Editor;)I
    .locals 0

    .line 7337
    iget p0, p0, Ldev/colorcc/Panel$Editor;->fills:I

    return p0
.end method

.method static synthetic access$13700(Ldev/colorcc/Panel$Editor;Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 7337
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Editor;->usable(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$13800(Ldev/colorcc/Panel$Editor;Ljava/lang/String;)Z
    .locals 0

    .line 7337
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->shows(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$13900(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;
    .locals 0

    .line 7337
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    return-object p0
.end method

.method static synthetic access$14000(Ldev/colorcc/Panel$Editor;Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;)V
    .locals 0

    .line 7337
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Editor;->addCell(Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14100(Ldev/colorcc/Panel$Editor;)V
    .locals 0

    .line 7337
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showAddHints()V

    return-void
.end method

.method static synthetic access$14200(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;
    .locals 0

    .line 7337
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    return-object p0
.end method

.method static synthetic access$14300(Ldev/colorcc/Panel$Editor;Landroid/view/View;)V
    .locals 0

    .line 7337
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->resize(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$15600(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;
    .locals 0

    .line 7337
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    return-object p0
.end method

.method static synthetic access$4100(Ldev/colorcc/Panel$Editor;)Z
    .locals 0

    .line 7337
    iget-boolean p0, p0, Ldev/colorcc/Panel$Editor;->active:Z

    return p0
.end method

.method private addCell(Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;)V
    .locals 1

    .line 8522
    iget-object v0, p1, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Ldev/colorcc/Panel$Editor;->addCell(Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;I)V

    return-void
.end method

.method private addCell(Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 8539
    invoke-direct {v0, v2}, Ldev/colorcc/Panel$Editor;->tileFor(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    return-void

    .line 8541
    :cond_0
    invoke-virtual {v0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 8542
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 8543
    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 8544
    invoke-virtual {v5, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 8545
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 8546
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 8547
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 8548
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 8549
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 8550
    invoke-virtual {v9, v6}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 8551
    new-instance v10, Ldev/colorcc/Panel$Disc;

    iget-object v11, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v12, 0x41d00000    # 26.0f

    invoke-static {v11, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-direct {v10, v11, v4, v12}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    .line 8552
    invoke-virtual {v10, v6}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 8553
    invoke-virtual {v10, v2}, Ldev/colorcc/Panel$Disc;->style(Ljava/lang/String;)V

    .line 8554
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8555
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v13, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v14, 0x41b00000    # 22.0f

    invoke-static {v13, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    iget-object v15, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v15, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    const v15, 0x800033

    invoke-direct {v11, v13, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 8556
    iget-object v13, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v13, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    neg-int v13, v13

    iput v13, v11, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 8557
    iget-object v13, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v13, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    neg-int v13, v13

    iput v13, v11, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 8558
    invoke-direct {v0, v4, v5}, Ldev/colorcc/Panel$Editor;->badge(Landroid/content/Context;Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v9, v13, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8559
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v13, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v15, 0x427c0000    # 63.0f

    invoke-static {v13, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    iget-object v14, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v14, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-direct {v11, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8562
    iget-object v9, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v11, 0x41200000    # 10.0f

    const/4 v13, 0x2

    invoke-static {v9, v4, v11, v12, v13}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v4

    .line 8563
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 8564
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 8565
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8566
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v2, v12, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 8567
    iget-object v6, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v6, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 8568
    invoke-virtual {v7, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8569
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8571
    :try_start_0
    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->bindings:Ljava/util/List;

    new-instance v6, Ldev/colorcc/Panel$Bound;

    iget-object v7, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v8, Ldev/colorcc/Panel$Editor$30;

    invoke-direct {v8, v10, v4}, Ldev/colorcc/Panel$Editor$30;-><init>(Ldev/colorcc/Panel$Disc;Landroid/widget/TextView;)V

    invoke-direct {v6, v7, v3, v8}, Ldev/colorcc/Panel$Bound;-><init>(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8579
    invoke-direct {v0, v5}, Ldev/colorcc/Panel$Editor;->wire(Landroid/view/View;)V

    .line 8580
    iget-boolean v2, v1, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    invoke-direct {v0, v5, v2}, Ldev/colorcc/Panel$Editor;->glyph(Landroid/view/View;Z)V

    move/from16 v0, p3

    .line 8581
    invoke-virtual {v1, v5, v0}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I)V

    return-void

    :catch_0
    move-exception v0

    .line 8577
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private addHandle(Landroid/content/Context;Landroid/widget/FrameLayout;)V
    .locals 4

    .line 8222
    new-instance v0, Ldev/colorcc/Panel$ResizeHandle;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-direct {v0, v1, p1}, Ldev/colorcc/Panel$ResizeHandle;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V

    .line 8223
    const-string p1, "handle"

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x2

    .line 8224
    invoke-virtual {v0, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 8226
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    const v3, 0x800055

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8228
    new-instance p1, Ldev/colorcc/Panel$Editor$3;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$Editor$3;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method

.method private appTiles()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8393
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8394
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v2, Ldev/colorcc/Panel$Editor$59;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Editor$59;-><init>(Ldev/colorcc/Panel$Editor;Ljava/util/List;)V

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method private applyShown(FF)V
    .locals 14

    .line 7836
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    .line 7837
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$12500(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, v0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 7838
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v3, v1, -0x1

    const/4 v4, 0x1

    .line 7839
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3ee66666    # 0.45f

    div-float/2addr v6, v5

    const/4 v5, 0x0

    move v7, v5

    :goto_0
    if-ge v7, v1, :cond_3

    .line 7841
    iget-boolean v8, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-eqz v8, :cond_0

    move v8, v7

    goto :goto_1

    :cond_0
    sub-int v8, v3, v7

    :goto_1
    int-to-float v8, v8

    mul-float/2addr v8, v6

    sub-float v8, p1, v8

    const v9, 0x3f0ccccd    # 0.55f

    div-float/2addr v8, v9

    invoke-static {v8}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v8

    .line 7842
    iget-object v9, p0, Ldev/colorcc/Panel$Editor;->parts:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 7843
    invoke-virtual {v9, v8}, Landroid/view/View;->setAlpha(F)V

    sub-float v10, v8, v2

    .line 7846
    iget-boolean v11, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-eqz v11, :cond_1

    const v12, 0x402ccccd    # 2.7f

    mul-float/2addr v12, v10

    mul-float/2addr v12, v10

    mul-float/2addr v12, v10

    add-float/2addr v12, v2

    const v13, 0x3fd9999a    # 1.7f

    mul-float/2addr v13, v10

    mul-float/2addr v13, v10

    add-float/2addr v12, v13

    goto :goto_2

    :cond_1
    move v12, v8

    .line 7847
    :goto_2
    iget-object v10, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    if-eqz v11, :cond_2

    const/high16 v11, 0x42000000    # 32.0f

    invoke-static {v10, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    goto :goto_3

    :cond_2
    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v10, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    neg-int v10, v10

    :goto_3
    int-to-float v10, v10

    sub-float v11, v2, v12

    mul-float/2addr v10, v11

    invoke-virtual {v9, v10}, Landroid/view/View;->setTranslationY(F)V

    const v10, 0x3d75c28f    # 0.06f

    mul-float/2addr v8, v10

    const v10, 0x3f70a3d7    # 0.94f

    add-float/2addr v8, v10

    .line 7849
    invoke-virtual {v9, v8}, Landroid/view/View;->setScaleX(F)V

    .line 7850
    invoke-virtual {v9, v8}, Landroid/view/View;->setScaleY(F)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    move v4, v5

    .line 7853
    :goto_4
    iget-boolean v3, p0, Ldev/colorcc/Panel$Editor;->layered:Z

    if-eq v4, v3, :cond_8

    .line 7854
    iput-boolean v4, p0, Ldev/colorcc/Panel$Editor;->layered:Z

    .line 7855
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-eqz v6, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v4, :cond_5

    goto :goto_6

    :cond_5
    move v8, v5

    :goto_6
    invoke-virtual {v6, v8, v7}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_5

    .line 7856
    :cond_6
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$12500(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object v3

    if-eqz v4, :cond_7

    goto :goto_7

    :cond_7
    move v8, v5

    :goto_7
    invoke-virtual {v3, v8, v7}, Landroid/widget/LinearLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 7859
    :cond_8
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$12500(Ldev/colorcc/Panel;)Landroid/widget/LinearLayout;

    move-result-object v3

    iget-boolean v6, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-eqz v6, :cond_9

    if-nez v4, :cond_9

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_9

    const/4 v5, 0x4

    :cond_9
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 7860
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-nez v0, :cond_a

    if-nez v4, :cond_a

    cmpg-float v0, p1, v1

    if-gtz v0, :cond_a

    const/16 v0, 0x8

    .line 7861
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Editor;->setVisibility(I)V

    .line 7862
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v0}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 7863
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v0}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 7864
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v0}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 7865
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {p0}, Ldev/colorcc/Panel$TileGrid;->clear()V

    :cond_a
    return-void
.end method

.method private badge(Landroid/content/Context;Landroid/view/View;)Landroid/widget/TextView;
    .locals 4

    .line 8331
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-static {v0, p1, v1, v2, v3}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 8332
    const-string v0, "badge"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 8333
    const-string v0, "\u2212"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x11

    .line 8334
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x0

    .line 8335
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 8336
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 8337
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v2, -0xfafafa8

    .line 8338
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 8339
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    const v3, 0x40ffffff    # 7.9999995f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 8340
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8341
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const-string v2, "remove"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 8342
    new-instance v0, Ldev/colorcc/Panel$Editor$63;

    invoke-direct {v0, p0, p2}, Ldev/colorcc/Panel$Editor$63;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private blockCell(CII)Landroid/view/View;
    .locals 4

    .line 8205
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 8206
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 8207
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 8208
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 8209
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->nameOf(C)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 8210
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->face(C)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8213
    invoke-direct {p0, v0, v1}, Ldev/colorcc/Panel$Editor;->badge(Landroid/content/Context;Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {p3, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    const v3, 0x800033

    invoke-direct {p2, p3, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8214
    invoke-direct {p0, v0, v1}, Ldev/colorcc/Panel$Editor;->addHandle(Landroid/content/Context;Landroid/widget/FrameLayout;)V

    .line 8215
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->wire(Landroid/view/View;)V

    return-object v1
.end method

.method private candidates(Ljava/lang/Object;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8381
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->defaults(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 8382
    const-string v0, "sec_quick_settings_tiles_stock"

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->specList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 8383
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "quick_settings_tiles_stock"

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->specList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :cond_0
    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 8384
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->appTiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method private defaults(Ljava/lang/Object;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8419
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8420
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v2, Ldev/colorcc/Panel$Editor$66;

    invoke-direct {v2, p1, v0}, Ldev/colorcc/Panel$Editor$66;-><init>(Ljava/lang/Object;Ljava/util/List;)V

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8423
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "sec_quick_settings_tiles_default"

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->specList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-object v0
.end method

.method private face(C)Landroid/view/View;
    .locals 7

    .line 8246
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 8247
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x6c

    if-eq v1, v4, :cond_7

    const/16 v5, 0x76

    if-ne v1, v5, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v4, 0x6d

    if-ne v1, v4, :cond_1

    .line 8249
    new-instance p1, Ldev/colorcc/Panel$MediaFace;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p1, p0, v0}, Ldev/colorcc/Panel$MediaFace;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V

    return-object p1

    .line 8250
    :cond_1
    new-instance v4, Ldev/colorcc/Panel$Disc;

    iget-object v5, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-direct {v4, v5, v0, v6}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    .line 8251
    invoke-virtual {v4, v3}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    const/16 v3, 0x73

    if-ne v1, v3, :cond_2

    .line 8254
    iget-object v1, v4, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    const-string v2, "M18,16v-5c0,-3.07 -1.63,-5.64 -4.5,-6.32V4c0,-0.83 -0.67,-1.5 -1.5,-1.5s-1.5,0.67 -1.5,1.5v0.68C7.64,5.36 6,7.92 6,11v5l-2,2v1h16v-1l-2,-2zM12,22c1.1,0 2,-0.9 2,-2h-4c0,1.1 0.9,2 2,2z"

    invoke-static {v2}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 8255
    iget-object v1, v4, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Ldev/colorcc/Motion$Value;->snap(F)V

    goto :goto_2

    :cond_2
    const/16 v3, 0x77

    if-ne v1, v3, :cond_3

    goto :goto_0

    :cond_3
    const/16 v2, 0x62

    if-ne v1, v2, :cond_4

    const/4 v2, 0x2

    goto :goto_0

    :cond_4
    const/4 v2, 0x3

    .line 8258
    :goto_0
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->live:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 8259
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ldev/colorcc/Logic;->kind(Ljava/lang/String;)I

    move-result v5

    if-eq v5, v2, :cond_5

    goto :goto_1

    .line 8260
    :cond_5
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ldev/colorcc/Panel$Disc;->style(Ljava/lang/String;)V

    .line 8262
    :try_start_0
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->bindings:Ljava/util/List;

    new-instance v2, Ldev/colorcc/Panel$Bound;

    iget-object v5, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    new-instance v6, Ldev/colorcc/Panel$Editor$8;

    invoke-direct {v6, v4}, Ldev/colorcc/Panel$Editor$8;-><init>(Ldev/colorcc/Panel$Disc;)V

    invoke-direct {v2, v5, v3, v6}, Ldev/colorcc/Panel$Bound;-><init>(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 8264
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 8269
    :cond_6
    :goto_2
    new-instance v1, Ldev/colorcc/Panel$CardFace;

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->nameOf(C)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, v0, v4, p0}, Ldev/colorcc/Panel$CardFace;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;Ldev/colorcc/Panel$Disc;Ljava/lang/String;)V

    return-object v1

    .line 8248
    :cond_7
    :goto_3
    new-instance p1, Ldev/colorcc/Panel$SliderFace;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    if-ne v1, v4, :cond_8

    goto :goto_4

    :cond_8
    move v2, v3

    :goto_4
    invoke-direct {p1, p0, v0, v2}, Ldev/colorcc/Panel$SliderFace;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;Z)V

    return-object p1
.end method

.method private fill(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    .line 8058
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v4}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 8059
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v4}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 8060
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v4}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 8061
    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v4}, Ldev/colorcc/Panel$TileGrid;->clear()V

    .line 8062
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 8063
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 8064
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 8065
    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 8066
    invoke-direct {v0, v7}, Ldev/colorcc/Panel$Editor;->samsungSpec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 8067
    invoke-static {v7}, Ldev/colorcc/Logic;->kind(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_0

    invoke-direct {v0, v7}, Ldev/colorcc/Panel$Editor;->shows(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_0

    .line 8068
    :cond_1
    invoke-interface {v3, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 8069
    :cond_2
    iget-object v8, v0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-direct {v0, v8, v7}, Ldev/colorcc/Panel$Editor;->addCell(Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;)V

    goto :goto_0

    .line 8071
    :cond_3
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 8072
    invoke-direct/range {p0 .. p1}, Ldev/colorcc/Panel$Editor;->candidates(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 8073
    invoke-direct {v0, v8}, Ldev/colorcc/Panel$Editor;->samsungSpec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 8074
    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5

    invoke-interface {v4, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    :cond_5
    move v9, v10

    .line 8075
    :cond_6
    invoke-interface {v4, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 8076
    invoke-interface {v4, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-nez v9, :cond_4

    .line 8077
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 8081
    :cond_7
    iget v4, v0, Ldev/colorcc/Panel$Editor;->fills:I

    add-int/2addr v4, v10

    iput v4, v0, Ldev/colorcc/Panel$Editor;->fills:I

    .line 8082
    iget-object v7, v0, Ldev/colorcc/Panel$Editor;->tilesHint:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8083
    iget-object v7, v0, Ldev/colorcc/Panel$Editor;->allIn:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8084
    new-instance v7, Ldev/colorcc/Panel$Editor$2;

    move-object/from16 v11, p1

    invoke-direct {v7, v0, v4, v6, v11}, Ldev/colorcc/Panel$Editor$2;-><init>(Ldev/colorcc/Panel$Editor;ILjava/util/List;Ljava/lang/Object;)V

    .line 8097
    new-instance v4, Ldev/colorcc/Panel$Editor$60;

    invoke-direct {v4, v0, v7}, Ldev/colorcc/Panel$Editor$60;-><init>(Ldev/colorcc/Panel$Editor;Ljava/lang/Runnable;)V

    const-wide/16 v6, 0x140

    invoke-virtual {v0, v4, v6, v7}, Ldev/colorcc/Panel$Editor;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 8098
    invoke-static {v2, v1}, Ldev/colorcc/Logic;->sizes(Ljava/lang/String;Ljava/lang/String;)[[I

    move-result-object v4

    const/4 v6, 0x4

    .line 8099
    invoke-static {v2, v1, v6}, Ldev/colorcc/Logic;->spots(Ljava/lang/String;Ljava/lang/String;I)[[I

    move-result-object v2

    .line 8100
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 8101
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const v11, 0x7fffffff

    move v12, v9

    .line 8103
    :goto_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_9

    .line 8105
    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    const/16 v14, 0x67

    if-ne v13, v14, :cond_8

    .line 8106
    aget-object v11, v2, v12

    aget v11, v11, v10

    goto :goto_3

    .line 8109
    :cond_8
    iget-object v13, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    aget-object v15, v4, v9

    aget v15, v15, v12

    aget-object v16, v4, v10

    aget v8, v16, v12

    invoke-direct {v0, v14, v15, v8}, Ldev/colorcc/Panel$Editor;->blockCell(CII)Landroid/view/View;

    move-result-object v8

    iget-object v14, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v14, v14, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    invoke-virtual {v13, v8, v14}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I)V

    .line 8110
    aget-object v8, v2, v12

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8111
    aget-object v8, v4, v10

    aget v8, v8, v12

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v12, v12, 0x1

    const/16 v8, 0x8

    goto :goto_2

    .line 8113
    :cond_9
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    .line 8114
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 8115
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 8116
    invoke-direct {v0, v8}, Ldev/colorcc/Panel$Editor;->pinCell(Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_a

    goto :goto_4

    .line 8118
    :cond_a
    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8119
    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8120
    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    invoke-static {v8}, Ldev/colorcc/Logic;->pinSize([I)[I

    move-result-object v8

    aget v8, v8, v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 8122
    :cond_b
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3

    new-array v5, v3, [I

    move v8, v9

    :goto_5
    if-ge v8, v3, :cond_c

    .line 8123
    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    aput v12, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 8125
    :cond_c
    new-array v7, v9, [[I

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    invoke-static {v6, v5, v11}, Ldev/colorcc/Logic;->liftWith([[I[II)[[I

    move-result-object v6

    .line 8126
    invoke-static {v6, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[I

    .line 8127
    aget-object v3, v6, v3

    aget v3, v3, v10

    invoke-static {v7, v5, v3}, Ldev/colorcc/Logic;->tilesRow([[I[II)I

    move-result v3

    .line 8129
    invoke-static {v7, v3, v10}, Ldev/colorcc/Logic;->below([[III)[[I

    move-result-object v5

    .line 8130
    iget-object v6, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-direct {v0}, Ldev/colorcc/Panel$Editor;->tilesCell()Landroid/view/View;

    move-result-object v7

    iget-object v8, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v8, v8, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v6, v7, v8}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I)V

    add-int/lit8 v6, v2, 0x1

    .line 8131
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    .line 8132
    filled-new-array {v9, v3}, [I

    move-result-object v3

    aput-object v3, v6, v2

    .line 8133
    iget-object v3, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iput-object v6, v3, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    move v3, v9

    .line 8134
    :goto_6
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_d

    iget-object v6, v0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    add-int v8, v2, v3

    aget-object v8, v5, v8

    invoke-virtual {v6, v7, v9, v8}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I[I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 8135
    :cond_d
    const-string v2, "wbmlvsd"

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    array-length v3, v2

    move v4, v9

    :goto_7
    if-ge v4, v3, :cond_f

    aget-char v5, v2, v4

    .line 8136
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_e

    goto :goto_8

    .line 8137
    :cond_e
    invoke-static {v5}, Ldev/colorcc/Logic;->spanW(C)I

    move-result v6

    invoke-static {v5}, Ldev/colorcc/Logic;->spanH(C)I

    move-result v7

    invoke-direct {v0, v5, v6, v7}, Ldev/colorcc/Panel$Editor;->blockCell(CII)Landroid/view/View;

    move-result-object v5

    .line 8138
    invoke-direct {v0, v5, v9}, Ldev/colorcc/Panel$Editor;->glyph(Landroid/view/View;Z)V

    .line 8139
    iget-object v6, v0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v7, v6, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v5, v7}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I)V

    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 8141
    :cond_f
    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->cardsHint:Landroid/widget/TextView;

    iget-object v0, v0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v0, v0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v9, 0x8

    :cond_10
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private followScroll(II)V
    .locals 3

    .line 7704
    iget-boolean p2, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-eqz p2, :cond_5

    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->edgeGrid:Ldev/colorcc/Panel$TileGrid;

    if-eqz p2, :cond_0

    goto/16 :goto_2

    .line 7706
    :cond_0
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$12200(Ldev/colorcc/Panel;)V

    .line 7710
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTop()I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->top:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    sub-int/2addr p2, v0

    int-to-float p2, p2

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->headerAway:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr p1, p2

    .line 7711
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    const/high16 v1, 0x40c00000    # 6.0f

    if-le p1, p2, :cond_2

    iget p2, p0, Ldev/colorcc/Panel$Editor;->lastSeen:I

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    sub-int/2addr p2, v2

    if-ge p1, p2, :cond_1

    goto :goto_0

    .line 7712
    :cond_1
    iget p2, p0, Ldev/colorcc/Panel$Editor;->lastSeen:I

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    add-int/2addr p2, v2

    if-le p1, p2, :cond_3

    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {p2, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    if-le p1, p2, :cond_3

    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->headerAway:Ldev/colorcc/Motion$Value;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p2, v2}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_1

    .line 7711
    :cond_2
    :goto_0
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->headerAway:Ldev/colorcc/Motion$Value;

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 7713
    :cond_3
    :goto_1
    iget p2, p0, Ldev/colorcc/Panel$Editor;->lastSeen:I

    sub-int p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    if-gt p2, v1, :cond_4

    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    if-gt p1, p2, :cond_5

    :cond_4
    iput p1, p0, Ldev/colorcc/Panel$Editor;->lastSeen:I

    :cond_5
    :goto_2
    return-void
.end method

.method private glyph(Landroid/view/View;Z)V
    .locals 6

    .line 8347
    const-string v0, "badge"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    move-object v1, v0

    :goto_0
    const/4 v2, 0x0

    if-eq v1, p1, :cond_4

    .line 8351
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 8352
    :goto_1
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 8353
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eq v4, v1, :cond_2

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz p2, :cond_1

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_1
    const v5, 0x3ecccccd    # 0.4f

    :goto_2
    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 8350
    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_4
    if-eqz p2, :cond_5

    .line 8356
    const-string v1, "\u2212"

    goto :goto_3

    :cond_5
    const-string v1, "+"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8357
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    if-eqz p2, :cond_6

    const-string v1, "remove"

    goto :goto_4

    :cond_6
    const-string v1, "add"

    :goto_4
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 8358
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p2, :cond_7

    const v0, -0xfafafa8

    goto :goto_5

    :cond_7
    const v0, -0xea9a18

    :goto_5
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 8360
    const-string p0, "handle"

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_9

    if-eqz p2, :cond_8

    goto :goto_6

    :cond_8
    const/16 v2, 0x8

    .line 8361
    :goto_6
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    :goto_7
    return-void
.end method

.method private growFrom(Landroid/view/View;FF)V
    .locals 9

    const v0, 0x7e000004

    .line 8302
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 8303
    instance-of v2, v1, Landroid/view/View$OnLayoutChangeListener;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 8304
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    .line 8305
    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    const v1, 0x7e000005

    .line 8306
    invoke-virtual {p1, v1, v8}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 8307
    new-instance v2, Ldev/colorcc/Panel$Editor$4;

    move-object v3, p0

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v8}, Ldev/colorcc/Panel$Editor$4;-><init>(Ldev/colorcc/Panel$Editor;IIFFLjava/lang/Object;)V

    .line 8325
    invoke-virtual {p1, v0, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 8326
    invoke-virtual {p1, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method private hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 7878
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const v1, -0x66000001

    const/4 v2, 0x2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, p1, v3, v1, v2}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 7879
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7880
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private isPin(Landroid/view/View;)Z
    .locals 0

    const p0, 0x7e000003

    .line 8619
    invoke-virtual {p1, p0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isTiles(Landroid/view/View;)Z
    .locals 0

    .line 8191
    const-string p0, "g41"

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$addCell$42(Ldev/colorcc/Panel$Disc;Landroid/widget/TextView;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 8572
    invoke-virtual {p0, p2, v0}, Ldev/colorcc/Panel$Disc;->render(Ljava/lang/Object;Z)V

    .line 8573
    const-string p0, "label"

    invoke-static {p2, p0}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 8574
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-static {p1, p0}, Ldev/colorcc/Panel;->access$10300(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$close$59(Ldev/colorcc/Panel$Bound;)V
    .locals 2

    .line 8924
    iget-object v0, p0, Ldev/colorcc/Panel$Bound;->tile:Ljava/lang/Object;

    iget-object p0, p0, Ldev/colorcc/Panel$Bound;->callback:Ljava/lang/Object;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "removeCallback"

    invoke-static {v0, v1, p0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$close$60(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 8926
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "destroy"

    invoke-static {p0, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$defaults$35(Ljava/lang/Object;Ljava/util/List;)V
    .locals 2

    const/4 v0, 0x0

    .line 8421
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getDefaultTileList"

    invoke-static {p0, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Panel;->access$12900(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$face$27(Ldev/colorcc/Panel$Disc;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 8262
    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Disc;->render(Ljava/lang/Object;Z)V

    return-void
.end method

.method static synthetic lambda$new$15(FZ)V
    .locals 0

    .line 7601
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    const/high16 p1, 0x3fc00000    # 1.5f

    mul-float/2addr p0, p1

    sput p0, Ldev/colorcc/Slider;->jelly:F

    return-void
.end method

.method static synthetic lambda$pinCell$43(Ldev/colorcc/Panel$Disc;Landroid/widget/FrameLayout;Ldev/colorcc/Panel$CardFace;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 8606
    invoke-virtual {p0, p3, v0}, Ldev/colorcc/Panel$Disc;->render(Ljava/lang/Object;Z)V

    .line 8607
    const-string p0, "label"

    invoke-static {p3, p0}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 8608
    invoke-static {p3, p0}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 8609
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p2}, Ldev/colorcc/Panel$CardFace;->access$15400(Ldev/colorcc/Panel$CardFace;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1, p0}, Ldev/colorcc/Panel;->access$10300(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$shows$36(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8452
    sget-object v0, Ldev/colorcc/Hook;->host:Ljava/lang/Object;

    const-string v1, "isAvailableCustomTile"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, p0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$shows$37(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8455
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "isAvailable"

    invoke-static {p0, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tileFor$40(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8529
    sget-object v0, Ldev/colorcc/Hook;->host:Ljava/lang/Object;

    const-string v1, "createTile"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, p0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tileFor$41(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 8533
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "refreshState"

    invoke-static {p0, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$tuneLine$24(Ldev/colorcc/Slider$Listener;FZ)V
    .locals 0

    .line 7896
    invoke-interface {p0, p1, p2}, Ldev/colorcc/Slider$Listener;->onChange(FZ)V

    return-void
.end method

.method static synthetic lambda$usable$38(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8461
    const-string v0, "isUnsupportedTile"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$usable$39(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8462
    const-string v0, "shouldBeHiddenByKnox"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$wire$32(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 8370
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 8371
    instance-of v1, v0, Ldev/colorcc/Panel$TileGrid;

    if-eqz v1, :cond_0

    check-cast v0, Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v0, p0, p1}, Ldev/colorcc/Panel$TileGrid;->drag(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private move(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 8691
    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Editor;->move(Landroid/view/View;[F)V

    return-void
.end method

.method private nameOf(C)Ljava/lang/String;
    .locals 7

    .line 8196
    const-string v0, "wbmlvsd"

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 8197
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const-string v5, "sound_modes"

    const-string v6, "mobile_data"

    const-string v0, "wifi"

    const-string v1, "bluetooth"

    const-string v2, "media"

    const-string v3, "brightness"

    const-string v4, "volume"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    aget-object p1, v0, p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private paneParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 7744
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object p0
.end method

.method private pickColour(IF)V
    .locals 1

    .line 7958
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    aput p2, v0, p1

    .line 7959
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showColour()V

    return-void
.end method

.method private pill(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 6

    .line 7963
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {v0, p1, p3, v1, v2}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 7964
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    .line 7965
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x0

    .line 7966
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 7967
    new-instance v0, Ldev/colorcc/Glass;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v1, -0x40800000    # -1.0f

    const v2, 0x22ffffff

    const v3, -0x5000001

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7968
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$12600(Ldev/colorcc/Panel;)Landroid/util/FloatProperty;

    move-result-object p3

    sget-object v0, Ldev/colorcc/Logic$Spring;->FLOOD:[F

    invoke-static {p2, p1, p3, v0}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    if-eqz p4, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    invoke-virtual {p2, p3}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 7969
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    return-object p1
.end method

.method private pin(Landroid/view/View;[F)V
    .locals 4

    .line 8658
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Ldev/colorcc/Panel$TileGrid;

    if-nez v0, :cond_0

    goto :goto_0

    .line 8659
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->pinCell(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 8661
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v1, p1}, Ldev/colorcc/Panel$TileGrid;->removeCell(Landroid/view/View;)V

    const/4 p1, 0x1

    .line 8662
    invoke-direct {p0, v0, p1}, Ldev/colorcc/Panel$Editor;->glyph(Landroid/view/View;Z)V

    .line 8663
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    const/4 v2, 0x0

    aget v3, p2, v2

    aget p1, p2, p1

    invoke-virtual {v1, v3, p1}, Ldev/colorcc/Panel$TileGrid;->cellAt(FF)[I

    move-result-object p1

    .line 8664
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {p2, v0, v2, p1}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I[I)V

    .line 8667
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {p2, v0, p1}, Ldev/colorcc/Panel$TileGrid;->placeAt(Landroid/view/View;[I)V

    .line 8668
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showAddHints()V

    .line 8669
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->popIn(Landroid/view/View;)V

    return-void
.end method

.method private pinCell(Ljava/lang/String;)Landroid/view/View;
    .locals 9

    .line 8586
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->tileFor(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 8588
    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 8589
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 8590
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 8591
    iget-object v5, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$2100(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    invoke-static {v5}, Ldev/colorcc/Logic;->pinSize([I)[I

    move-result-object v5

    .line 8592
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "p"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v7, v5, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    aget v5, v5, v7

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    const v5, 0x7e000003

    .line 8593
    invoke-virtual {v3, v5, p1}, Landroid/widget/FrameLayout;->setTag(ILjava/lang/Object;)V

    .line 8594
    new-instance v5, Ldev/colorcc/Panel$Disc;

    iget-object v6, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v6, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-direct {v5, v6, v2, v8}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    .line 8595
    invoke-virtual {v5, v4}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 8596
    invoke-virtual {v5, p1}, Ldev/colorcc/Panel$Disc;->style(Ljava/lang/String;)V

    .line 8597
    new-instance p1, Ldev/colorcc/Panel$CardFace;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const-string v6, ""

    invoke-direct {p1, v4, v2, v5, v6}, Ldev/colorcc/Panel$CardFace;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;Ldev/colorcc/Panel$Disc;Ljava/lang/String;)V

    .line 8598
    invoke-virtual {p1, v1}, Ldev/colorcc/Panel$CardFace;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8599
    iput-boolean v7, p1, Ldev/colorcc/Panel$CardFace;->fill:Z

    .line 8600
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8601
    invoke-direct {p0, v2, v3}, Ldev/colorcc/Panel$Editor;->badge(Landroid/content/Context;Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v6, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iget-object v8, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v8, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    const v8, 0x800033

    invoke-direct {v4, v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8603
    invoke-direct {p0, v2, v3}, Ldev/colorcc/Panel$Editor;->addHandle(Landroid/content/Context;Landroid/widget/FrameLayout;)V

    .line 8605
    :try_start_0
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->bindings:Ljava/util/List;

    new-instance v2, Ldev/colorcc/Panel$Bound;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$15;

    invoke-direct {v6, v5, v3, p1}, Ldev/colorcc/Panel$Editor$15;-><init>(Ldev/colorcc/Panel$Disc;Landroid/widget/FrameLayout;Ldev/colorcc/Panel$CardFace;)V

    invoke-direct {v2, v4, v0, v6}, Ldev/colorcc/Panel$Bound;-><init>(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8614
    invoke-direct {p0, v3}, Ldev/colorcc/Panel$Editor;->wire(Landroid/view/View;)V

    return-object v3

    :catch_0
    move-exception p0

    .line 8612
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private placeHeader(F)V
    .locals 9

    .line 7721
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->top:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    sub-int/2addr v0, v1

    neg-int v1, v0

    int-to-float v1, v1

    mul-float/2addr v1, p1

    const/4 v2, 0x2

    .line 7723
    new-array v3, v2, [Landroid/view/View;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->top:Landroid/view/View;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    move v4, v5

    :goto_0
    const/high16 v7, 0x3f800000    # 1.0f

    if-ge v4, v2, :cond_0

    aget-object v8, v3, v4

    .line 7724
    invoke-virtual {v8, v1}, Landroid/view/View;->setTranslationY(F)V

    sub-float/2addr v7, p1

    .line 7725
    invoke-virtual {v8, v7}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 7727
    :cond_0
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 7731
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    if-lez v1, :cond_2

    int-to-float v0, v0

    sub-float/2addr v7, p1

    mul-float/2addr v0, v7

    .line 7732
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 7733
    new-array v1, v2, [Landroid/widget/ScrollView;

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    aput-object v3, v1, v5

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    aput-object v3, v1, v6

    move v3, v5

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 7734
    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 7735
    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    if-eq v6, v0, :cond_1

    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v6

    invoke-virtual {v4}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    invoke-virtual {v4, v6, v7, v8, v0}, Landroid/view/View;->setPadding(IIII)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 7739
    :cond_2
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->top:Landroid/view/View;

    const v1, 0x3f7d70a4    # 0.99f

    cmpl-float p1, p1, v1

    const/4 v1, 0x4

    if-lez p1, :cond_3

    move v2, v1

    goto :goto_2

    :cond_3
    move v2, v5

    :goto_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 7740
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    if-nez v0, :cond_5

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    if-lez p1, :cond_4

    move v5, v1

    :cond_4
    invoke-virtual {p0, v5}, Ldev/colorcc/Panel$Segmented;->setVisibility(I)V

    :cond_5
    return-void
.end method

.method private placeTabs(F)V
    .locals 10

    const/4 v0, 0x2

    .line 7816
    new-array v1, v0, [Landroid/view/View;

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v4, 0x1

    iget-object v5, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    aput-object v5, v1, v4

    .line 7817
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    add-int/2addr v2, v4

    int-to-float v2, v2

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_3

    .line 7819
    aget-object v5, v1, v4

    .line 7820
    iget-boolean v6, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v6, :cond_0

    move v6, v7

    goto :goto_1

    :cond_0
    int-to-float v6, v4

    sub-float/2addr v6, p1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 7821
    :goto_1
    iget-boolean v9, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    if-eqz v9, :cond_1

    goto :goto_2

    :cond_1
    neg-int v7, v2

    int-to-float v7, v7

    :goto_2
    invoke-virtual {v5, v7}, Landroid/view/View;->setTranslationX(F)V

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v7, v6

    sub-float v7, v8, v7

    .line 7822
    invoke-virtual {v5, v7}, Landroid/view/View;->setAlpha(F)V

    const v7, 0x3d75c28f    # 0.06f

    mul-float/2addr v7, v6

    sub-float/2addr v8, v7

    .line 7823
    invoke-virtual {v5, v8}, Landroid/view/View;->setScaleX(F)V

    .line 7824
    invoke-virtual {v5, v8}, Landroid/view/View;->setScaleY(F)V

    const v7, 0x3f7fbe77    # 0.999f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_2

    move v6, v3

    goto :goto_3

    :cond_2
    const/4 v6, 0x4

    .line 7826
    :goto_3
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private popIn(Landroid/view/View;)V
    .locals 4

    .line 8685
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {v0, p1, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v0

    const v1, 0x3f333333    # 0.7f

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8686
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object v2, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v3, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {v0, p1, v2, v3}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object v0

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8687
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x3f800000    # 1.0f

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p0, p1, v0, v1}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    return-void
.end method

.method private preview(Landroid/content/Context;)Landroid/view/View;
    .locals 13

    .line 7906
    invoke-static {p1}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x10

    .line 7907
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v1, 0x0

    .line 7908
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 7909
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 7910
    new-instance v2, Ldev/colorcc/Panel$Disc;

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v2, v3, p1, v5}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    iput-object v2, p0, Ldev/colorcc/Panel$Editor;->previewOff:Ldev/colorcc/Panel$Disc;

    .line 7911
    invoke-virtual {v2, v1}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 7912
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->previewOff:Ldev/colorcc/Panel$Disc;

    iget-object v2, v2, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    const-string v3, "M1,9l2,2c4.97,-4.97 13.03,-4.97 18,0l2,-2C16.93,2.93 7.08,2.93 1,9zM9,17l3,3 3,-3c-1.65,-1.66 -4.34,-1.66 -6,0zM5,13l2,2c2.76,-2.76 7.24,-2.76 10,0l2,-2C15.14,9.14 8.87,9.14 5,13z"

    invoke-static {v3}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7913
    new-instance v2, Ldev/colorcc/Panel$Disc;

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v2, v3, p1, v4}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    iput-object v2, p0, Ldev/colorcc/Panel$Editor;->previewOn:Ldev/colorcc/Panel$Disc;

    .line 7914
    invoke-virtual {v2, v1}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 7915
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->previewOn:Ldev/colorcc/Panel$Disc;

    iget-object v2, v2, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    const-string v3, "M17.71,7.71L12,2h-1v7.59L6.41,5 5,6.41 10.59,12 5,17.59 6.41,19 11,14.41V22h1l5.71,-5.71 -4.3,-4.29 4.3,-4.29zM13,5.83l1.88,1.88L13,9.59V5.83zM14.88,16.29L13,18.17v-3.76l1.88,1.88z"

    invoke-static {v3}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7916
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->previewOn:Ldev/colorcc/Panel$Disc;

    iget-object v2, v2, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 7917
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iget-object v6, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 7918
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v4, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 7919
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->previewOff:Ldev/colorcc/Panel$Disc;

    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7920
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->previewOn:Ldev/colorcc/Panel$Disc;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7921
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 7922
    new-instance v7, Ldev/colorcc/Glass;

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x3f000000    # 0.5f

    const/high16 v8, -0x40800000    # -1.0f

    const v9, 0x1affffff

    const v10, 0x1affffff

    invoke-direct/range {v7 .. v12}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v2, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7923
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v4, v1, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7924
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 7925
    new-instance v7, Ldev/colorcc/Glass;

    invoke-direct/range {v7 .. v12}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v7}, Ldev/colorcc/Glass;->recessed()Ldev/colorcc/Glass;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7926
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 7927
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 7928
    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7929
    sput-object v0, Ldev/colorcc/Glass;->previewRoot:Landroid/view/View;

    return-object v0
.end method

.method private quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 8515
    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private reset()V
    .locals 7

    .line 8471
    sget-object v1, Ldev/colorcc/Hook;->host:Ljava/lang/Object;

    if-eqz v1, :cond_4

    .line 8472
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 8473
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->fixed:Ljava/util/List;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 8474
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->defaults(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 8475
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-direct {p0, v1, v3}, Ldev/colorcc/Panel$Editor;->usable(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 8478
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->fixed:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ne v2, v3, :cond_3

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    :cond_3
    move-object v2, v0

    .line 8479
    const-string v0, "wbmlvsd"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Ldev/colorcc/Logic;->withTiles(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    .line 8480
    aget-object v3, v0, v6

    const/4 v4, 0x1

    aget-object v4, v0, v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Editor;->fill(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 8481
    invoke-direct {v0}, Ldev/colorcc/Panel$Editor;->resetLook()V

    .line 8482
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v6, v6}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_4
    :goto_1
    return-void
.end method

.method private resetLook()V
    .locals 7

    .line 8487
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 8489
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->setLook(I)V

    .line 8490
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Ldev/colorcc/Panel;->blurCustom:F

    const/4 v1, 0x1

    .line 8491
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->setBlur(I)V

    const/4 v3, 0x3

    .line 8492
    iput v3, p0, Ldev/colorcc/Panel$Editor;->draftRows:I

    .line 8493
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->rowsChoice:Ldev/colorcc/Panel$Segmented;

    const/4 v4, 0x2

    invoke-virtual {v3, v4, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8494
    iput v0, p0, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    .line 8495
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->iconChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v3, v0, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8496
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showColour()V

    .line 8497
    iput-boolean v1, p0, Ldev/colorcc/Panel$Editor;->draftNames:Z

    .line 8498
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->namesChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v3, v0, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8499
    iput-boolean v0, p0, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    .line 8500
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->swipeChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v3, v0, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8501
    sget-object v3, Ldev/colorcc/Glass;->tune:[[F

    array-length v4, v3

    move v5, v0

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    invoke-static {v6, v2}, Ljava/util/Arrays;->fill([FF)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 8502
    :cond_1
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showTunes()V

    .line 8503
    sput v2, Ldev/colorcc/Slider;->jelly:F

    .line 8504
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->jellyLine:Ldev/colorcc/Panel$SeekLine;

    const v3, 0x3f2aaaab

    invoke-virtual {v2, v3}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 8505
    iput-boolean v0, p0, Ldev/colorcc/Panel$Editor;->draftNotif:Z

    .line 8506
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->notifChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v2, v0, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8507
    iput-boolean v0, p0, Ldev/colorcc/Panel$Editor;->draftFooter:Z

    .line 8508
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->footerChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v2, v0, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8509
    invoke-static {p0}, Ldev/colorcc/Panel;->access$12700(Landroid/view/View;)V

    .line 8510
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0, v0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method private resize(Landroid/view/View;)V
    .locals 6

    .line 8274
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    .line 8275
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/lit8 v4, v4, -0x30

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    invoke-static {v2, v4, v0}, Ldev/colorcc/Logic;->nextSize(CII)[I

    move-result-object v0

    .line 8276
    aget v1, v0, v1

    aget v0, v0, v3

    invoke-virtual {p0, p1, v1, v0}, Ldev/colorcc/Panel$Editor;->setSize(Landroid/view/View;II)V

    return-void
.end method

.method private samsungSpec(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 8411
    new-instance v0, Ldev/colorcc/Panel$Editor$13;

    invoke-direct {v0, p0, p1}, Ldev/colorcc/Panel$Editor$13;-><init>(Ldev/colorcc/Panel$Editor;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    .line 8414
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    return-object p1
.end method

.method private scroller(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;
    .locals 5

    .line 7679
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 7680
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v1, 0x2

    .line 7682
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    const/4 v1, 0x1

    .line 7683
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 7684
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 7690
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42bc0000    # 94.0f

    invoke-static {p0, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    invoke-virtual {p2, v2, p1, v3, p0}, Landroid/view/View;->setPadding(IIII)V

    .line 7691
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, p1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7694
    sget-object p0, Landroid/view/ViewOutlineProvider;->BOUNDS:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v0, p0}, Landroid/widget/ScrollView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 7695
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    return-object v0
.end method

.method private section(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    .line 7870
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, p1, v3, v1, v2}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 7871
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7872
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 7873
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    int-to-float p3, p3

    invoke-static {v0, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p3, v0, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private setBlur(I)V
    .locals 3

    .line 7984
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->blurChoice:Ldev/colorcc/Panel$Segmented;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 7985
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->blurBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 7986
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->blurLine:Ldev/colorcc/Panel$SeekLine;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v1, v1, Ldev/colorcc/Panel;->blurCustom:F

    const/high16 v2, 0x40200000    # 2.5f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 7987
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v0, v0, Ldev/colorcc/Panel;->blur:I

    if-ne p1, v0, :cond_1

    return-void

    .line 7988
    :cond_1
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iput p1, v0, Ldev/colorcc/Panel;->blur:I

    .line 7989
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$12800(Ldev/colorcc/Panel;)V

    return-void
.end method

.method private setLook(I)V
    .locals 2

    .line 7975
    iput p1, p0, Ldev/colorcc/Panel$Editor;->draftLook:I

    .line 7976
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->lookChoice:Ldev/colorcc/Panel$Segmented;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 7977
    sput p1, Ldev/colorcc/Glass;->look:I

    .line 7978
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showTunes()V

    .line 7979
    invoke-static {p0}, Ldev/colorcc/Panel;->access$12700(Landroid/view/View;)V

    return-void
.end method

.method private showAddHints()V
    .locals 4

    .line 8149
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->cardsHint:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v1, v1, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8150
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->tilesHint:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v1, v1, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8151
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->allIn:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v1, v1, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object p0, p0, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    move v2, v3

    :cond_2
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private showColour()V
    .locals 7

    .line 7946
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->colourRows:Landroid/widget/LinearLayout;

    iget v1, p0, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 7947
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 7948
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->swatch:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 7949
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->hueLine:Ldev/colorcc/Panel$SeekLine;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    aget v4, v4, v2

    const/high16 v5, 0x43b40000    # 360.0f

    div-float/2addr v4, v5

    invoke-virtual {v1, v4}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 7950
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->satLine:Ldev/colorcc/Panel$SeekLine;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    invoke-virtual {v1, v4}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 7951
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->valLine:Ldev/colorcc/Panel$SeekLine;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    aget v4, v4, v3

    const/high16 v6, 0x3e800000    # 0.25f

    sub-float/2addr v4, v6

    const/high16 v6, 0x3f400000    # 0.75f

    div-float/2addr v4, v6

    invoke-virtual {v1, v4}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    const/4 v1, 0x3

    .line 7952
    new-array v4, v1, [Ldev/colorcc/Panel$SeekLine;

    iget-object v6, p0, Ldev/colorcc/Panel$Editor;->hueLine:Ldev/colorcc/Panel$SeekLine;

    aput-object v6, v4, v2

    iget-object v6, p0, Ldev/colorcc/Panel$Editor;->satLine:Ldev/colorcc/Panel$SeekLine;

    aput-object v6, v4, v5

    iget-object v6, p0, Ldev/colorcc/Panel$Editor;->valLine:Ldev/colorcc/Panel$SeekLine;

    aput-object v6, v4, v3

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v6, v4, v2

    invoke-virtual {v6, v0}, Ldev/colorcc/Panel$SeekLine;->light(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 7953
    :cond_1
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->previewOn:Ldev/colorcc/Panel$Disc;

    iget v2, p0, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    if-ne v2, v5, :cond_3

    .line 7954
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x106003f

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    goto :goto_2

    :cond_3
    const v0, -0xea9a18

    .line 7953
    :goto_2
    invoke-virtual {v1, v0}, Ldev/colorcc/Panel$Disc;->accent(I)V

    return-void
.end method

.method private showTab(IZ)V
    .locals 1

    .line 7807
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->tabAt:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_0

    int-to-float p1, p1

    .line 7806
    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    .line 7807
    invoke-virtual {v0, p1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 7808
    :goto_0
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->tabAt:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->placeTabs(F)V

    return-void
.end method

.method private showTunes()V
    .locals 7

    .line 7935
    sget v0, Ldev/colorcc/Glass;->look:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 7936
    :goto_0
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->tuneBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-nez v0, :cond_2

    goto :goto_3

    :cond_2
    move v0, v3

    :goto_2
    const/4 v1, 0x7

    if-ge v0, v1, :cond_3

    .line 7939
    sget-object v1, Ldev/colorcc/Glass;->TUNE_RANGE:[[F

    aget-object v1, v1, v0

    .line 7940
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->tuneLines:[Ldev/colorcc/Panel$SeekLine;

    aget-object v4, v4, v0

    sget-object v5, Ldev/colorcc/Glass;->tune:[[F

    sget v6, Ldev/colorcc/Glass;->look:I

    aget-object v5, v5, v6

    aget v5, v5, v0

    aget v6, v1, v3

    sub-float/2addr v5, v6

    aget v1, v1, v2

    sub-float/2addr v1, v6

    div-float/2addr v5, v1

    invoke-virtual {v4, v5}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    return-void
.end method

.method private shows(Ljava/lang/String;)Z
    .locals 4

    .line 8443
    const-string v0, "custom("

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8444
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    const/4 v3, 0x7

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    return v2

    .line 8448
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 8452
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Ldev/colorcc/Panel$Editor$57;

    invoke-direct {v3, p1}, Ldev/colorcc/Panel$Editor$57;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Ldev/colorcc/Panel$Editor;->quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :catch_0
    return v2

    .line 8454
    :cond_1
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->tileFor(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 8455
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Ldev/colorcc/Panel$Editor$58;

    invoke-direct {v3, p1}, Ldev/colorcc/Panel$Editor$58;-><init>(Ljava/lang/Object;)V

    invoke-direct {p0, v3}, Ldev/colorcc/Panel$Editor;->quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method private specList(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8429
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8430
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    const-string v3, "com.android.systemui"

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 8432
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private stepEdge()V
    .locals 5

    .line 8772
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->edgeGrid:Ldev/colorcc/Panel$TileGrid;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    .line 8773
    new-array v0, v0, [I

    .line 8774
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->getLocationOnScreen([I)V

    .line 8775
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x42900000    # 72.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ldev/colorcc/Panel$Editor;->edgeY:F

    const/4 v3, 0x1

    aget v0, v0, v3

    int-to-float v3, v0

    sub-float/2addr v2, v3

    int-to-float v0, v0

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Ldev/colorcc/Panel$Editor;->scale:F

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    iget v3, p0, Ldev/colorcc/Panel$Editor;->edgeY:F

    sub-float/2addr v0, v3

    cmpg-float v3, v2, v1

    const/high16 v4, 0x3f800000    # 1.0f

    if-gez v3, :cond_1

    div-float/2addr v2, v1

    sub-float/2addr v4, v2

    neg-float v0, v4

    goto :goto_0

    :cond_1
    cmpg-float v2, v0, v1

    if-gez v2, :cond_2

    div-float/2addr v0, v1

    sub-float v0, v4, v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 8777
    :goto_0
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    .line 8778
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v3, -0x40400000    # -1.5f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Landroid/widget/ScrollView;->scrollBy(II)V

    .line 8779
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    if-ne v0, v1, :cond_3

    :goto_1
    return-void

    .line 8780
    :cond_3
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->edgeGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->edgeCell:Landroid/view/View;

    iget v2, p0, Ldev/colorcc/Panel$Editor;->edgeX:F

    iget v3, p0, Ldev/colorcc/Panel$Editor;->edgeY:F

    invoke-virtual {v0, v1, v2, v3}, Ldev/colorcc/Panel$TileGrid;->follow(Landroid/view/View;FF)V

    .line 8781
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->edgeStep:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Editor;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method

.method private tileFor(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 8527
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->live:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 8529
    new-instance v0, Ldev/colorcc/Panel$Editor$55;

    invoke-direct {v0, p1}, Ldev/colorcc/Panel$Editor$55;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Editor;->quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 8531
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->created:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8533
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$56;

    invoke-direct {v0, p1}, Ldev/colorcc/Panel$Editor$56;-><init>(Ljava/lang/Object;)V

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-object p1

    :cond_1
    return-object v0
.end method

.method private tilesCell()Landroid/view/View;
    .locals 12

    .line 8162
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 8163
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 8164
    const-string v2, "g41"

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 8165
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "tiles"

    invoke-virtual {v2, v5, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 8166
    new-instance v6, Ldev/colorcc/Glass;

    const/high16 v10, 0x3f000000    # 0.5f

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v7, -0x40800000    # -1.0f

    const v8, 0x1affffff

    const v9, 0x1affffff

    invoke-direct/range {v6 .. v11}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8167
    invoke-static {v0}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v4, 0x11

    .line 8168
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v4, v3

    :goto_0
    const/4 v6, 0x4

    const/4 v7, 0x1

    const/high16 v8, 0x41400000    # 12.0f

    if-ge v4, v6, :cond_0

    .line 8171
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 8172
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 8173
    invoke-virtual {v9, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v7, -0x7f000001

    .line 8174
    invoke-virtual {v9, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 8175
    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8176
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v9, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    iget-object v10, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v10, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 8177
    iget-object v8, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v8, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 8178
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 8180
    :cond_0
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/4 v6, -0x1

    invoke-static {v4, v0, v8, v6, v7}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v0

    .line 8181
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8182
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 8183
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 8184
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8185
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8186
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->wire(Landroid/view/View;)V

    return-object v1
.end method

.method private tuneLine(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFLdev/colorcc/Slider$Listener;)Ldev/colorcc/Panel$SeekLine;
    .locals 2

    .line 7889
    new-instance v0, Ldev/colorcc/Panel$SeekLine;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-direct {v0, v1, p1}, Ldev/colorcc/Panel$SeekLine;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V

    .line 7890
    invoke-direct {p0, p1, p3}, Ldev/colorcc/Panel$Editor;->hint(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, v0, Ldev/colorcc/Panel$SeekLine;->readout:Landroid/widget/TextView;

    .line 7891
    iput-object p3, v0, Ldev/colorcc/Panel$SeekLine;->name:Ljava/lang/String;

    .line 7892
    iput p4, v0, Ldev/colorcc/Panel$SeekLine;->from:F

    .line 7893
    iput p5, v0, Ldev/colorcc/Panel$SeekLine;->to:F

    .line 7894
    iget-object p1, v0, Ldev/colorcc/Panel$SeekLine;->readout:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 7895
    invoke-virtual {v0, p3}, Ldev/colorcc/Panel$SeekLine;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 7896
    new-instance p1, Ldev/colorcc/Panel$Editor$65;

    invoke-direct {p1, p0, p6}, Ldev/colorcc/Panel$Editor$65;-><init>(Ldev/colorcc/Panel$Editor;Ldev/colorcc/Slider$Listener;)V

    iput-object p1, v0, Ldev/colorcc/Panel$SeekLine;->listener:Ldev/colorcc/Slider$Listener;

    .line 7897
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x41e00000    # 28.0f

    invoke-static {p0, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    const/4 p3, -0x1

    invoke-direct {p1, p3, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private unpin(Landroid/view/View;Ldev/colorcc/Panel$TileGrid;[F)V
    .locals 4

    .line 8674
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Ldev/colorcc/Panel$TileGrid;

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    const v0, 0x7e000003

    .line 8675
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 8676
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v1, p1}, Ldev/colorcc/Panel$TileGrid;->removeCell(Landroid/view/View;)V

    const/4 p1, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_2

    .line 8677
    iget-boolean v2, p2, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    aget v2, p3, v1

    aget p3, p3, p1

    invoke-virtual {p2, v2, p3}, Ldev/colorcc/Panel$TileGrid;->cellAt(FF)[I

    move-result-object p3

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p3, 0x0

    .line 8678
    :goto_1
    iget-object v2, p2, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez p3, :cond_3

    iget-object p1, p2, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_2

    :cond_3
    aget p1, p3, p1

    invoke-static {p2}, Ldev/colorcc/Panel$TileGrid;->access$14400(Ldev/colorcc/Panel$TileGrid;)I

    move-result v3

    mul-int/2addr p1, v3

    aget p3, p3, v1

    add-int/2addr p1, p3

    :goto_2
    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 8679
    invoke-direct {p0, p2, v0, p1}, Ldev/colorcc/Panel$Editor;->addCell(Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;I)V

    .line 8680
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showAddHints()V

    .line 8681
    iget-object p3, p2, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p1, p3, :cond_4

    iget-object p2, p2, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->popIn(Landroid/view/View;)V

    :cond_4
    :goto_3
    return-void
.end method

.method private usable(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 2

    .line 8460
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p2}, Ldev/colorcc/Logic;->kind(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Ldev/colorcc/Panel$Editor$9;

    invoke-direct {v1, p1, p2}, Ldev/colorcc/Panel$Editor$9;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8461
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Ldev/colorcc/Panel$Editor$10;

    invoke-direct {v1, p1, p2}, Ldev/colorcc/Panel$Editor$10;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8462
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->quiet(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private wire(Landroid/view/View;)V
    .locals 1

    .line 8365
    new-instance v0, Ldev/colorcc/Panel$Editor$61;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Editor$61;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8369
    new-instance p0, Ldev/colorcc/Panel$Editor$62;

    invoke-direct {p0}, Ldev/colorcc/Panel$Editor$62;-><init>()V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method across(Ldev/colorcc/Panel$TileGrid;F)Z
    .locals 5

    const/4 v0, 0x2

    .line 8748
    new-array v0, v0, [I

    .line 8749
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v1, v0}, Ldev/colorcc/Panel$TileGrid;->getLocationOnScreen([I)V

    const/4 v1, 0x1

    .line 8750
    aget v0, v0, v1

    int-to-float v0, v0

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v2}, Ldev/colorcc/Panel$TileGrid;->getHeight()I

    move-result v2

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Ldev/colorcc/Panel$Editor;->scale:F

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    cmpl-float p2, p2, v0

    const/4 v0, 0x0

    if-lez p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v0

    .line 8751
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    if-eq p1, v2, :cond_2

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    if-ne p1, p0, :cond_1

    goto :goto_1

    :cond_1
    move p0, v0

    goto :goto_2

    :cond_2
    :goto_1
    move p0, v1

    :goto_2
    if-ne p0, p2, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method close(Z)V
    .locals 17

    move-object/from16 v1, p0

    .line 8785
    const-string v0, " "

    iget-boolean v2, v1, Ldev/colorcc/Panel$Editor;->active:Z

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 8786
    iput-boolean v2, v1, Ldev/colorcc/Panel$Editor;->active:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 8787
    invoke-virtual {v1, v3, v3, v4, v4}, Ldev/colorcc/Panel$Editor;->edgeScroll(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;FF)V

    const v3, 0x7e000003

    if-eqz p1, :cond_19

    .line 8791
    :try_start_0
    iget v5, v1, Ldev/colorcc/Panel$Editor;->draftLook:I

    iget v6, v1, Ldev/colorcc/Panel$Editor;->lookBefore:I

    if-eq v5, v6, :cond_1

    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$17;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$17;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8792
    :cond_1
    iget v5, v1, Ldev/colorcc/Panel$Editor;->draftRows:I

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$13200(Ldev/colorcc/Panel;)I

    move-result v6

    if-eq v5, v6, :cond_2

    .line 8793
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v6, v1, Ldev/colorcc/Panel$Editor;->draftRows:I

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$13202(Ldev/colorcc/Panel;I)I

    .line 8794
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$21;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$21;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8796
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$14502(Ldev/colorcc/Panel;Ljava/util/List;)Ljava/util/List;

    .line 8798
    :cond_2
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    sget-boolean v6, Ldev/colorcc/PageSwipe;->moveRows:Z

    if-eq v5, v6, :cond_3

    .line 8799
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    sput-boolean v5, Ldev/colorcc/PageSwipe;->moveRows:Z

    .line 8800
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$22;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$22;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8802
    :cond_3
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftNames:Z

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$13400(Ldev/colorcc/Panel;)Z

    move-result v6

    if-eq v5, v6, :cond_4

    .line 8803
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget-boolean v6, v1, Ldev/colorcc/Panel$Editor;->draftNames:Z

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$13402(Ldev/colorcc/Panel;Z)Z

    .line 8804
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$23;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$23;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8806
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$14502(Ldev/colorcc/Panel;Ljava/util/List;)Ljava/util/List;

    .line 8808
    :cond_4
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    invoke-static {v5}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v5

    .line 8809
    iget v6, v1, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    iget-object v7, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v7}, Ldev/colorcc/Panel;->access$9000(Ldev/colorcc/Panel;)I

    move-result v7

    const/4 v8, 0x2

    if-ne v6, v7, :cond_5

    iget v6, v1, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    if-ne v6, v8, :cond_7

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$13300(Ldev/colorcc/Panel;)I

    move-result v6

    if-eq v5, v6, :cond_7

    .line 8810
    :cond_5
    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v7, v1, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$9002(Ldev/colorcc/Panel;I)I

    .line 8811
    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$9000(Ldev/colorcc/Panel;)I

    move-result v6

    if-ne v6, v8, :cond_6

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6, v5}, Ldev/colorcc/Panel;->access$13302(Ldev/colorcc/Panel;I)I

    .line 8812
    :cond_6
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$24;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$24;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8813
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$5500(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v5

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const v7, -0xea9a18

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result v6

    invoke-virtual {v5, v6}, Ldev/colorcc/Slider;->setIconColor(I)V

    .line 8815
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$14502(Ldev/colorcc/Panel;Ljava/util/List;)Ljava/util/List;

    .line 8817
    :cond_7
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v5, v5, Ldev/colorcc/Panel;->blur:I

    iget v6, v1, Ldev/colorcc/Panel$Editor;->blurBefore:I

    if-ne v5, v6, :cond_8

    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v5, v5, Ldev/colorcc/Panel;->blurCustom:F

    iget v6, v1, Ldev/colorcc/Panel$Editor;->blurCustomBefore:F

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_9

    .line 8818
    :cond_8
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$25;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$25;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8820
    :cond_9
    sget-object v5, Ldev/colorcc/Glass;->tune:[[F

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->tuneBefore:[[F

    invoke-static {v5, v6}, Ljava/util/Arrays;->deepEquals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    sget v5, Ldev/colorcc/Slider;->jelly:F

    iget v6, v1, Ldev/colorcc/Panel$Editor;->jellyBefore:F

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_b

    .line 8821
    :cond_a
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$26;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$26;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8824
    :cond_b
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftNotif:Z

    sget-boolean v6, Ldev/colorcc/Hook;->notifGlass:Z

    if-eq v5, v6, :cond_c

    .line 8825
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftNotif:Z

    sput-boolean v5, Ldev/colorcc/Hook;->notifGlass:Z

    .line 8826
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$27;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$27;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8828
    :cond_c
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftFooter:Z

    sget-boolean v6, Ldev/colorcc/Hook;->footerGlass:Z

    if-eq v5, v6, :cond_d

    .line 8829
    iget-boolean v5, v1, Ldev/colorcc/Panel$Editor;->draftFooter:Z

    sput-boolean v5, Ldev/colorcc/Hook;->footerGlass:Z

    .line 8830
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$28;

    invoke-direct {v6, v1}, Ldev/colorcc/Panel$Editor$28;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8834
    :cond_d
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$14600(Ldev/colorcc/Panel;)V

    .line 8835
    iget v5, v1, Ldev/colorcc/Panel$Editor;->draftLook:I

    sput v5, Ldev/colorcc/Glass;->look:I

    .line 8836
    iget-object v5, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v6, Ldev/colorcc/Panel$Editor$29;

    invoke-direct {v6}, Ldev/colorcc/Panel$Editor$29;-><init>()V

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8838
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 8839
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 8840
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 8841
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    .line 8842
    iget-object v10, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-static {v10}, Ldev/colorcc/Panel$TileGrid;->access$14700(Ldev/colorcc/Panel$TileGrid;)V

    const v10, 0x7fffffff

    move v11, v2

    .line 8845
    :goto_0
    iget-object v12, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v12, v12, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    const/4 v13, 0x1

    if-ge v11, v12, :cond_f

    .line 8846
    iget-object v12, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v12, v12, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    invoke-direct {v1, v12}, Ldev/colorcc/Panel$Editor;->isTiles(Landroid/view/View;)Z

    move-result v12

    if-eqz v12, :cond_e

    iget-object v10, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v10, v10, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object v10, v10, v11

    aget v10, v10, v13

    :cond_e
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_f
    move v11, v2

    .line 8848
    :goto_1
    iget-object v12, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v12, v12, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_14

    .line 8849
    iget-object v12, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v12, v12, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    .line 8850
    invoke-direct {v1, v12}, Ldev/colorcc/Panel$Editor;->isTiles(Landroid/view/View;)Z

    move-result v14

    if-eqz v14, :cond_10

    move/from16 v16, v13

    goto/16 :goto_3

    .line 8851
    :cond_10
    iget-object v14, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v14, v14, Ldev/colorcc/Panel$TileGrid;->spots:[[I

    aget-object v14, v14, v11

    .line 8852
    aget v15, v14, v13

    if-le v15, v10, :cond_11

    aget v14, v14, v2

    add-int/lit8 v15, v15, -0x1

    filled-new-array {v14, v15}, [I

    move-result-object v14

    .line 8853
    :cond_11
    invoke-direct {v1, v12}, Ldev/colorcc/Panel$Editor;->isPin(Landroid/view/View;)Z

    move-result v15

    if-eqz v15, :cond_13

    .line 8854
    iget-object v15, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-static {v15}, Ldev/colorcc/Panel$TileGrid;->access$14800(Ldev/colorcc/Panel$TileGrid;)[[I

    move-result-object v15

    aget-object v15, v15, v2

    aget v15, v15, v11

    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-static {v4}, Ldev/colorcc/Panel$TileGrid;->access$14800(Ldev/colorcc/Panel$TileGrid;)[[I

    move-result-object v4

    aget-object v4, v4, v13

    aget v4, v4, v11

    .line 8855
    invoke-virtual {v12, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-ne v15, v13, :cond_12

    if-ne v4, v13, :cond_12

    move/from16 v16, v13

    goto :goto_2

    :cond_12
    move/from16 v16, v13

    aget v13, v14, v2

    aget v14, v14, v16

    filled-new-array {v13, v14, v15, v4}, [I

    move-result-object v14

    :goto_2
    invoke-interface {v9, v12, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_13
    move/from16 v16, v13

    .line 8858
    invoke-virtual {v12}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 8859
    invoke-interface {v6, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8860
    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-static {v4}, Ldev/colorcc/Panel$TileGrid;->access$14800(Ldev/colorcc/Panel$TileGrid;)[[I

    move-result-object v4

    aget-object v4, v4, v2

    aget v4, v4, v11

    iget-object v12, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-static {v12}, Ldev/colorcc/Panel$TileGrid;->access$14800(Ldev/colorcc/Panel$TileGrid;)[[I

    move-result-object v12

    aget-object v12, v12, v16

    aget v12, v12, v11

    filled-new-array {v4, v12}, [I

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v11, v11, 0x1

    move/from16 v13, v16

    const/4 v4, 0x0

    goto/16 :goto_1

    :cond_14
    move/from16 v16, v13

    .line 8862
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    new-array v11, v8, [I

    aput v4, v11, v16

    aput v8, v11, v2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    move v8, v2

    .line 8863
    :goto_4
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v11

    if-ge v8, v11, :cond_15

    .line 8864
    aget-object v11, v4, v2

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    aget v12, v12, v2

    aput v12, v11, v8

    .line 8865
    aget-object v11, v4, v16

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    aget v12, v12, v16

    aput v12, v11, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 8868
    :cond_15
    new-array v7, v2, [[I

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[I

    aget-object v8, v4, v16

    invoke-static {v7, v8}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result v7

    .line 8869
    invoke-interface {v9}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_16

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [I

    aget v12, v11, v16

    invoke-static {v11}, Ldev/colorcc/Logic;->pinSize([I)[I

    move-result-object v11

    aget v11, v11, v16

    add-int/2addr v12, v11

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto :goto_5

    :cond_16
    const/16 v8, 0x67

    .line 8870
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 8871
    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    filled-new-array {v2, v7}, [I

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8872
    aget-object v7, v4, v2

    array-length v11, v7

    add-int/lit8 v11, v11, 0x1

    invoke-static {v7, v11}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v7

    aget-object v4, v4, v16

    array-length v11, v4

    add-int/lit8 v11, v11, 0x1

    invoke-static {v4, v11}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    filled-new-array {v7, v4}, [[I

    move-result-object v4

    .line 8873
    aget-object v7, v4, v2

    array-length v11, v7

    add-int/lit8 v11, v11, -0x1

    invoke-static {v8}, Ldev/colorcc/Logic;->spanW(C)I

    move-result v12

    aput v12, v7, v11

    .line 8874
    aget-object v7, v4, v16

    array-length v11, v7

    add-int/lit8 v11, v11, -0x1

    invoke-static {v8}, Ldev/colorcc/Logic;->spanH(C)I

    move-result v8

    aput v8, v7, v11

    .line 8875
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldev/colorcc/Logic;->layout(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 8876
    new-array v7, v2, [[I

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    invoke-static {v6, v4}, Ldev/colorcc/Logic;->encode([[I[[I)Ljava/lang/String;

    move-result-object v4

    .line 8877
    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$2100(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v6}, Ldev/colorcc/Logic;->encodePins(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v9}, Ldev/colorcc/Logic;->encodePins(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    .line 8879
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "editor done: cards "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11}, Ldev/colorcc/Panel;->access$13100(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11}, Ldev/colorcc/Panel;->access$2000(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " now "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", tile bar at row "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 8881
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$13100(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2000(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 8882
    :cond_17
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, v5}, Ldev/colorcc/Panel;->access$13102(Ldev/colorcc/Panel;Ljava/lang/String;)Ljava/lang/String;

    .line 8883
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, v4}, Ldev/colorcc/Panel;->access$2002(Ldev/colorcc/Panel;Ljava/lang/String;)Ljava/lang/String;

    .line 8884
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2100(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 8885
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2100(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 8886
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v4, Ldev/colorcc/Panel$Editor$18;

    invoke-direct {v4, v1, v7}, Ldev/colorcc/Panel$Editor$18;-><init>(Ldev/colorcc/Panel$Editor;Ljava/lang/String;)V

    invoke-static {v0, v4}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 8889
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v4}, Ldev/colorcc/Panel;->access$14502(Ldev/colorcc/Panel;Ljava/util/List;)Ljava/util/List;

    .line 8890
    :cond_18
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$14900(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Blocks;

    move-result-object v0

    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$13100(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ldev/colorcc/Panel$Blocks;->arrange(Ljava/lang/String;)V

    goto :goto_7

    .line 8893
    :cond_19
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v0, v0, Ldev/colorcc/Panel;->blur:I

    iget v4, v1, Ldev/colorcc/Panel$Editor;->blurBefore:I

    if-ne v0, v4, :cond_1a

    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v0, v0, Ldev/colorcc/Panel;->blurCustom:F

    iget v4, v1, Ldev/colorcc/Panel$Editor;->blurCustomBefore:F

    cmpl-float v0, v0, v4

    if-eqz v0, :cond_1b

    .line 8894
    :cond_1a
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v4, v1, Ldev/colorcc/Panel$Editor;->blurBefore:I

    iput v4, v0, Ldev/colorcc/Panel;->blur:I

    .line 8895
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v4, v1, Ldev/colorcc/Panel$Editor;->blurCustomBefore:F

    iput v4, v0, Ldev/colorcc/Panel;->blurCustom:F

    .line 8896
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$12800(Ldev/colorcc/Panel;)V

    :cond_1b
    move v0, v2

    :goto_6
    const/4 v4, 0x3

    if-ge v0, v4, :cond_1c

    .line 8898
    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->tuneBefore:[[F

    aget-object v4, v4, v0

    sget-object v5, Ldev/colorcc/Glass;->tune:[[F

    aget-object v5, v5, v0

    const/4 v6, 0x7

    invoke-static {v4, v2, v5, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 8899
    :cond_1c
    iget v0, v1, Ldev/colorcc/Panel$Editor;->jellyBefore:F

    sput v0, Ldev/colorcc/Slider;->jelly:F

    :cond_1d
    :goto_7
    if-eqz p1, :cond_1e

    .line 8901
    iget v0, v1, Ldev/colorcc/Panel$Editor;->draftLook:I

    goto :goto_8

    :cond_1e
    iget v0, v1, Ldev/colorcc/Panel$Editor;->lookBefore:I

    :goto_8
    sput v0, Ldev/colorcc/Glass;->look:I

    .line 8902
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$12700(Landroid/view/View;)V

    if-eqz p1, :cond_23

    .line 8903
    sget-object v0, Ldev/colorcc/Hook;->host:Ljava/lang/Object;

    if-eqz v0, :cond_23

    .line 8904
    new-instance v0, Ljava/util/ArrayList;

    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->fixed:Ljava/util/List;

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 8905
    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v4, v4, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 8907
    :cond_1f
    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v4, v4, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_20
    :goto_a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 8908
    invoke-direct {v1, v5}, Ldev/colorcc/Panel$Editor;->isPin(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_20

    invoke-virtual {v5, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 8912
    :cond_21
    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$14500(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_22

    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15000(Ldev/colorcc/Panel;)Z

    move-result v3

    if-eqz v3, :cond_22

    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$000(Ldev/colorcc/Panel;)Z

    move-result v3

    if-eqz v3, :cond_22

    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$15100(Ldev/colorcc/Panel;)V

    .line 8913
    :cond_22
    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    .line 8914
    sget-object v3, Ldev/colorcc/Hook;->host:Ljava/lang/Object;

    const-string v4, "changeTilesByUser"

    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v1, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 8915
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "editor done: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " tiles now "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 8918
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, v2}, Ldev/colorcc/Panel;->access$15200(Ldev/colorcc/Panel;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_b

    :catchall_0
    move-exception v0

    .line 8922
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "editor not saved: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 8924
    :cond_23
    :goto_b
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->bindings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/colorcc/Panel$Bound;

    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v4, Ldev/colorcc/Panel$Editor$19;

    invoke-direct {v4, v2}, Ldev/colorcc/Panel$Editor$19;-><init>(Ldev/colorcc/Panel$Bound;)V

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    goto :goto_c

    .line 8925
    :cond_24
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->bindings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 8926
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->created:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, v1, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v4, Ldev/colorcc/Panel$Editor$20;

    invoke-direct {v4, v2}, Ldev/colorcc/Panel$Editor$20;-><init>(Ljava/lang/Object;)V

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    goto :goto_d

    .line 8927
    :cond_25
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->created:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 8928
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v1, Ldev/colorcc/Panel$Editor;->live:Ljava/util/Map;

    .line 8930
    iget-object v0, v1, Ldev/colorcc/Panel$Editor;->shown:Ldev/colorcc/Motion$Value;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 7414
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7415
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 7417
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method drop(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;FF)Z
    .locals 8

    .line 8640
    invoke-direct {p0, p2}, Ldev/colorcc/Panel$Editor;->isTiles(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x2

    .line 8641
    new-array v7, v0, [F

    aput p3, v7, v1

    const/4 p3, 0x1

    aput p4, v7, p3

    .line 8643
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    if-ne p1, v0, :cond_2

    :cond_1
    invoke-virtual {p0, p4}, Ldev/colorcc/Panel$Editor;->overBlocks(F)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8644
    new-instance p1, Ldev/colorcc/Panel$Editor$68;

    invoke-direct {p1, p0, p2, v7}, Ldev/colorcc/Panel$Editor$68;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;[F)V

    move-object v3, p0

    goto :goto_1

    .line 8645
    :cond_2
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    if-ne p1, v0, :cond_4

    invoke-direct {p0, p2}, Ldev/colorcc/Panel$Editor;->isPin(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 8646
    invoke-virtual {p0, p4}, Ldev/colorcc/Panel$Editor;->overBlocks(F)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v2, Ldev/colorcc/Panel$Editor$69;

    move-object v3, p0

    move-object v5, p1

    move-object v4, p2

    move v6, p4

    invoke-direct/range {v2 .. v7}, Ldev/colorcc/Panel$Editor$69;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;Ldev/colorcc/Panel$TileGrid;F[F)V

    move-object p1, v2

    goto :goto_1

    :cond_3
    move-object v3, p0

    goto :goto_0

    :cond_4
    move-object v3, p0

    move-object v5, p1

    move-object v4, p2

    move v6, p4

    .line 8647
    invoke-virtual {v3, v5, v6}, Ldev/colorcc/Panel$Editor;->across(Ldev/colorcc/Panel$TileGrid;F)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 8648
    new-instance p1, Ldev/colorcc/Panel$Editor$70;

    invoke-direct {p1, v3, v4, v7}, Ldev/colorcc/Panel$Editor$70;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;[F)V

    goto :goto_1

    :cond_5
    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_6

    return v1

    .line 8652
    :cond_6
    new-instance p0, Ldev/colorcc/Panel$Editor$71;

    invoke-direct {p0, v3, p1}, Ldev/colorcc/Panel$Editor$71;-><init>(Ldev/colorcc/Panel$Editor;Ljava/lang/Runnable;)V

    invoke-virtual {v3, p0}, Ldev/colorcc/Panel$Editor;->post(Ljava/lang/Runnable;)Z

    return p3
.end method

.method edgeScroll(Ldev/colorcc/Panel$TileGrid;Landroid/view/View;FF)V
    .locals 0

    .line 8762
    iput-object p1, p0, Ldev/colorcc/Panel$Editor;->edgeGrid:Ldev/colorcc/Panel$TileGrid;

    .line 8763
    iput-object p2, p0, Ldev/colorcc/Panel$Editor;->edgeCell:Landroid/view/View;

    .line 8764
    iput p3, p0, Ldev/colorcc/Panel$Editor;->edgeX:F

    .line 8765
    iput p4, p0, Ldev/colorcc/Panel$Editor;->edgeY:F

    .line 8766
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->edgeStep:Ljava/lang/Runnable;

    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$Editor;->removeCallbacks(Ljava/lang/Runnable;)Z

    if-eqz p1, :cond_0

    .line 8767
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->edgeStep:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Editor;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$appTiles$33$dev-colorcc-Panel$Editor(Ljava/util/List;)V
    .locals 4

    .line 8395
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.quicksettings.action.QS_TILE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x80

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 8397
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 8398
    const-string v1, "android.permission.BIND_QUICK_SETTINGS_TILE"

    iget-object v2, v0, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 8399
    :cond_0
    iget-object v1, v0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 8400
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "custom("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method synthetic lambda$badge$28$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 0

    .line 8342
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->move(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$badge$29$dev-colorcc-Panel$Editor(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 8342
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$0;

    invoke-direct {v0, p0, p1}, Ldev/colorcc/Panel$Editor$0;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;)V

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$close$49$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8791
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "look"

    iget p0, p0, Ldev/colorcc/Panel$Editor;->draftLook:I

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$50$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8794
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$13200(Ldev/colorcc/Panel;)I

    move-result p0

    const-string v1, "tileRows"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$51$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8800
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "notifSwipe"

    iget-boolean p0, p0, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$52$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8804
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$13400(Ldev/colorcc/Panel;)Z

    move-result p0

    const-string v1, "tileNames"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$53$dev-colorcc-Panel$Editor()V
    .locals 3

    .line 8812
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$9000(Ldev/colorcc/Panel;)I

    move-result v1

    const-string v2, "iconColours"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$13300(Ldev/colorcc/Panel;)I

    move-result p0

    const-string v1, "customColour"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$54$dev-colorcc-Panel$Editor()V
    .locals 3

    .line 8818
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v1, v1, Ldev/colorcc/Panel;->blur:I

    const-string v2, "blur"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget p0, p0, Ldev/colorcc/Panel;->blurCustom:F

    const-string v1, "blurCustom"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$55$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8821
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v0, Ldev/colorcc/Glass;->tune:[[F

    invoke-static {v0}, Ldev/colorcc/Logic;->encodeTunes([[F)Ljava/lang/String;

    move-result-object v0

    const-string v1, "glassTune"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "jelly"

    sget v1, Ldev/colorcc/Slider;->jelly:F

    .line 8822
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$56$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8826
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "notifGlass"

    iget-boolean p0, p0, Ldev/colorcc/Panel$Editor;->draftNotif:Z

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$57$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8830
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "footerGlass"

    iget-boolean p0, p0, Ldev/colorcc/Panel$Editor;->draftFooter:Z

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$close$58$dev-colorcc-Panel$Editor(Ljava/lang/String;)V
    .locals 3

    .line 8886
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$15300(Ldev/colorcc/Panel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$13100(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "layout"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$2000(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "places"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pins"

    .line 8887
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$drop$44$dev-colorcc-Panel$Editor(Landroid/view/View;[F)V
    .locals 0

    .line 8644
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Editor;->pin(Landroid/view/View;[F)V

    return-void
.end method

.method synthetic lambda$drop$45$dev-colorcc-Panel$Editor(Landroid/view/View;Ldev/colorcc/Panel$TileGrid;F[F)V
    .locals 0

    .line 8646
    invoke-virtual {p0, p2, p3}, Ldev/colorcc/Panel$Editor;->across(Ldev/colorcc/Panel$TileGrid;F)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    :goto_0
    invoke-direct {p0, p1, p2, p4}, Ldev/colorcc/Panel$Editor;->unpin(Landroid/view/View;Ldev/colorcc/Panel$TileGrid;[F)V

    return-void
.end method

.method synthetic lambda$drop$46$dev-colorcc-Panel$Editor(Landroid/view/View;[F)V
    .locals 0

    .line 8648
    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$Editor;->move(Landroid/view/View;[F)V

    return-void
.end method

.method synthetic lambda$drop$47$dev-colorcc-Panel$Editor(Ljava/lang/Runnable;)V
    .locals 0

    .line 8652
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fill$26$dev-colorcc-Panel$Editor(Ljava/lang/Runnable;)V
    .locals 0

    .line 8097
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Editor()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 7448
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Editor;->close(Z)V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 1

    .line 7448
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$6;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Editor$6;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$10$dev-colorcc-Panel$Editor(I)V
    .locals 2

    .line 7573
    iput p1, p0, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    .line 7574
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->iconChoice:Ldev/colorcc/Panel$Segmented;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 7575
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showColour()V

    return-void
.end method

.method synthetic lambda$new$11$dev-colorcc-Panel$Editor(FZ)V
    .locals 0

    .line 0
    const/high16 p2, 0x43b40000    # 360.0f

    mul-float/2addr p1, p2

    const/4 p2, 0x0

    .line 7589
    invoke-direct {p0, p2, p1}, Ldev/colorcc/Panel$Editor;->pickColour(IF)V

    return-void
.end method

.method synthetic lambda$new$12$dev-colorcc-Panel$Editor(FZ)V
    .locals 0

    .line 0
    const/4 p2, 0x1

    .line 7591
    invoke-direct {p0, p2, p1}, Ldev/colorcc/Panel$Editor;->pickColour(IF)V

    return-void
.end method

.method synthetic lambda$new$13$dev-colorcc-Panel$Editor(FZ)V
    .locals 0

    .line 0
    const/high16 p2, 0x3f400000    # 0.75f

    mul-float/2addr p1, p2

    const/high16 p2, 0x3e800000    # 0.25f

    add-float/2addr p1, p2

    const/4 p2, 0x2

    .line 7592
    invoke-direct {p0, p2, p1}, Ldev/colorcc/Panel$Editor;->pickColour(IF)V

    return-void
.end method

.method synthetic lambda$new$14$dev-colorcc-Panel$Editor(I)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 7596
    :goto_0
    iput-boolean v1, p0, Ldev/colorcc/Panel$Editor;->draftNames:Z

    .line 7597
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->namesChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    return-void
.end method

.method synthetic lambda$new$16$dev-colorcc-Panel$Editor(I)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 7605
    :goto_0
    iput-boolean v1, p0, Ldev/colorcc/Panel$Editor;->draftNotif:Z

    .line 7606
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->notifChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    return-void
.end method

.method synthetic lambda$new$17$dev-colorcc-Panel$Editor(I)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 7612
    :goto_0
    iput-boolean v1, p0, Ldev/colorcc/Panel$Editor;->draftFooter:Z

    .line 7613
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->footerChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    return-void
.end method

.method synthetic lambda$new$18$dev-colorcc-Panel$Editor(I)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 7618
    :goto_0
    iput-boolean v1, p0, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    .line 7619
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->swipeChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    return-void
.end method

.method synthetic lambda$new$19$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 1

    .line 7626
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$12;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Editor$12;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Panel$Editor()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 7457
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Editor;->close(Z)V

    return-void
.end method

.method synthetic lambda$new$20$dev-colorcc-Panel$Editor(FF)V
    .locals 0

    .line 7660
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->placeTabs(F)V

    return-void
.end method

.method synthetic lambda$new$21$dev-colorcc-Panel$Editor(FF)V
    .locals 0

    .line 7662
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->placeHeader(F)V

    return-void
.end method

.method synthetic lambda$new$22$dev-colorcc-Panel$Editor(Landroid/view/View;II)V
    .locals 1

    .line 7667
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    if-nez v0, :cond_2

    iget v0, p0, Ldev/colorcc/Panel$Editor;->tab:I

    if-nez v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    :goto_0
    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    :goto_1
    invoke-direct {p0, p2, p3}, Ldev/colorcc/Panel$Editor;->followScroll(II)V

    return-void
.end method

.method synthetic lambda$new$23$dev-colorcc-Panel$Editor(Landroid/view/View;IIII)V
    .locals 0

    .line 7666
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance p4, Ldev/colorcc/Panel$Editor$67;

    invoke-direct {p4, p0, p1, p3, p5}, Ldev/colorcc/Panel$Editor$67;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;II)V

    invoke-static {p2, p4}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 1

    .line 7457
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$64;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Editor$64;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$4$dev-colorcc-Panel$Editor(I)V
    .locals 2

    .line 7465
    iput p1, p0, Ldev/colorcc/Panel$Editor;->tab:I

    .line 7466
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 7467
    invoke-direct {p0, p1, v1}, Ldev/colorcc/Panel$Editor;->showTab(IZ)V

    .line 7470
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->headerAway:Ldev/colorcc/Motion$Value;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    if-nez p1, :cond_0

    .line 7471
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    :goto_0
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    iput p1, p0, Ldev/colorcc/Panel$Editor;->lastSeen:I

    return-void
.end method

.method synthetic lambda$new$48$dev-colorcc-Panel$Editor()V
    .locals 2

    .line 8758
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Editor$16;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Editor$16;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$5$dev-colorcc-Panel$Editor()V
    .locals 0

    .line 7510
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->reset()V

    return-void
.end method

.method synthetic lambda$new$6$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 1

    .line 7510
    iget-object p1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$14;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Editor$14;-><init>(Ldev/colorcc/Panel$Editor;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$dev-colorcc-Panel$Editor(IFZ)V
    .locals 4

    .line 7544
    sget p3, Ldev/colorcc/Glass;->look:I

    const/4 v0, 0x2

    if-le p3, v0, :cond_0

    return-void

    .line 7545
    :cond_0
    sget-object p3, Ldev/colorcc/Glass;->TUNE_RANGE:[[F

    aget-object p3, p3, p1

    .line 7546
    sget-object v0, Ldev/colorcc/Glass;->tune:[[F

    sget v1, Ldev/colorcc/Glass;->look:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget v2, p3, v1

    invoke-static {p2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p2

    const/4 v3, 0x1

    aget v3, p3, v3

    aget p3, p3, v1

    sub-float/2addr v3, p3

    mul-float/2addr p2, v3

    add-float/2addr v2, p2

    aput v2, v0, p1

    .line 7547
    invoke-static {p0}, Ldev/colorcc/Panel;->access$12700(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$new$8$dev-colorcc-Panel$Editor(FZ)V
    .locals 2

    .line 7559
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    const/high16 v1, 0x40200000    # 2.5f

    mul-float/2addr p1, v1

    iput p1, v0, Ldev/colorcc/Panel;->blurCustom:F

    if-eqz p2, :cond_0

    .line 7560
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$12800(Ldev/colorcc/Panel;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$9$dev-colorcc-Panel$Editor(I)V
    .locals 1

    .line 0
    add-int/lit8 v0, p1, 0x1

    .line 7566
    iput v0, p0, Ldev/colorcc/Panel$Editor;->draftRows:I

    .line 7567
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->rowsChoice:Ldev/colorcc/Panel$Segmented;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    return-void
.end method

.method synthetic lambda$samsungSpec$34$dev-colorcc-Panel$Editor(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8412
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 8411
    const-string v1, "com.android.systemui.qs.pipeline.data.repository.TileNameConverter"

    invoke-static {v1, v0}, Ldev/colorcc/XpHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 8413
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 8411
    const-string p1, "toTileSpec"

    invoke-static {v0, p1, p0}, Ldev/colorcc/XpHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$tuneLine$25$dev-colorcc-Panel$Editor(Ldev/colorcc/Slider$Listener;FZ)V
    .locals 1

    .line 7896
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Editor$7;

    invoke-direct {v0, p1, p2, p3}, Ldev/colorcc/Panel$Editor$7;-><init>(Ldev/colorcc/Slider$Listener;FZ)V

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$wire$30$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 2

    .line 8366
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 8367
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->move(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$wire$31$dev-colorcc-Panel$Editor(Landroid/view/View;)V
    .locals 2

    .line 8365
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Editor$11;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$Editor$11;-><init>(Ldev/colorcc/Panel$Editor;Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method logFit()V
    .locals 6

    .line 7786
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 7787
    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 7788
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Editor;->getLocationOnScreen([I)V

    .line 7789
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->getLocationOnScreen([I)V

    .line 7790
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 7791
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "editor fit: editor "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x1

    aget v5, v1, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " to "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v1, v4

    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getHeight()I

    move-result v5

    add-int/2addr v1, v5

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " of a "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " px window, bottom margin "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7792
    invoke-virtual {p0}, Ldev/colorcc/Panel$Editor;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lists from "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    .line 7793
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " px tall at scale "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldev/colorcc/Panel$Editor;->scale:F

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", layout content "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    .line 7794
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", look content "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", panel translation "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    .line 7795
    invoke-virtual {v0}, Ldev/colorcc/Panel;->getTranslationY()F

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", panel height "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {p0}, Ldev/colorcc/Panel;->getHeight()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 7791
    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method move(Landroid/view/View;[F)V
    .locals 10

    .line 8701
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Ldev/colorcc/Panel$TileGrid;

    if-eqz v0, :cond_8

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->isTiles(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 8702
    :cond_0
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Editor;->isPin(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 8703
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-direct {p0, p1, p2, v1}, Ldev/colorcc/Panel$Editor;->unpin(Landroid/view/View;Ldev/colorcc/Panel$TileGrid;[F)V

    return-void

    .line 8706
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Ldev/colorcc/Panel$TileGrid;

    .line 8707
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->chosenGrid:Ldev/colorcc/Panel$TileGrid;

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->availableGrid:Ldev/colorcc/Panel$TileGrid;

    if-ne v0, v2, :cond_2

    move-object v2, v3

    goto :goto_0

    :cond_2
    if-ne v0, v3, :cond_3

    goto :goto_0

    .line 8708
    :cond_3
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    if-ne v0, v2, :cond_4

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->hiddenGrid:Ldev/colorcc/Panel$TileGrid;

    :cond_4
    :goto_0
    const/4 v3, 0x2

    .line 8710
    new-array v3, v3, [I

    .line 8711
    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v4, 0x0

    .line 8712
    aget v5, v3, v4

    int-to-float v5, v5

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v7

    mul-float/2addr v6, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    const/4 v6, 0x1

    aget v3, v3, v6

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result v9

    mul-float/2addr v8, v9

    div-float/2addr v8, v7

    add-float/2addr v3, v8

    .line 8713
    invoke-virtual {v0, p1}, Ldev/colorcc/Panel$TileGrid;->removeCell(Landroid/view/View;)V

    if-nez p2, :cond_5

    goto :goto_1

    .line 8714
    :cond_5
    aget v1, p2, v4

    aget p2, p2, v6

    invoke-virtual {v2, v1, p2}, Ldev/colorcc/Panel$TileGrid;->cellAt(FF)[I

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_6

    .line 8715
    aget p2, v1, v6

    invoke-static {v2}, Ldev/colorcc/Panel$TileGrid;->access$14400(Ldev/colorcc/Panel$TileGrid;)I

    move-result v6

    mul-int/2addr p2, v6

    aget v4, v1, v4

    add-int/2addr v4, p2

    goto :goto_2

    :cond_6
    iget-boolean p2, v2, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    if-eqz p2, :cond_7

    iget-object p2, v2, Ldev/colorcc/Panel$TileGrid;->order:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    :cond_7
    :goto_2
    invoke-virtual {v2, p1, v4, v1}, Ldev/colorcc/Panel$TileGrid;->addCell(Landroid/view/View;I[I)V

    .line 8716
    iget-boolean p2, v2, Ldev/colorcc/Panel$TileGrid;->reorder:Z

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Editor;->glyph(Landroid/view/View;Z)V

    .line 8717
    invoke-direct {p0}, Ldev/colorcc/Panel$Editor;->showAddHints()V

    const/4 p2, 0x0

    .line 8719
    invoke-virtual {v0, p2}, Ldev/colorcc/Panel$TileGrid;->setTranslationZ(F)V

    .line 8720
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v2, p2}, Ldev/colorcc/Panel$TileGrid;->setTranslationZ(F)V

    .line 8721
    new-instance p2, Ldev/colorcc/Panel$Editor$5;

    invoke-direct {p2, p0, v5, v3}, Ldev/colorcc/Panel$Editor$5;-><init>(Ldev/colorcc/Panel$Editor;FF)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 8738
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p2, p1, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    const v1, 0x3f333333    # 0.7f

    invoke-virtual {p2, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8739
    iget-object p2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object v2, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v3, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p2, p1, v2, v3}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    invoke-virtual {p2, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8740
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object p2, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p0, p1, v0, p2}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    :cond_8
    :goto_3
    return-void
.end method

.method protected onMeasure(II)V
    .locals 9

    .line 7752
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 7753
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_1

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$12300(Ldev/colorcc/Panel;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 7754
    :goto_1
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 7755
    iget-object v4, p0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v1, :cond_2

    .line 7758
    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 7759
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 7760
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, -0x3f800000    # -4.0f

    invoke-static {v3, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_2

    .line 7763
    :cond_2
    iget-object v7, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x43a00000    # 320.0f

    invoke-static {v7, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 7764
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 7765
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {v3, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 7767
    :goto_2
    iget-boolean v3, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    if-eq v1, v3, :cond_4

    .line 7768
    iput-boolean v1, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    .line 7769
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    if-eqz v1, :cond_3

    const/16 v2, 0x8

    :cond_3
    invoke-virtual {v3, v2}, Ldev/colorcc/Panel$Segmented;->setVisibility(I)V

    .line 7770
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->tabAt:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1}, Ldev/colorcc/Motion$Value;->value()F

    move-result v1

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Editor;->placeTabs(F)V

    .line 7774
    :cond_4
    iget-boolean v1, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$12400(Ldev/colorcc/Panel;)F

    move-result v1

    goto :goto_3

    :cond_5
    move v1, v6

    :goto_3
    iput v1, p0, Ldev/colorcc/Panel$Editor;->scale:F

    .line 7775
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 7776
    iget-boolean v2, p0, Ldev/colorcc/Panel$Editor;->wide:Z

    if-eqz v2, :cond_6

    int-to-float v0, v0

    iget v2, p0, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x44240000    # 656.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_4

    :cond_6
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x43aa0000    # 340.0f

    invoke-static {v0, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    :goto_4
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 7777
    iget v0, p0, Ldev/colorcc/Panel$Editor;->scale:F

    cmpg-float v0, v0, v6

    if-gez v0, :cond_7

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_5

    :cond_7
    const/4 v0, -0x1

    :goto_5
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 7778
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 7779
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 7780
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    iget v1, p0, Ldev/colorcc/Panel$Editor;->scale:F

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 7781
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    iget v1, p0, Ldev/colorcc/Panel$Editor;->scale:F

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 7782
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method open()V
    .locals 8

    .line 7993
    sget-object v1, Ldev/colorcc/Hook;->host:Ljava/lang/Object;

    if-eqz v1, :cond_9

    .line 7994
    iget-boolean v0, p0, Ldev/colorcc/Panel$Editor;->active:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v6, 0x1

    .line 7995
    iput-boolean v6, p0, Ldev/colorcc/Panel$Editor;->active:Z

    .line 7996
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    .line 7997
    const-string v0, "getSpecs"

    const/4 v7, 0x0

    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {v1, v0, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$12900(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 7998
    :cond_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$Editor;->live:Ljava/util/Map;

    .line 7999
    invoke-static {}, Ldev/colorcc/Panel;->access$13000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 8000
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->live:Ljava/util/Map;

    const-string v4, "getTileSpec"

    new-array v5, v7, [Ljava/lang/Object;

    invoke-static {v2, v4, v5}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 8002
    :cond_2
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->fixed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 8005
    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 8006
    invoke-static {v2}, Ldev/colorcc/Logic;->kind(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_4

    invoke-direct {p0, v2}, Ldev/colorcc/Panel$Editor;->shows(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    :cond_4
    iget-object v3, p0, Ldev/colorcc/Panel$Editor;->fixed:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 8008
    :cond_5
    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->before:Ljava/util/List;

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$13100(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2000(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2100(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Editor;->fill(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 8009
    sget p0, Ldev/colorcc/Glass;->look:I

    iput p0, v0, Ldev/colorcc/Panel$Editor;->lookBefore:I

    .line 8010
    sget p0, Ldev/colorcc/Glass;->look:I

    iput p0, v0, Ldev/colorcc/Panel$Editor;->draftLook:I

    .line 8011
    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->lookChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v1, p0, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8012
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget p0, p0, Ldev/colorcc/Panel;->blur:I

    iput p0, v0, Ldev/colorcc/Panel$Editor;->blurBefore:I

    .line 8013
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget p0, p0, Ldev/colorcc/Panel;->blurCustom:F

    iput p0, v0, Ldev/colorcc/Panel$Editor;->blurCustomBefore:F

    .line 8014
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->blurChoice:Ldev/colorcc/Panel$Segmented;

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v1, v1, Ldev/colorcc/Panel;->blur:I

    invoke-virtual {p0, v1, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8015
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->blurBox:Landroid/widget/LinearLayout;

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v1, v1, Ldev/colorcc/Panel;->blur:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_6

    move v1, v7

    goto :goto_3

    :cond_6
    const/16 v1, 0x8

    :goto_3
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 8016
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->blurLine:Ldev/colorcc/Panel$SeekLine;

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    iget v1, v1, Ldev/colorcc/Panel;->blurCustom:F

    const/high16 v3, 0x40200000    # 2.5f

    div-float/2addr v1, v3

    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 8017
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$13200(Ldev/colorcc/Panel;)I

    move-result p0

    iput p0, v0, Ldev/colorcc/Panel$Editor;->draftRows:I

    .line 8018
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->rowsChoice:Ldev/colorcc/Panel$Segmented;

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$13200(Ldev/colorcc/Panel;)I

    move-result v1

    sub-int/2addr v1, v6

    invoke-virtual {p0, v1, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8019
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$9000(Ldev/colorcc/Panel;)I

    move-result p0

    iput p0, v0, Ldev/colorcc/Panel$Editor;->draftIconMode:I

    .line 8020
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->iconChoice:Ldev/colorcc/Panel$Segmented;

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$9000(Ldev/colorcc/Panel;)I

    move-result v1

    invoke-virtual {p0, v1, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8021
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$13300(Ldev/colorcc/Panel;)I

    move-result p0

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    invoke-static {p0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 8022
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->draftHsv:[F

    const/high16 v1, 0x3e800000    # 0.25f

    const/4 v3, 0x2

    aget v4, p0, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, p0, v3

    .line 8023
    invoke-direct {v0}, Ldev/colorcc/Panel$Editor;->showColour()V

    .line 8024
    new-array p0, v2, [[F

    iput-object p0, v0, Ldev/colorcc/Panel$Editor;->tuneBefore:[[F

    move p0, v7

    :goto_4
    if-ge p0, v2, :cond_7

    .line 8025
    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->tuneBefore:[[F

    sget-object v3, Ldev/colorcc/Glass;->tune:[[F

    aget-object v3, v3, p0

    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    aput-object v3, v1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_4

    .line 8026
    :cond_7
    invoke-direct {v0}, Ldev/colorcc/Panel$Editor;->showTunes()V

    .line 8027
    sget p0, Ldev/colorcc/Slider;->jelly:F

    iput p0, v0, Ldev/colorcc/Panel$Editor;->jellyBefore:F

    .line 8028
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->jellyLine:Ldev/colorcc/Panel$SeekLine;

    sget v1, Ldev/colorcc/Slider;->jelly:F

    const/high16 v2, 0x3fc00000    # 1.5f

    div-float/2addr v1, v2

    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 8029
    sget-boolean p0, Ldev/colorcc/PageSwipe;->moveRows:Z

    iput-boolean p0, v0, Ldev/colorcc/Panel$Editor;->draftSwipe:Z

    .line 8030
    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->swipeChoice:Ldev/colorcc/Panel$Segmented;

    xor-int/2addr p0, v6

    invoke-virtual {v1, p0, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8031
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$13400(Ldev/colorcc/Panel;)Z

    move-result p0

    iput-boolean p0, v0, Ldev/colorcc/Panel$Editor;->draftNames:Z

    .line 8032
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->namesChoice:Ldev/colorcc/Panel$Segmented;

    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$13400(Ldev/colorcc/Panel;)Z

    move-result v1

    xor-int/2addr v1, v6

    invoke-virtual {p0, v1, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8033
    sget-boolean p0, Ldev/colorcc/Hook;->notifGlass:Z

    iput-boolean p0, v0, Ldev/colorcc/Panel$Editor;->draftNotif:Z

    .line 8034
    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->notifChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v1, p0, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8035
    sget-boolean p0, Ldev/colorcc/Hook;->footerGlass:Z

    iput-boolean p0, v0, Ldev/colorcc/Panel$Editor;->draftFooter:Z

    .line 8036
    iget-object v1, v0, Ldev/colorcc/Panel$Editor;->footerChoice:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {v1, p0, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8037
    iput v7, v0, Ldev/colorcc/Panel$Editor;->tab:I

    .line 8038
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->tabs:Ldev/colorcc/Panel$Segmented;

    invoke-virtual {p0, v7, v7}, Ldev/colorcc/Panel$Segmented;->choose(IZ)V

    .line 8039
    invoke-direct {v0, v7, v7}, Ldev/colorcc/Panel$Editor;->showTab(IZ)V

    .line 8040
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->headerAway:Ldev/colorcc/Motion$Value;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8041
    invoke-direct {v0, v1}, Ldev/colorcc/Panel$Editor;->placeHeader(F)V

    .line 8042
    iput v7, v0, Ldev/colorcc/Panel$Editor;->lastSeen:I

    .line 8043
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v7, v7}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 8044
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->lookScroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v7, v7}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 8045
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->page:Landroid/widget/LinearLayout;

    iget-object v2, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v2, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    iget-object v4, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$13500(Ldev/colorcc/Panel;)I

    move-result v4

    iget-object v5, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iget-object v5, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-virtual {p0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 8047
    invoke-virtual {v0}, Ldev/colorcc/Panel$Editor;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_8

    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->shown:Ldev/colorcc/Motion$Value;

    invoke-virtual {p0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8048
    :cond_8
    invoke-virtual {v0, v7}, Ldev/colorcc/Panel$Editor;->setVisibility(I)V

    .line 8049
    iget-object p0, v0, Ldev/colorcc/Panel$Editor;->shown:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    :cond_9
    :goto_5
    return-void
.end method

.method overBlocks(F)Z
    .locals 3

    const/4 v0, 0x2

    .line 8628
    new-array v0, v0, [I

    .line 8629
    iget-object v1, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v1, v0}, Ldev/colorcc/Panel$TileGrid;->getLocationOnScreen([I)V

    const/4 v1, 0x1

    .line 8630
    aget v0, v0, v1

    int-to-float v0, v0

    iget-object v2, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {v2}, Ldev/colorcc/Panel$TileGrid;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget p0, p0, Ldev/colorcc/Panel$Editor;->scale:F

    mul-float/2addr v2, p0

    add-float/2addr v0, v2

    cmpg-float p0, p1, v0

    if-gez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method setSize(Landroid/view/View;II)V
    .locals 7

    .line 8284
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 8285
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v2, v2, -0x30

    const/4 v3, 0x0

    if-ne v2, p2, :cond_0

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v2, v2, -0x30

    if-ne v2, p3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    .line 8286
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v4

    mul-float/2addr v2, v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result v5

    mul-float/2addr v4, v5

    .line 8287
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    if-nez v1, :cond_1

    .line 8288
    invoke-direct {p0, p1, v2, v4}, Ldev/colorcc/Panel$Editor;->growFrom(Landroid/view/View;FF)V

    .line 8289
    :cond_1
    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->blockGrid:Ldev/colorcc/Panel$TileGrid;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$TileGrid;->settle(Landroid/view/View;)V

    return-void
.end method
