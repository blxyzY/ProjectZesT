.class final Ldev/colorcc/Panel$Player;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Player"
.end annotation


# instance fields
.field private final actions:[Landroid/widget/ImageView;

.field private final art:Landroid/widget/ImageView;

.field private final artist:Landroid/widget/TextView;

.field private final at:[I

.field private final back:Ldev/colorcc/Panel$Rewind;

.field private final badge:Landroid/widget/ImageView;

.field private badgeFor:Ljava/lang/String;

.field private final card:Landroid/widget/LinearLayout;

.field private final cover:Landroid/widget/FrameLayout;

.field private final elapsed:Landroid/widget/TextView;

.field private fromHeight:F

.field private fromScale:F

.field private fromX:F

.field private fromY:F

.field private final ghost:Landroid/widget/ImageView;

.field private grown:F

.field private final loudness:Ldev/colorcc/Panel$SeekLine;

.field private final next:Landroid/widget/ImageView;

.field private final noteIcon:Landroid/graphics/drawable/Drawable;

.field private opened:Z

.field private final pauseIcon:Landroid/graphics/drawable/Drawable;

.field private final play:Landroid/widget/ImageView;

.field private final playIcon:Landroid/graphics/drawable/Drawable;

.field private playing:Z

.field private final prev:Landroid/widget/ImageView;

.field private final seek:Ldev/colorcc/Panel$SeekLine;

.field private sentVolume:I

.field private final shade:Landroid/graphics/drawable/Drawable;

.field private final show:Ldev/colorcc/Motion$Value;

.field private shownTitle:Ljava/lang/CharSequence;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private final tick:Ljava/lang/Runnable;

.field private final tint:Ldev/colorcc/Panel$ArtTint;

.field private final title:Landroid/widget/TextView;

.field private final total:Landroid/widget/TextView;

.field private volumeSteps:I


# direct methods
.method public static synthetic $r8$lambda$0v3hQjDhaBZMlLxvmlAhQExxf3o(Ldev/colorcc/Panel$Player;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->showProgress()V

    return-void
.end method

.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 26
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 6743
    iput-object v1, v0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    .line 6744
    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, -0x1

    .line 6713
    iput v3, v0, Ldev/colorcc/Panel$Player;->sentVolume:I

    .line 6718
    new-instance v4, Ldev/colorcc/Panel$ArtTint;

    const/high16 v5, 0x42080000    # 34.0f

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x1

    invoke-direct {v4, v1, v6, v7}, Ldev/colorcc/Panel$ArtTint;-><init>(Ldev/colorcc/Panel;FZ)V

    iput-object v4, v0, Ldev/colorcc/Panel$Player;->tint:Ldev/colorcc/Panel$ArtTint;

    .line 6719
    const-string v6, "M8,5v14l11,-7z"

    invoke-static {v6}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iput-object v6, v0, Ldev/colorcc/Panel$Player;->playIcon:Landroid/graphics/drawable/Drawable;

    .line 6720
    const-string v6, "M6,19h4V5H6v14zM14,5v14h4V5h-4z"

    invoke-static {v6}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iput-object v6, v0, Ldev/colorcc/Panel$Player;->pauseIcon:Landroid/graphics/drawable/Drawable;

    .line 6721
    const-string v6, "M12,3v10.55c-0.59,-0.34 -1.27,-0.55 -2,-0.55 -2.21,0 -4,1.79 -4,4s1.79,4 4,4 4,-1.79 4,-4V7h4V3h-6z"

    invoke-static {v6}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iput-object v6, v0, Ldev/colorcc/Panel$Player;->noteIcon:Landroid/graphics/drawable/Drawable;

    .line 6722
    invoke-static {}, Ldev/colorcc/Panel;->access$5700()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iput-object v6, v0, Ldev/colorcc/Panel$Player;->shade:Landroid/graphics/drawable/Drawable;

    .line 6725
    new-instance v8, Ldev/colorcc/Panel$Player$5;

    invoke-direct {v8, v0}, Ldev/colorcc/Panel$Player$5;-><init>(Ldev/colorcc/Panel$Player;)V

    iput-object v8, v0, Ldev/colorcc/Panel$Player;->tick:Ljava/lang/Runnable;

    const/4 v8, 0x2

    .line 6726
    new-array v9, v8, [I

    iput-object v9, v0, Ldev/colorcc/Panel$Player;->at:[I

    const/high16 v9, 0x3f800000    # 1.0f

    .line 6732
    iput v9, v0, Ldev/colorcc/Panel$Player;->fromScale:F

    .line 6735
    iput v9, v0, Ldev/colorcc/Panel$Player;->grown:F

    .line 6741
    new-array v10, v8, [Landroid/widget/ImageView;

    iput-object v10, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    const/4 v10, 0x4

    .line 6746
    invoke-virtual {v0, v10}, Ldev/colorcc/Panel$Player;->setVisibility(I)V

    .line 6747
    invoke-virtual {v0, v6}, Ldev/colorcc/Panel$Player;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6749
    new-instance v6, Ldev/colorcc/Panel$Player$8;

    invoke-direct {v6, v0}, Ldev/colorcc/Panel$Player$8;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v0, v6}, Ldev/colorcc/Panel$Player;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6750
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    .line 6751
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 6752
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/4 v11, 0x0

    .line 6753
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 6754
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 6756
    new-instance v12, Ldev/colorcc/Glass;

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    int-to-float v13, v5

    const/high16 v16, 0x3f000000    # 0.5f

    const/high16 v17, 0x3f000000    # 0.5f

    const v14, 0x1affffff

    const v15, 0x1affffff

    invoke-direct/range {v12 .. v17}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    .line 6757
    invoke-virtual {v12, v4}, Ldev/colorcc/Glass;->setUnderlay(Landroid/graphics/drawable/Drawable;)V

    .line 6758
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6760
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 6761
    new-instance v4, Ldev/colorcc/Panel$Player$1;

    invoke-direct {v4, v0, v1}, Ldev/colorcc/Panel$Player$1;-><init>(Ldev/colorcc/Panel$Player;Ldev/colorcc/Panel;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 6771
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Ldev/colorcc/Panel$Player;->cover:Landroid/widget/FrameLayout;

    .line 6772
    new-instance v5, Ldev/colorcc/Panel$FadingImage;

    invoke-direct {v5, v2}, Ldev/colorcc/Panel$FadingImage;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    .line 6773
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6774
    new-instance v5, Ldev/colorcc/Panel$FadingImage;

    invoke-direct {v5, v2}, Ldev/colorcc/Panel$FadingImage;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    .line 6775
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 6776
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, 0x41b00000    # 22.0f

    .line 6777
    invoke-static {v1, v2, v5, v3, v7}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Ldev/colorcc/Panel$Player;->title:Landroid/widget/TextView;

    .line 6778
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 6779
    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v13, 0x40c00000    # 6.0f

    .line 6781
    invoke-static {v1, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    int-to-float v14, v14

    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v10, 0x59000000

    invoke-virtual {v12, v14, v11, v15, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/high16 v10, 0x41700000    # 15.0f

    const v14, -0x26000001

    .line 6782
    invoke-static {v1, v2, v10, v14, v7}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Ldev/colorcc/Panel$Player;->artist:Landroid/widget/TextView;

    .line 6783
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 6784
    invoke-static {v1, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    int-to-float v14, v14

    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v13, 0x4d000000    # 1.34217728E8f

    invoke-virtual {v10, v14, v11, v15, v13}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 6785
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 6786
    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41a00000    # 20.0f

    .line 6787
    invoke-static {v1, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-static {v1, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    const/high16 v13, 0x40800000    # 4.0f

    invoke-static {v1, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    const/4 v13, 0x0

    invoke-virtual {v11, v14, v13, v15, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 6788
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v8, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6789
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6790
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x50

    invoke-direct {v8, v3, v14, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v11, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6792
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Ldev/colorcc/Panel$Player;->badge:Landroid/widget/ImageView;

    .line 6793
    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 6794
    new-instance v10, Ldev/colorcc/Panel$Player$2;

    invoke-direct {v10, v0, v1}, Ldev/colorcc/Panel$Player$2;-><init>(Ldev/colorcc/Panel$Player;Ldev/colorcc/Panel;)V

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 6799
    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 6800
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    const v15, 0x800035

    invoke-direct {v10, v12, v11, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v11, 0x41800000    # 16.0f

    .line 6801
    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    iput v12, v10, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 6802
    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    iput v12, v10, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 6803
    invoke-virtual {v4, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6806
    new-instance v8, Ldev/colorcc/Panel$Player$3;

    invoke-direct {v8, v0, v1}, Ldev/colorcc/Panel$Player$3;-><init>(Ldev/colorcc/Panel$Player;Ldev/colorcc/Panel;)V

    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 6811
    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 6813
    const-string v8, "open_app"

    new-array v10, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v8, v10}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6814
    new-instance v8, Ldev/colorcc/Panel$Player$9;

    invoke-direct {v8, v0}, Ldev/colorcc/Panel$Player$9;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6815
    new-instance v8, Ldev/colorcc/Panel$Player$10;

    invoke-direct {v8, v0}, Ldev/colorcc/Panel$Player$10;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 6821
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v10, 0x41c00000    # 24.0f

    .line 6822
    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 6823
    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    const v12, 0x4dffffff    # 5.3687088E8f

    invoke-virtual {v8, v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 6824
    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 6825
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x43600000    # 224.0f

    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    invoke-direct {v8, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v10, 0x41600000    # 14.0f

    .line 6826
    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 6827
    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6829
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 6830
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 6832
    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    invoke-virtual {v4, v6, v8, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v5, 0x41300000    # 11.0f

    const v6, -0x66000001

    .line 6833
    invoke-static {v1, v2, v5, v6, v7}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Ldev/colorcc/Panel$Player;->elapsed:Landroid/widget/TextView;

    .line 6834
    invoke-static {v1, v2, v5, v6, v7}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Ldev/colorcc/Panel$Player;->total:Landroid/widget/TextView;

    .line 6835
    new-instance v12, Ldev/colorcc/Panel$SeekLine;

    invoke-direct {v12, v1, v2}, Ldev/colorcc/Panel$SeekLine;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V

    iput-object v12, v0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    .line 6837
    iput-boolean v7, v12, Ldev/colorcc/Panel$SeekLine;->glow:Z

    .line 6838
    new-instance v15, Ldev/colorcc/Panel$Player$11;

    invoke-direct {v15, v0}, Ldev/colorcc/Panel$Player$11;-><init>(Ldev/colorcc/Panel$Player;)V

    iput-object v15, v12, Ldev/colorcc/Panel$SeekLine;->listener:Ldev/colorcc/Slider$Listener;

    .line 6844
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v18, v6

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-static {v1, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-direct {v15, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v6, 0x800005

    .line 6845
    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 6846
    invoke-static {v2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 6847
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6848
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6849
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6851
    const-string v6, "M6,6h2v12H6zM9.5,12l8.5,6V6z"

    invoke-static {v6}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const-string v8, "previous"

    new-array v10, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v8, v10}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-direct {v0, v2, v6, v8, v12}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v6

    iput-object v6, v0, Ldev/colorcc/Panel$Player;->prev:Landroid/widget/ImageView;

    .line 6852
    const-string v8, "M6,18l8.5,-6L6,6v12zM16,6v12h2V6z"

    invoke-static {v8}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const-string v12, "next"

    new-array v15, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v12, v15}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    invoke-direct {v0, v2, v8, v12, v15}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v0, Ldev/colorcc/Panel$Player;->next:Landroid/widget/ImageView;

    const/4 v12, 0x2

    .line 6855
    new-array v15, v12, [Landroid/widget/ImageView;

    aput-object v6, v15, v13

    aput-object v8, v15, v7

    move v6, v13

    :goto_0
    const/high16 v8, 0x40000000    # 2.0f

    if-ge v6, v12, :cond_0

    aget-object v12, v15, v6

    move/from16 v19, v7

    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-virtual {v12, v7, v11, v8, v14}, Landroid/widget/ImageView;->setPadding(IIII)V

    add-int/lit8 v6, v6, 0x1

    move/from16 v7, v19

    const/high16 v11, 0x41800000    # 16.0f

    const/4 v12, 0x2

    const/4 v14, -0x2

    goto :goto_0

    :cond_0
    move/from16 v19, v7

    .line 6856
    iget-object v5, v0, Ldev/colorcc/Panel$Player;->playIcon:Landroid/graphics/drawable/Drawable;

    const-string v6, "play"

    new-array v7, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v6, v7}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-direct {v0, v2, v5, v6, v11}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v5

    iput-object v5, v0, Ldev/colorcc/Panel$Player;->play:Landroid/widget/ImageView;

    .line 6858
    new-instance v20, Ldev/colorcc/Glass;

    const/high16 v24, 0x3f000000    # 0.5f

    const/high16 v25, 0x3f000000    # 0.5f

    const/high16 v21, -0x40800000    # -1.0f

    const v22, 0x22ffffff

    const v23, 0x22ffffff

    invoke-direct/range {v20 .. v25}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    move-object/from16 v6, v20

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v5, v13

    .line 6860
    :goto_1
    iget-object v6, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    array-length v11, v6

    const/4 v12, 0x0

    if-ge v5, v11, :cond_1

    const/high16 v11, 0x41500000    # 13.0f

    .line 6861
    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-direct {v0, v2, v12, v12, v11}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v11

    aput-object v11, v6, v5

    .line 6862
    iget-object v6, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v6, v6, v5

    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    invoke-virtual {v6, v11, v12, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 6863
    iget-object v6, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v6, v6, v5

    const v11, -0x19000001

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 6864
    iget-object v6, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v6, v6, v5

    const/4 v11, 0x4

    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6865
    iget-object v6, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v6, v6, v5

    invoke-static {v1, v6}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 6867
    :cond_1
    iget-object v5, v0, Ldev/colorcc/Panel$Player;->prev:Landroid/widget/ImageView;

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 6868
    iget-object v5, v0, Ldev/colorcc/Panel$Player;->next:Landroid/widget/ImageView;

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 6869
    iget-object v5, v0, Ldev/colorcc/Panel$Player;->play:Landroid/widget/ImageView;

    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 6870
    invoke-static {v2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x10

    .line 6871
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 6872
    iget-object v8, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v8, v8, v13

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42400000    # 48.0f

    invoke-static {v1, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-direct {v11, v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6873
    iget-object v8, v0, Ldev/colorcc/Panel$Player;->prev:Landroid/widget/ImageView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42500000    # 52.0f

    invoke-static {v1, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-direct {v11, v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6874
    iget-object v8, v0, Ldev/colorcc/Panel$Player;->play:Landroid/widget/ImageView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42780000    # 62.0f

    invoke-static {v1, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    const/high16 v15, 0x42780000    # 62.0f

    invoke-static {v1, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    invoke-direct {v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6875
    iget-object v8, v0, Ldev/colorcc/Panel$Player;->next:Landroid/widget/ImageView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42500000    # 52.0f

    invoke-static {v1, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-direct {v11, v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6876
    iget-object v8, v0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v8, v8, v19

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42400000    # 48.0f

    invoke-static {v1, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-direct {v11, v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6877
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42840000    # 66.0f

    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-direct {v8, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 6878
    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 6879
    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6882
    invoke-static {v2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 6883
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 6884
    const-string v8, "M2,9v6h4l5,5V4L6,9H2z"

    invoke-static {v8}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-direct {v0, v2, v8, v12, v13}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v8

    .line 6885
    invoke-static/range {v18 .. v18}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 6886
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-static {v1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v11, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6887
    new-instance v7, Ldev/colorcc/Panel$SeekLine;

    invoke-direct {v7, v1, v2}, Ldev/colorcc/Panel$SeekLine;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V

    iput-object v7, v0, Ldev/colorcc/Panel$Player;->loudness:Ldev/colorcc/Panel$SeekLine;

    .line 6888
    const-string v8, "media_volume"

    new-array v11, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v8, v11}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ldev/colorcc/Panel$SeekLine;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6889
    new-instance v8, Ldev/colorcc/Panel$Player$12;

    invoke-direct {v8, v0}, Ldev/colorcc/Panel$Player$12;-><init>(Ldev/colorcc/Panel$Player;)V

    iput-object v8, v7, Ldev/colorcc/Panel$SeekLine;->listener:Ldev/colorcc/Slider$Listener;

    .line 6890
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-static {v1, v11}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-direct {v8, v13, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 6891
    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 6892
    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 6893
    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6894
    invoke-static {}, Ldev/colorcc/Icons;->speaker()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    const/16 v8, 0x2710

    .line 6895
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 6896
    invoke-direct {v0, v2, v7, v12, v13}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v7

    .line 6897
    invoke-static/range {v18 .. v18}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 6898
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-direct {v8, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6899
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40800000    # 4.0f

    .line 6900
    invoke-static {v1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 6902
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 6903
    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6906
    invoke-static {v2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 6907
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 6908
    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-virtual {v5, v6, v13, v7, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 6909
    new-instance v20, Ldev/colorcc/Glass;

    const/high16 v24, 0x3f000000    # 0.5f

    const/high16 v25, 0x3f000000    # 0.5f

    const/high16 v21, -0x40800000    # -1.0f

    const v22, 0x22ffffff

    const v23, 0x22ffffff

    invoke-direct/range {v20 .. v25}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    move-object/from16 v6, v20

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6910
    const-string v6, "M21,3H3C1.9,3 1,3.9 1,5v3h2V5h18v14h-7v2h7c1.1,0 2,-0.9 2,-2V5C23,3.9 22.1,3 21,3zM1,18v3h3C4,19.34 2.66,18 1,18zM1,14v2c2.76,0 5,2.24 5,5h2C8,17.13 4.87,14 1,14zM1,10v2c4.97,0 9,4.03 9,9h2C12,14.92 7.07,10 1,10z"

    invoke-static {v6}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-direct {v0, v2, v6, v12, v13}, Ldev/colorcc/Panel$Player;->button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v6

    .line 6911
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 6912
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-static {v1, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41500000    # 13.0f

    move/from16 v7, v19

    .line 6913
    invoke-static {v1, v2, v6, v3, v7}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    .line 6914
    const-string v6, "media_output"

    new-array v7, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v6, v7}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6915
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 6916
    invoke-static {v1, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 6917
    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6918
    const-string v2, "media_output"

    new-array v6, v13, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6919
    new-instance v2, Ldev/colorcc/Panel$Player$13;

    invoke-direct {v2, v0}, Ldev/colorcc/Panel$Player$13;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6920
    invoke-static {v1, v5}, Ldev/colorcc/Panel;->access$10500(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 6921
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v1, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    const/4 v8, -0x2

    invoke-direct {v2, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x1

    .line 6922
    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 6923
    invoke-static {v1, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 6924
    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6925
    iget-object v2, v0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6926
    iget-object v2, v0, Ldev/colorcc/Panel$Player;->prev:Landroid/widget/ImageView;

    new-instance v3, Ldev/colorcc/Panel$Player$14;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Player$14;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6930
    iget-object v2, v0, Ldev/colorcc/Panel$Player;->next:Landroid/widget/ImageView;

    new-instance v3, Ldev/colorcc/Panel$Player$15;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Player$15;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6934
    iget-object v2, v0, Ldev/colorcc/Panel$Player;->play:Landroid/widget/ImageView;

    new-instance v3, Ldev/colorcc/Panel$Player$16;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Player$16;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6940
    iget-object v2, v0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x436c0000    # 236.0f

    invoke-static {v1, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    const/16 v5, 0x11

    const/4 v8, -0x2

    invoke-direct {v3, v4, v8, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Ldev/colorcc/Panel$Player;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6942
    invoke-static {v1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v2

    sget-object v3, Ldev/colorcc/Logic$Spring;->MENU:[F

    new-instance v4, Ldev/colorcc/Panel$Player$6;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Player$6;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-virtual {v2, v3, v4}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Player;->show:Ldev/colorcc/Motion$Value;

    .line 6943
    new-instance v3, Ldev/colorcc/Panel$Rewind;

    new-instance v4, Ldev/colorcc/Panel$Player$7;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Player$7;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-direct {v3, v1, v2, v4}, Ldev/colorcc/Panel$Rewind;-><init>(Ldev/colorcc/Panel;Ldev/colorcc/Motion$Value;Ldev/colorcc/Motion$Listener;)V

    iput-object v3, v0, Ldev/colorcc/Panel$Player;->back:Ldev/colorcc/Panel$Rewind;

    return-void
.end method

.method static synthetic access$11200(Ldev/colorcc/Panel$Player;)F
    .locals 0

    .line 6700
    iget p0, p0, Ldev/colorcc/Panel$Player;->fromScale:F

    return p0
.end method

.method static synthetic access$11300(Ldev/colorcc/Panel$Player;)F
    .locals 0

    .line 6700
    iget p0, p0, Ldev/colorcc/Panel$Player;->grown:F

    return p0
.end method

.method static synthetic access$11400(Ldev/colorcc/Panel$Player;)F
    .locals 0

    .line 6700
    iget p0, p0, Ldev/colorcc/Panel$Player;->fromHeight:F

    return p0
.end method

.method static synthetic access$4400(Ldev/colorcc/Panel$Player;)Z
    .locals 0

    .line 6700
    iget-boolean p0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    return p0
.end method

.method private applyShow(FF)V
    .locals 4

    .line 7021
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    iput v0, p0, Ldev/colorcc/Panel$Player;->grown:F

    .line 7023
    iget v0, p0, Ldev/colorcc/Panel$Player;->fromScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, v1, v0

    mul-float/2addr v2, p1

    add-float/2addr v0, v2

    .line 7024
    iget-object v2, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 7025
    iget-object v2, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 7026
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    iget v2, p0, Ldev/colorcc/Panel$Player;->fromX:F

    sub-float/2addr v1, p1

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 7027
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    iget v2, p0, Ldev/colorcc/Panel$Player;->fromY:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 7028
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->invalidateOutline()V

    const v0, 0x3d4ccccd    # 0.05f

    sub-float v0, p1, v0

    const v1, 0x3ee66666    # 0.45f

    div-float/2addr v0, v1

    .line 7032
    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    .line 7033
    iget-object v1, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 7034
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object v0

    const v1, 0x3f19999a    # 0.6f

    cmpg-float v1, p1, v1

    const/4 v2, 0x4

    if-gez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ldev/colorcc/Panel$MediaCard;->setVisibility(I)V

    .line 7035
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->shade:Landroid/graphics/drawable/Drawable;

    const/high16 v1, 0x437f0000    # 255.0f

    iget v3, p0, Ldev/colorcc/Panel$Player;->grown:F

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 7036
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget v1, p0, Ldev/colorcc/Panel$Player;->grown:F

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$11602(Ldev/colorcc/Panel;F)F

    .line 7037
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$7000(Ldev/colorcc/Panel;)V

    .line 7038
    iget-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    if-nez p2, :cond_1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    invoke-virtual {p0, v2}, Ldev/colorcc/Panel$Player;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private button(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)Landroid/widget/ImageView;
    .locals 0

    .line 6947
    new-instance p0, Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 6948
    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6949
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 6950
    invoke-virtual {p0, p4, p4, p4, p4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 6951
    invoke-virtual {p0, p3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method private duration()J
    .locals 2

    .line 7151
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    const-wide/16 v0, 0x0

    return-wide v0

    .line 7152
    :cond_1
    const-string v0, "android.media.metadata.DURATION"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic lambda$new$12(Landroid/media/session/MediaController$TransportControls;)V
    .locals 0

    .line 6928
    invoke-virtual {p0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    return-void
.end method

.method static synthetic lambda$new$14(Landroid/media/session/MediaController$TransportControls;)V
    .locals 0

    .line 6932
    invoke-virtual {p0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    return-void
.end method

.method static synthetic lambda$new$2(Ldev/colorcc/Panel;)V
    .locals 0

    .line 6814
    invoke-static {p0}, Ldev/colorcc/Panel;->access$11900(Ldev/colorcc/Panel;)V

    return-void
.end method

.method static synthetic lambda$new$5(FJLandroid/media/session/MediaController$TransportControls;)V
    .locals 0

    long-to-float p1, p1

    mul-float/2addr p0, p1

    float-to-long p0, p0

    .line 6842
    invoke-virtual {p3, p0, p1}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V

    return-void
.end method

.method static synthetic lambda$showActions$20(Landroid/media/session/PlaybackState$CustomAction;Landroid/media/session/MediaController$TransportControls;)V
    .locals 1

    const/4 v0, 0x0

    .line 7114
    invoke-virtual {p1, p0, v0}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Landroid/media/session/PlaybackState$CustomAction;Landroid/os/Bundle;)V

    return-void
.end method

.method private measureFrom()V
    .locals 7

    .line 7002
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 7005
    iput v0, p0, Ldev/colorcc/Panel$Player;->fromY:F

    iput v0, p0, Ldev/colorcc/Panel$Player;->fromX:F

    const v0, 0x3f59999a    # 0.85f

    .line 7006
    iput v0, p0, Ldev/colorcc/Panel$Player;->fromScale:F

    .line 7007
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldev/colorcc/Panel$Player;->fromHeight:F

    return-void

    .line 7010
    :cond_0
    iget-object v1, p0, Ldev/colorcc/Panel$Player;->at:[I

    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Player;->getLocationOnScreen([I)V

    .line 7011
    iget-object v1, p0, Ldev/colorcc/Panel$Player;->at:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->at:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v5, p0, Ldev/colorcc/Panel$Player;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getTop()I

    move-result v5

    add-int/2addr v3, v5

    int-to-float v3, v3

    .line 7012
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object v5

    iget-object v6, p0, Ldev/colorcc/Panel$Player;->at:[I

    invoke-virtual {v5, v6}, Ldev/colorcc/Panel$MediaCard;->getLocationOnScreen([I)V

    .line 7014
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object v5

    invoke-virtual {v5}, Ldev/colorcc/Panel$MediaCard;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object v6

    invoke-virtual {v6}, Ldev/colorcc/Panel$MediaCard;->getScaleX()F

    move-result v6

    mul-float/2addr v5, v6

    iget-object v6, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$11500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Column;

    move-result-object v6

    invoke-virtual {v6}, Ldev/colorcc/Panel$Column;->getScaleX()F

    move-result v6

    mul-float/2addr v5, v6

    int-to-float v0, v0

    div-float/2addr v5, v0

    iput v5, p0, Ldev/colorcc/Panel$Player;->fromScale:F

    .line 7015
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->at:[I

    aget v2, v0, v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    iput v2, p0, Ldev/colorcc/Panel$Player;->fromX:F

    .line 7016
    aget v0, v0, v4

    int-to-float v0, v0

    sub-float/2addr v0, v3

    iput v0, p0, Ldev/colorcc/Panel$Player;->fromY:F

    .line 7017
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Panel$MediaCard;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object v1

    invoke-virtual {v1}, Ldev/colorcc/Panel$MediaCard;->getScaleY()F

    move-result v1

    mul-float/2addr v0, v1

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$11500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Column;

    move-result-object v1

    invoke-virtual {v1}, Ldev/colorcc/Panel$Column;->getScaleY()F

    move-result v1

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/colorcc/Panel$Player;->fromScale:F

    div-float/2addr v0, v1

    iput v0, p0, Ldev/colorcc/Panel$Player;->fromHeight:F

    return-void
.end method

.method private setVolume(F)V
    .locals 1

    .line 7142
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v0, p0, Ldev/colorcc/Panel$Player;->volumeSteps:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    mul-float/2addr p1, v0

    .line 7143
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 7145
    iget v0, p0, Ldev/colorcc/Panel$Player;->sentVolume:I

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 7146
    :cond_1
    iput p1, p0, Ldev/colorcc/Panel$Player;->sentVolume:I

    .line 7147
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/media/session/MediaController;->setVolumeTo(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method private showActions()V
    .locals 9

    .line 7094
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    .line 7095
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v0

    :goto_1
    const/4 v2, 0x0

    .line 7098
    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-object v3, v1

    :goto_2
    move v4, v2

    .line 7102
    :goto_3
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    array-length v5, v5

    if-ge v4, v5, :cond_6

    .line 7103
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/media/session/PlaybackState$CustomAction;

    goto :goto_4

    :cond_2
    move-object v5, v1

    :goto_4
    if-eqz v5, :cond_3

    if-eqz v3, :cond_3

    .line 7106
    :try_start_1
    invoke-virtual {v5}, Landroid/media/session/PlaybackState$CustomAction;->getIcon()I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    :cond_3
    move-object v6, v1

    .line 7110
    :goto_5
    iget-object v7, p0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v7, v7, v4

    if-nez v6, :cond_4

    const/4 v8, 0x4

    goto :goto_6

    :cond_4
    move v8, v2

    :goto_6
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    if-nez v6, :cond_5

    goto :goto_7

    .line 7112
    :cond_5
    iget-object v7, p0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v7, v7, v4

    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7113
    iget-object v6, p0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v6, v6, v4

    invoke-virtual {v5}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 7114
    iget-object v6, p0, Ldev/colorcc/Panel$Player;->actions:[Landroid/widget/ImageView;

    aget-object v6, v6, v4

    new-instance v7, Ldev/colorcc/Panel$Player$18;

    invoke-direct {v7, p0, v5}, Ldev/colorcc/Panel$Player$18;-><init>(Ldev/colorcc/Panel$Player;Landroid/media/session/PlaybackState$CustomAction;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method private showBadge()V
    .locals 3

    .line 7119
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_2

    .line 7120
    iget-object v1, p0, Ldev/colorcc/Panel$Player;->badgeFor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 7121
    :cond_1
    iput-object v0, p0, Ldev/colorcc/Panel$Player;->badgeFor:Ljava/lang/String;

    .line 7123
    :try_start_0
    iget-object v1, p0, Ldev/colorcc/Panel$Player;->badge:Landroid/widget/ImageView;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7124
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->badge:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 7126
    :catchall_0
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->badge:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method private showProgress()V
    .locals 11

    .line 7157
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7158
    iget-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 7159
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    .line 7160
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->duration()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_1

    .line 7163
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v5

    .line 7164
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v7

    const/4 v8, 0x3

    if-ne v7, v8, :cond_2

    .line 7165
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    long-to-float v7, v7

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v0

    mul-float/2addr v7, v0

    float-to-long v7, v7

    add-long/2addr v5, v7

    goto :goto_0

    :cond_1
    move-wide v5, v3

    :cond_2
    :goto_0
    cmp-long v0, v1, v3

    if-lez v0, :cond_3

    .line 7168
    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    goto :goto_1

    :cond_3
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 7169
    :goto_1
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    if-lez v0, :cond_4

    const/4 v6, 0x1

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v5, v6}, Ldev/colorcc/Panel$SeekLine;->setEnabled(Z)V

    .line 7170
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    iget-boolean v5, v5, Ldev/colorcc/Panel$SeekLine;->dragging:Z

    if-nez v5, :cond_6

    .line 7171
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    if-lez v0, :cond_5

    long-to-float v6, v3

    long-to-float v7, v1

    div-float/2addr v6, v7

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    :goto_3
    invoke-virtual {v5, v6}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    .line 7172
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->elapsed:Landroid/widget/TextView;

    invoke-static {v3, v4}, Ldev/colorcc/Logic;->clock(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7174
    :cond_6
    iget-object v5, p0, Ldev/colorcc/Panel$Player;->total:Landroid/widget/TextView;

    if-lez v0, :cond_7

    invoke-static {v1, v2}, Ldev/colorcc/Logic;->clock(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_7
    const-string v0, ""

    :goto_4
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7175
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3, v4}, Ldev/colorcc/Logic;->clock(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " of "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1, v2}, Ldev/colorcc/Logic;->clock(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/colorcc/Panel$SeekLine;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 7176
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Player;->tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_8
    :goto_5
    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 6992
    iget-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 6993
    iput-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    .line 6994
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6995
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->measureFrom()V

    .line 6997
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->back:Ldev/colorcc/Panel$Rewind;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Rewind;->start()V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 6957
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6958
    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 6960
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Player()V
    .locals 2

    .line 6725
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Player$23;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Player$23;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 0

    .line 6749
    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->close()V

    return-void
.end method

.method synthetic lambda$new$10$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 2

    .line 6919
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$200(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Sheet;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p1, p0}, Ldev/colorcc/Panel$Sheet;->openOutput(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$11$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 2

    .line 6919
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Player$24;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$Player$24;-><init>(Ldev/colorcc/Panel$Player;Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$13$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 1

    .line 6927
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$11000(Ldev/colorcc/Panel;I)V

    .line 6928
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$Player$19;

    invoke-direct {p1}, Ldev/colorcc/Panel$Player$19;-><init>()V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$11800(Ldev/colorcc/Panel;Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$15$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 1

    .line 6931
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$11000(Ldev/colorcc/Panel;I)V

    .line 6932
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$Player$0;

    invoke-direct {p1}, Ldev/colorcc/Panel$Player$0;-><init>()V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$11800(Ldev/colorcc/Panel;Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$16$dev-colorcc-Panel$Player(Landroid/media/session/MediaController$TransportControls;)V
    .locals 0

    .line 6935
    iget-boolean p0, p0, Ldev/colorcc/Panel$Player;->playing:Z

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    return-void

    .line 6936
    :cond_0
    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->play()V

    return-void
.end method

.method synthetic lambda$new$17$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 1

    .line 6934
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Player$17;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Player$17;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$11800(Ldev/colorcc/Panel;Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$18$dev-colorcc-Panel$Player(FF)V
    .locals 0

    .line 6942
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Player;->applyShow(FF)V

    return-void
.end method

.method synthetic lambda$new$19$dev-colorcc-Panel$Player(FF)V
    .locals 0

    .line 6943
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Player;->applyShow(FF)V

    return-void
.end method

.method synthetic lambda$new$3$dev-colorcc-Panel$Player(Landroid/view/View;)V
    .locals 0

    .line 6814
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$Player$26;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$Player$26;-><init>(Ldev/colorcc/Panel;)V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$4$dev-colorcc-Panel$Player(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 6816
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-nez p2, :cond_0

    .line 6817
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const p2, 0x3f7851ec    # 0.97f

    sget-object v0, Ldev/colorcc/Logic$Spring;->PRESS_IN:[F

    invoke-static {p0, p1, p2, v0}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    .line 6818
    :cond_1
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 p2, 0x3f800000    # 1.0f

    sget-object v0, Ldev/colorcc/Logic$Spring;->PRESS_OUT:[F

    invoke-static {p0, p1, p2, v0}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method synthetic lambda$new$6$dev-colorcc-Panel$Player(FZ)V
    .locals 5

    .line 6839
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->duration()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    goto :goto_0

    .line 6841
    :cond_0
    iget-object v2, p0, Ldev/colorcc/Panel$Player;->elapsed:Landroid/widget/TextView;

    long-to-float v3, v0

    mul-float/2addr v3, p1

    float-to-long v3, v3

    invoke-static {v3, v4}, Ldev/colorcc/Logic;->clock(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_1

    .line 6842
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance p2, Ldev/colorcc/Panel$Player$22;

    invoke-direct {p2, p1, v0, v1}, Ldev/colorcc/Panel$Player$22;-><init>(FJ)V

    invoke-static {p0, p2}, Ldev/colorcc/Panel;->access$11800(Ldev/colorcc/Panel;Ljava/util/function/Consumer;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$new$7$dev-colorcc-Panel$Player(FZ)V
    .locals 2

    .line 6838
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Player$21;

    invoke-direct {v1, p0, p1, p2}, Ldev/colorcc/Panel$Player$21;-><init>(Ldev/colorcc/Panel$Player;FZ)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$8$dev-colorcc-Panel$Player(F)V
    .locals 0

    .line 6889
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Player;->setVolume(F)V

    return-void
.end method

.method synthetic lambda$new$9$dev-colorcc-Panel$Player(FZ)V
    .locals 1

    .line 6889
    iget-object p2, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Player$25;

    invoke-direct {v0, p0, p1}, Ldev/colorcc/Panel$Player$25;-><init>(Ldev/colorcc/Panel$Player;F)V

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showActions$21$dev-colorcc-Panel$Player(Landroid/media/session/PlaybackState$CustomAction;Landroid/view/View;)V
    .locals 0

    .line 7114
    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    new-instance p2, Ldev/colorcc/Panel$Player$20;

    invoke-direct {p2, p1}, Ldev/colorcc/Panel$Player$20;-><init>(Landroid/media/session/PlaybackState$CustomAction;)V

    invoke-static {p0, p2}, Ldev/colorcc/Panel;->access$11800(Ldev/colorcc/Panel;Ljava/util/function/Consumer;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 6965
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 6966
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x42dc0000    # 110.0f

    invoke-static {p1, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iget-object p3, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 p4, 0x43600000    # 224.0f

    invoke-static {p3, p4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    iget-object p4, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {p4, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p4

    sub-int/2addr p2, p4

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 6967
    iget-object p2, p0, Ldev/colorcc/Panel$Player;->cover:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne p2, p1, :cond_0

    return-void

    .line 6968
    :cond_0
    iget-object p2, p0, Ldev/colorcc/Panel$Player;->cover:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 6969
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->cover:Landroid/widget/FrameLayout;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Ldev/colorcc/Panel$Player$4;

    invoke-direct {p2, p1}, Ldev/colorcc/Panel$Player$4;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$Player;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method open()V
    .locals 2

    .line 6974
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 6975
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$200(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Sheet;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Panel$Sheet;->close()V

    const/4 v0, 0x1

    .line 6976
    iput-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    const/4 v0, 0x0

    .line 6978
    iput-object v0, p0, Ldev/colorcc/Panel$Player;->shownTitle:Ljava/lang/CharSequence;

    .line 6979
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 6980
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1500(Ldev/colorcc/Panel;)V

    .line 6981
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->back:Ldev/colorcc/Panel$Rewind;

    invoke-virtual {v0}, Ldev/colorcc/Panel$Rewind;->stop()V

    .line 6982
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->measureFrom()V

    .line 6984
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0}, Ldev/colorcc/Motion$Value;->value()F

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1}, Ldev/colorcc/Motion$Value;->velocity()F

    move-result v1

    invoke-direct {p0, v0, v1}, Ldev/colorcc/Panel$Player;->applyShow(FF)V

    const/4 v0, 0x0

    .line 6985
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Player;->setVisibility(I)V

    .line 6986
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->show:Ldev/colorcc/Motion$Value;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 6987
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6988
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Player;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method readVolume()V
    .locals 2

    .line 7133
    iget-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldev/colorcc/Panel$Player;->loudness:Ldev/colorcc/Panel$SeekLine;

    iget-boolean v0, v0, Ldev/colorcc/Panel$SeekLine;->dragging:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 7134
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$10900(Ldev/colorcc/Panel;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackInfo()Landroid/media/session/MediaController$PlaybackInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 7135
    invoke-virtual {v0}, Landroid/media/session/MediaController$PlaybackInfo;->getMaxVolume()I

    move-result v1

    if-gtz v1, :cond_1

    goto :goto_0

    .line 7136
    :cond_1
    invoke-virtual {v0}, Landroid/media/session/MediaController$PlaybackInfo;->getMaxVolume()I

    move-result v1

    iput v1, p0, Ldev/colorcc/Panel$Player;->volumeSteps:I

    .line 7137
    invoke-virtual {v0}, Landroid/media/session/MediaController$PlaybackInfo;->getCurrentVolume()I

    move-result v0

    iput v0, p0, Ldev/colorcc/Panel$Player;->sentVolume:I

    .line 7138
    iget-object v1, p0, Ldev/colorcc/Panel$Player;->loudness:Ldev/colorcc/Panel$SeekLine;

    int-to-float v0, v0

    iget p0, p0, Ldev/colorcc/Panel$Player;->volumeSteps:I

    int-to-float p0, p0

    div-float/2addr v0, p0

    invoke-virtual {v1, v0}, Ldev/colorcc/Panel$SeekLine;->set(F)V

    :cond_2
    :goto_0
    return-void
.end method

.method render(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/Bitmap;Z)V
    .locals 7

    .line 7042
    iget-boolean v0, p0, Ldev/colorcc/Panel$Player;->opened:Z

    if-nez v0, :cond_0

    return-void

    .line 7043
    :cond_0
    iput-boolean p4, p0, Ldev/colorcc/Panel$Player;->playing:Z

    .line 7044
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->title:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const-string v3, "not_playing"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7045
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->artist:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7046
    iget-object v0, p0, Ldev/colorcc/Panel$Player;->artist:Landroid/widget/TextView;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/16 p2, 0x8

    goto :goto_1

    :cond_2
    move p2, v2

    :goto_1
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7048
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p1, ""

    .line 7049
    :cond_3
    iget-object p2, p0, Ldev/colorcc/Panel$Player;->shownTitle:Ljava/lang/CharSequence;

    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_4

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    iget-object p2, p0, Ldev/colorcc/Panel$Player;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {p2}, Ldev/colorcc/Motion$Value;->value()F

    move-result p2

    cmpl-float p2, p2, v1

    if-ltz p2, :cond_4

    move p2, v0

    goto :goto_2

    :cond_4
    move p2, v2

    .line 7050
    :goto_2
    iput-object p1, p0, Ldev/colorcc/Panel$Player;->shownTitle:Ljava/lang/CharSequence;

    if-eqz p2, :cond_5

    .line 7051
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 7052
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7053
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v3

    iget-object v4, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v4

    iget-object v5, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v5

    iget-object v6, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v6

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 7054
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getImageTintList()Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 7055
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7056
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    sget-object v5, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p1, v3, v4, v5}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    invoke-virtual {p1, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 7057
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    sget-object v5, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p1, v3, v4, v5}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 7058
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    sget-object v4, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v5, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p1, v3, v4, v5}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    invoke-virtual {p1, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 7059
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    sget-object v4, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v5, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p1, v3, v4, v5}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    invoke-virtual {p1, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 7060
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$Player;->ghost:Landroid/widget/ImageView;

    const v3, 0x3f70a3d7    # 0.94f

    sget-object v4, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p1, v1, v3, v4}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    .line 7069
    :cond_5
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    if-nez p3, :cond_6

    .line 7064
    sget-object p3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7065
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    iget-object p3, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x42c00000    # 96.0f

    invoke-static {p3, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    iget-object v3, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iget-object v4, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    iget-object v4, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x42c80000    # 100.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-virtual {p1, p3, v3, v1, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 7066
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    iget-object p3, p0, Ldev/colorcc/Panel$Player;->noteIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7067
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    const p3, -0x66000001

    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_3

    .line 7069
    :cond_6
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7070
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {p1, v2, v2, v2, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 7071
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 7072
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_3
    if-eqz p2, :cond_7

    .line 7075
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    iget-object p2, p0, Ldev/colorcc/Panel$Player;->art:Landroid/widget/ImageView;

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$10800(Ldev/colorcc/Panel;Landroid/view/View;)V

    .line 7076
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/4 p2, 0x2

    new-array p2, p2, [Landroid/view/View;

    iget-object p3, p0, Ldev/colorcc/Panel$Player;->title:Landroid/widget/TextView;

    aput-object p3, p2, v2

    iget-object p3, p0, Ldev/colorcc/Panel$Player;->artist:Landroid/widget/TextView;

    aput-object p3, p2, v0

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$10700(Ldev/colorcc/Panel;[Landroid/view/View;)V

    .line 7078
    :cond_7
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->play:Landroid/widget/ImageView;

    if-eqz p4, :cond_8

    iget-object p2, p0, Ldev/colorcc/Panel$Player;->pauseIcon:Landroid/graphics/drawable/Drawable;

    goto :goto_4

    :cond_8
    iget-object p2, p0, Ldev/colorcc/Panel$Player;->playIcon:Landroid/graphics/drawable/Drawable;

    :goto_4
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7079
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->play:Landroid/widget/ImageView;

    iget-object p2, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    if-eqz p4, :cond_9

    const-string p3, "pause"

    goto :goto_5

    :cond_9
    const-string p3, "play"

    :goto_5
    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p2, p3, v0}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 7080
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->tint:Ldev/colorcc/Panel$ArtTint;

    iget-object p2, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$10600(Ldev/colorcc/Panel;)[I

    move-result-object p2

    invoke-virtual {p1, p2}, Ldev/colorcc/Panel$ArtTint;->show([I)V

    .line 7081
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->showActions()V

    .line 7082
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->showBadge()V

    .line 7084
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    iget-object p2, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$10600(Ldev/colorcc/Panel;)[I

    move-result-object p2

    if-nez p2, :cond_a

    const/4 p2, -0x1

    goto :goto_6

    :cond_a
    iget-object p2, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$10600(Ldev/colorcc/Panel;)[I

    move-result-object p2

    invoke-static {p2}, Ldev/colorcc/Logic;->seekColor([I)I

    move-result p2

    :goto_6
    invoke-virtual {p1, p2}, Ldev/colorcc/Panel$SeekLine;->light(I)V

    .line 7086
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    iput-boolean p4, p1, Ldev/colorcc/Panel$SeekLine;->breathing:Z

    .line 7087
    iget-object p1, p0, Ldev/colorcc/Panel$Player;->seek:Ldev/colorcc/Panel$SeekLine;

    invoke-virtual {p1}, Ldev/colorcc/Panel$SeekLine;->invalidate()V

    .line 7088
    invoke-virtual {p0}, Ldev/colorcc/Panel$Player;->readVolume()V

    .line 7089
    invoke-direct {p0}, Ldev/colorcc/Panel$Player;->showProgress()V

    return-void
.end method
