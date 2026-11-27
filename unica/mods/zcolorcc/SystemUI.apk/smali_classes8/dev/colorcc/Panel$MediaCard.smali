.class final Ldev/colorcc/Panel$MediaCard;
.super Landroid/widget/LinearLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MediaCard"
.end annotation


# instance fields
.field private final art:Landroid/widget/ImageView;

.field private final artist:Landroid/widget/TextView;

.field private final next:Landroid/widget/ImageView;

.field private final noteIcon:Landroid/graphics/drawable/Drawable;

.field private final pauseIcon:Landroid/graphics/drawable/Drawable;

.field private final play:Landroid/widget/ImageView;

.field private final playIcon:Landroid/graphics/drawable/Drawable;

.field private final playPop:Ldev/colorcc/Motion$Value;

.field private playing:Z

.field private final prev:Landroid/widget/ImageView;

.field private shownTitle:Ljava/lang/CharSequence;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private final tint:Ldev/colorcc/Panel$ArtTint;

.field private final title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 10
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

    .line 6481
    iput-object p1, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    .line 6482
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 6473
    const-string v0, "M8,5v14l11,-7z"

    invoke-static {v0}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$MediaCard;->playIcon:Landroid/graphics/drawable/Drawable;

    .line 6474
    const-string v1, "M6,19h4V5H6v14zM14,5v14h4V5h-4z"

    invoke-static {v1}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$MediaCard;->pauseIcon:Landroid/graphics/drawable/Drawable;

    .line 6475
    const-string v1, "M12,3v10.55c-0.59,-0.34 -1.27,-0.55 -2,-0.55 -2.21,0 -4,1.79 -4,4s1.79,4 4,4 4,-1.79 4,-4V7h4V3h-6z"

    invoke-static {v1}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$MediaCard;->noteIcon:Landroid/graphics/drawable/Drawable;

    .line 6477
    new-instance v1, Ldev/colorcc/Panel$ArtTint;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-static {p1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v1, p1, v3}, Ldev/colorcc/Panel$ArtTint;-><init>(Ldev/colorcc/Panel;F)V

    iput-object v1, p0, Ldev/colorcc/Panel$MediaCard;->tint:Ldev/colorcc/Panel$ArtTint;

    const/4 v3, 0x1

    .line 6483
    invoke-virtual {p0, v3}, Ldev/colorcc/Panel$MediaCard;->setOrientation(I)V

    .line 6484
    new-instance v4, Ldev/colorcc/Glass;

    invoke-static {p1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    int-to-float v5, v2

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v9, 0x3f000000    # 0.5f

    const v6, 0x1affffff

    const v7, 0x1affffff

    invoke-direct/range {v4 .. v9}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    .line 6486
    invoke-virtual {v4, v1}, Ldev/colorcc/Glass;->setUnderlay(Landroid/graphics/drawable/Drawable;)V

    .line 6487
    invoke-virtual {p0, v4}, Ldev/colorcc/Panel$MediaCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6489
    new-instance v1, Ldev/colorcc/Panel$MediaCard$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$MediaCard$0;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$MediaCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 6490
    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-virtual {p0, v2, v4, v1, v5}, Ldev/colorcc/Panel$MediaCard;->setPadding(IIII)V

    .line 6491
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    .line 6493
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 6494
    new-instance v2, Ldev/colorcc/Panel$MediaCard$1;

    invoke-direct {v2, p0, p1}, Ldev/colorcc/Panel$MediaCard$1;-><init>(Ldev/colorcc/Panel$MediaCard;Ldev/colorcc/Panel;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 6499
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 6500
    const-string v4, "M21,3H3C1.9,3 1,3.9 1,5v3h2V5h18v14h-7v2h7c1.1,0 2,-0.9 2,-2V5C23,3.9 22.1,3 21,3zM1,18v3h3C4,19.34 2.66,18 1,18zM1,14v2c2.76,0 5,2.24 5,5h2C8,17.13 4.87,14 1,14zM1,10v2c4.97,0 9,4.03 9,9h2C12,14.92 7.07,10 1,10z"

    invoke-static {v4}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6501
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 6502
    invoke-static {p1, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-static {p1, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-static {p1, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-static {p1, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-virtual {v2, v5, v6, v7, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    const/4 v4, 0x0

    .line 6503
    new-array v5, v4, [Ljava/lang/Object;

    const-string v6, "sound_output"

    invoke-virtual {p1, v6, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6504
    new-instance v5, Ldev/colorcc/Panel$MediaCard$2;

    invoke-direct {v5, p0}, Ldev/colorcc/Panel$MediaCard$2;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6505
    invoke-static {p1, v2}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 6506
    invoke-static {p2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 6507
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {p1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-static {p1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6508
    new-instance v1, Landroid/widget/Space;

    invoke-direct {v1, p2}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6509
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-static {p1, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-static {p1, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-direct {v1, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6510
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    const/4 v6, -0x1

    invoke-direct {v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v5, v1}, Ldev/colorcc/Panel$MediaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6511
    new-instance v1, Landroid/widget/Space;

    invoke-direct {v1, p2}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v1, v2}, Ldev/colorcc/Panel$MediaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 6512
    invoke-static {p1, p2, v1, v6, v3}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$MediaCard;->title:Landroid/widget/TextView;

    const/high16 v2, 0x41200000    # 10.0f

    const v5, -0x33000001    # -1.3421772E8f

    .line 6513
    invoke-static {p1, p2, v2, v5, v3}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ldev/colorcc/Panel$MediaCard;->artist:Landroid/widget/TextView;

    .line 6514
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Ldev/colorcc/Panel$MediaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6515
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v1}, Ldev/colorcc/Panel$MediaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6517
    invoke-static {p2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 6518
    const-string v2, "M6,6h2v12H6zM9.5,12l8.5,6V6z"

    invoke-static {v2}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const-string v3, "previous"

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {p1, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p2, v2, v3}, Ldev/colorcc/Panel$MediaCard;->control(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v2

    iput-object v2, p0, Ldev/colorcc/Panel$MediaCard;->prev:Landroid/widget/ImageView;

    .line 6519
    const-string v3, "play"

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {p1, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p2, v0, v3}, Ldev/colorcc/Panel$MediaCard;->control(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$MediaCard;->play:Landroid/widget/ImageView;

    .line 6520
    const-string v3, "M6,18l8.5,-6L6,6v12zM16,6v12h2V6z"

    invoke-static {v3}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const-string v5, "next"

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {p1, v5, v7}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p2, v3, v5}, Ldev/colorcc/Panel$MediaCard;->control(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object p2

    iput-object p2, p0, Ldev/colorcc/Panel$MediaCard;->next:Landroid/widget/ImageView;

    .line 6521
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v3, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6522
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v3, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6523
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v3, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6524
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Ldev/colorcc/Panel$MediaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6526
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    new-instance v3, Ldev/colorcc/Panel$MediaCard$3;

    invoke-direct {v3, p0}, Ldev/colorcc/Panel$MediaCard$3;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-virtual {p1, v1, v3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$MediaCard;->playPop:Ldev/colorcc/Motion$Value;

    .line 6530
    new-instance p1, Ldev/colorcc/Panel$MediaCard$4;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$MediaCard$4;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6534
    new-instance p1, Ldev/colorcc/Panel$MediaCard$5;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$MediaCard$5;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6538
    new-instance p1, Ldev/colorcc/Panel$MediaCard$6;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$MediaCard$6;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private control(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 5

    .line 6545
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 6546
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6547
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 6548
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iget-object v2, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    iget-object v3, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iget-object v4, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    invoke-virtual {v0, p1, v2, v3, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 6549
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6551
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->playIcon:Landroid/graphics/drawable/Drawable;

    if-eq p2, p1, :cond_0

    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    :cond_0
    return-object v0
.end method

.method static synthetic lambda$new$5(Landroid/media/session/MediaController$TransportControls;)V
    .locals 0

    .line 6532
    invoke-virtual {p0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    return-void
.end method

.method static synthetic lambda$new$7(Landroid/media/session/MediaController$TransportControls;)V
    .locals 0

    .line 6536
    invoke-virtual {p0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    return-void
.end method

.method private transport(Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/media/session/MediaController$TransportControls;",
            ">;)V"
        }
    .end annotation

    .line 6556
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$MediaCard$11;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$MediaCard$11;-><init>(Ldev/colorcc/Panel$MediaCard;Ljava/util/function/Consumer;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$dev-colorcc-Panel$MediaCard()V
    .locals 0

    .line 6489
    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1600(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Player;

    move-result-object p0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->open()V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V
    .locals 1

    .line 6489
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$MediaCard$7;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$MediaCard$7;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$10$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V
    .locals 0

    .line 6538
    new-instance p1, Ldev/colorcc/Panel$MediaCard$9;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$MediaCard$9;-><init>(Ldev/colorcc/Panel$MediaCard;)V

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$MediaCard;->transport(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V
    .locals 2

    .line 6504
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$200(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Sheet;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p1, p0}, Ldev/colorcc/Panel$Sheet;->openOutput(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$3$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V
    .locals 2

    .line 6504
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$MediaCard$10;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$MediaCard$10;-><init>(Ldev/colorcc/Panel$MediaCard;Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$4$dev-colorcc-Panel$MediaCard(FF)V
    .locals 1

    .line 6527
    iget-object p2, p0, Ldev/colorcc/Panel$MediaCard;->play:Landroid/widget/ImageView;

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 6528
    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard;->play:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleY(F)V

    return-void
.end method

.method synthetic lambda$new$6$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V
    .locals 1

    .line 6531
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$11000(Ldev/colorcc/Panel;I)V

    .line 6532
    new-instance p1, Ldev/colorcc/Panel$MediaCard$12;

    invoke-direct {p1}, Ldev/colorcc/Panel$MediaCard$12;-><init>()V

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$MediaCard;->transport(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$8$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V
    .locals 1

    .line 6535
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$11000(Ldev/colorcc/Panel;I)V

    .line 6536
    new-instance p1, Ldev/colorcc/Panel$MediaCard$8;

    invoke-direct {p1}, Ldev/colorcc/Panel$MediaCard$8;-><init>()V

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$MediaCard;->transport(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$9$dev-colorcc-Panel$MediaCard(Landroid/media/session/MediaController$TransportControls;)V
    .locals 0

    .line 6539
    iget-boolean p0, p0, Ldev/colorcc/Panel$MediaCard;->playing:Z

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    return-void

    .line 6540
    :cond_0
    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->play()V

    return-void
.end method

.method synthetic lambda$transport$11$dev-colorcc-Panel$MediaCard(Ljava/util/function/Consumer;)V
    .locals 1

    .line 6557
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method render(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/Bitmap;ZZ)V
    .locals 6

    .line 6562
    iget-boolean v0, p0, Ldev/colorcc/Panel$MediaCard;->playing:Z

    if-eq p4, v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->playPop:Ldev/colorcc/Motion$Value;

    const/high16 v1, 0x41100000    # 9.0f

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->kick(F)V

    .line 6563
    :cond_0
    iput-boolean p4, p0, Ldev/colorcc/Panel$MediaCard;->playing:Z

    .line 6564
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    const-string v2, "not_playing"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p1

    .line 6565
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$MediaCard;->shownTitle:Ljava/lang/CharSequence;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    .line 6566
    iput-object v0, p0, Ldev/colorcc/Panel$MediaCard;->shownTitle:Ljava/lang/CharSequence;

    .line 6567
    iget-object v3, p0, Ldev/colorcc/Panel$MediaCard;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6568
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->title:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const v3, -0x66000001

    if-eqz p1, :cond_2

    move p1, v3

    goto :goto_1

    :cond_2
    const/4 p1, -0x1

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 6569
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->artist:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6570
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->artist:Landroid/widget/TextView;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/16 p2, 0x8

    goto :goto_2

    :cond_3
    move p2, v1

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 6577
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    if-nez p3, :cond_4

    .line 6572
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 6573
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    iget-object p2, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x41200000    # 10.0f

    invoke-static {p2, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    iget-object v4, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iget-object v5, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    invoke-virtual {p1, p2, v0, v4, p3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 6574
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    iget-object p2, p0, Ldev/colorcc/Panel$MediaCard;->noteIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6575
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_3

    .line 6577
    :cond_4
    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 6578
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 6579
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 6580
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 6582
    :goto_3
    iget-object p1, p0, Ldev/colorcc/Panel$MediaCard;->tint:Ldev/colorcc/Panel$ArtTint;

    iget-object p2, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$10600(Ldev/colorcc/Panel;)[I

    move-result-object p2

    invoke-virtual {p1, p2}, Ldev/colorcc/Panel$ArtTint;->show([I)V

    const/4 p1, 0x2

    const/4 p2, 0x1

    if-nez v2, :cond_5

    .line 6583
    invoke-virtual {p0}, Ldev/colorcc/Panel$MediaCard;->isShown()Z

    move-result p3

    if-eqz p3, :cond_5

    .line 6584
    iget-object p3, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    new-array v0, p1, [Landroid/view/View;

    iget-object v2, p0, Ldev/colorcc/Panel$MediaCard;->title:Landroid/widget/TextView;

    aput-object v2, v0, v1

    iget-object v2, p0, Ldev/colorcc/Panel$MediaCard;->artist:Landroid/widget/TextView;

    aput-object v2, v0, p2

    invoke-static {p3, v0}, Ldev/colorcc/Panel;->access$10700(Ldev/colorcc/Panel;[Landroid/view/View;)V

    .line 6585
    iget-object p3, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->art:Landroid/widget/ImageView;

    invoke-static {p3, v0}, Ldev/colorcc/Panel;->access$10800(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 6587
    :cond_5
    iget-object p3, p0, Ldev/colorcc/Panel$MediaCard;->play:Landroid/widget/ImageView;

    if-eqz p4, :cond_6

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->pauseIcon:Landroid/graphics/drawable/Drawable;

    goto :goto_4

    :cond_6
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->playIcon:Landroid/graphics/drawable/Drawable;

    :goto_4
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6588
    iget-object p3, p0, Ldev/colorcc/Panel$MediaCard;->play:Landroid/widget/ImageView;

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->this$0:Ldev/colorcc/Panel;

    if-eqz p4, :cond_7

    const-string p4, "pause"

    goto :goto_5

    :cond_7
    const-string p4, "play"

    :goto_5
    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p4, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p3, 0x3

    .line 6589
    new-array p4, p3, [Landroid/view/View;

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->prev:Landroid/widget/ImageView;

    aput-object v0, p4, v1

    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard;->play:Landroid/widget/ImageView;

    aput-object v0, p4, p2

    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard;->next:Landroid/widget/ImageView;

    aput-object p0, p4, p1

    :goto_6
    if-ge v1, p3, :cond_9

    aget-object p0, p4, v1

    .line 6590
    invoke-virtual {p0, p5}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p5, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_8
    const p1, 0x3ecccccd    # 0.4f

    .line 6591
    :goto_7
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_9
    return-void
.end method
