.class final Ldev/colorcc/Panel$Sheet;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Sheet"
.end annotation


# instance fields
.field private final STREAMS:[I

.field private final STREAM_ICONS:[Ljava/lang/String;

.field private adaptive:Ldev/colorcc/Panel$Disc;

.field private adaptiveOn:Z

.field private final at:[I

.field private final back:Ldev/colorcc/Panel$Rewind;

.field private final beam:Ldev/colorcc/Panel$TorchBeam;

.field private brightnessOpen:Z

.field private final card:Landroid/widget/LinearLayout;

.field private cardGlass:Ldev/colorcc/Glass;

.field private dark:Ldev/colorcc/Panel$Disc;

.field private darkOn:Z

.field private dndHours:I

.field private extra:Ldev/colorcc/Panel$Disc;

.field private extraOn:Z

.field private final extras:Landroid/widget/LinearLayout;

.field private final headphones:Landroid/graphics/drawable/Drawable;

.field private held:Landroid/view/View;

.field private final heldSize:[F

.field private leaving:Z

.field private final level:Ldev/colorcc/Slider;

.field private final list:Landroid/widget/LinearLayout;

.field private final listReceiver:Landroid/content/BroadcastReceiver;

.field private final listScroll:Landroid/widget/ScrollView;

.field private listWatched:Z

.field private final loud:Ldev/colorcc/Slider;

.field private final loudHeading:Landroid/widget/TextView;

.field private final loudIcon:Landroid/widget/ImageView;

.field private menu:I

.field volatile menuStream:I

.field private final mutedShown:[Z

.field private final note:Landroid/widget/LinearLayout;

.field private final origin:[I

.field private outputNote:Ljava/lang/String;

.field outputOpen:Z

.field private outputPackage:Ljava/lang/String;

.field private outputRouter:Ljava/lang/Object;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/colorcc/Panel$Row;",
            ">;"
        }
    .end annotation
.end field

.field private final settings:Landroid/widget/TextView;

.field private final show:Ldev/colorcc/Motion$Value;

.field private shownRows:Ljava/lang/String;

.field private silent:Ldev/colorcc/Panel$Disc;

.field private silentShown:Ljava/lang/Boolean;

.field private final speaker:Landroid/graphics/drawable/Drawable;

.field private final streamButtons:[Ldev/colorcc/Panel$Disc;

.field private final sub:Landroid/widget/TextView;

.field private final sun:Landroid/widget/ImageView;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field private tile:Ljava/lang/Object;

.field private final title:Landroid/widget/TextView;

.field private final toggle:Ldev/colorcc/Panel$Toggle;

.field private tone:Ldev/colorcc/Panel$Disc;

.field private toneOn:Z

.field private torchCamera:Ljava/lang/String;

.field private final torchLabel:Landroid/widget/TextView;

.field private torchLevel:I

.field private torchMax:I

.field private final torchMenu:Landroid/widget/LinearLayout;

.field private torchStrength:F

.field private usage:Ljava/lang/String;

.field private final volumes:Landroid/widget/LinearLayout;

.field volumesOpen:Z

.field private watch:Ldev/colorcc/Panel$Bound;

.field private windowH:F

.field private windowRound:F

.field private windowW:F


# direct methods
.method public static synthetic $r8$lambda$RhOPqMkP_YM1wgUOu4GpmzbYix4(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->openTileSettings()V

    return-void
.end method

.method public static synthetic $r8$lambda$oThrs-IZmEk2hjzws6-nWZmqSmY(Ldev/colorcc/Panel$Sheet;FF)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->applyShow(FF)V

    return-void
.end method

.method public static synthetic $r8$lambda$s1J0VfLah0jQvBXS3lfGwTZTg0U(Ldev/colorcc/Panel$Sheet;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->render(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xbRrrB_poYdvhYX0-22_wtW0rE8(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->refreshList()V

    return-void
.end method

.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 25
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

    move-object/from16 v6, p1

    move-object/from16 v1, p2

    .line 3509
    iput-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    .line 3510
    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 3441
    new-instance v2, Ldev/colorcc/Panel$Sheet$1;

    invoke-direct {v2, v0}, Ldev/colorcc/Panel$Sheet$1;-><init>(Ldev/colorcc/Panel$Sheet;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->listReceiver:Landroid/content/BroadcastReceiver;

    .line 3445
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    .line 3446
    const-string v2, ""

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->shownRows:Ljava/lang/String;

    const/4 v7, -0x1

    .line 3454
    iput v7, v0, Ldev/colorcc/Panel$Sheet;->torchLevel:I

    const/high16 v8, 0x3f800000    # 1.0f

    .line 3456
    iput v8, v0, Ldev/colorcc/Panel$Sheet;->torchStrength:F

    .line 3465
    invoke-static {}, Ldev/colorcc/Icons;->speaker()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->speaker:Landroid/graphics/drawable/Drawable;

    .line 3466
    const-string v4, "M12,3c-4.97,0 -9,4.03 -9,9v7c0,1.1 0.9,2 2,2h4v-8H5v-1c0,-3.87 3.13,-7 7,-7s7,3.13 7,7v1h-4v8h4c1.1,0 2,-0.9 2,-2v-7c0,-4.97 -4.03,-9 -9,-9z"

    invoke-static {v4}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v0, Ldev/colorcc/Panel$Sheet;->headphones:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v9, 0x5

    const/4 v10, 0x1

    .line 3472
    filled-new-array {v4, v5, v9, v10}, [I

    move-result-object v9

    iput-object v9, v0, Ldev/colorcc/Panel$Sheet;->STREAMS:[I

    .line 3474
    array-length v11, v9

    new-array v11, v11, [Ldev/colorcc/Panel$Disc;

    iput-object v11, v0, Ldev/colorcc/Panel$Sheet;->streamButtons:[Ldev/colorcc/Panel$Disc;

    .line 3475
    const-string v11, "M20,2H4c-1.1,0 -2,0.9 -2,2v18l4,-4h14c1.1,0 2,-0.9 2,-2V4c0,-1.1 -0.9,-2 -2,-2z"

    const-string v12, "M16.5,3h-9C6.67,3 6,3.67 6,4.5v15c0,0.83 0.67,1.5 1.5,1.5h9c0.83,0 1.5,-0.67 1.5,-1.5v-15c0,-0.83 -0.67,-1.5 -1.5,-1.5zM16,19H8V5h8v14z"

    const-string v13, "M12,3v10.55c-0.59,-0.34 -1.27,-0.55 -2,-0.55 -2.21,0 -4,1.79 -4,4s1.79,4 4,4 4,-1.79 4,-4V7h4V3h-6z"

    const-string v14, "M18,16v-5c0,-3.07 -1.63,-5.64 -4.5,-6.32V4c0,-0.83 -0.67,-1.5 -1.5,-1.5s-1.5,0.67 -1.5,1.5v0.68C7.64,5.36 6,7.92 6,11v5l-2,2v1h16v-1l-2,-2zM12,22c1.1,0 2,-0.9 2,-2h-4c0,1.1 0.9,2 2,2z"

    filled-new-array {v13, v14, v11, v12}, [Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Ldev/colorcc/Panel$Sheet;->STREAM_ICONS:[Ljava/lang/String;

    .line 3477
    array-length v9, v9

    new-array v9, v9, [Z

    iput-object v9, v0, Ldev/colorcc/Panel$Sheet;->mutedShown:[Z

    .line 3478
    iput v4, v0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    .line 3485
    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->outputNote:Ljava/lang/String;

    .line 3501
    iput v7, v0, Ldev/colorcc/Panel$Sheet;->dndHours:I

    .line 3503
    new-array v2, v5, [I

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->origin:[I

    .line 3504
    new-array v2, v5, [F

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    .line 3507
    new-array v2, v5, [I

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->at:[I

    const/16 v9, 0x8

    .line 3511
    invoke-virtual {v0, v9}, Ldev/colorcc/Panel$Sheet;->setVisibility(I)V

    .line 3512
    invoke-static {}, Ldev/colorcc/Panel;->access$5700()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldev/colorcc/Panel$Sheet;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v11, 0x0

    .line 3514
    invoke-virtual {v0, v11}, Ldev/colorcc/Panel$Sheet;->forceHasOverlappingRendering(Z)V

    .line 3516
    new-instance v2, Ldev/colorcc/Panel$Sheet$33;

    invoke-direct {v2, v0}, Ldev/colorcc/Panel$Sheet$33;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {v0, v2}, Ldev/colorcc/Panel$Sheet;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3517
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    .line 3518
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3519
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 3520
    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v6, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v14

    invoke-virtual {v2, v5, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3522
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 3523
    new-instance v15, Ldev/colorcc/Glass;

    const/high16 v12, 0x42080000    # 34.0f

    invoke-static {v6, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v19, 0x3f000000    # 0.5f

    const/high16 v20, 0x3f000000    # 0.5f

    const v17, 0x1fffffff

    const v18, 0x1fffffff

    move/from16 v16, v5

    invoke-direct/range {v15 .. v20}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    iput-object v15, v0, Ldev/colorcc/Panel$Sheet;->cardGlass:Ldev/colorcc/Glass;

    .line 3524
    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3526
    invoke-static {v6}, Ldev/colorcc/Panel;->access$4900(Ldev/colorcc/Panel;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3528
    new-instance v5, Ldev/colorcc/Panel$Sheet$2;

    invoke-direct {v5, v0, v6}, Ldev/colorcc/Panel$Sheet$2;-><init>(Ldev/colorcc/Panel$Sheet;Ldev/colorcc/Panel;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 3537
    invoke-static {v1}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v13, 0x10

    .line 3538
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3539
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3540
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3541
    invoke-static {v6, v1, v4, v7, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Ldev/colorcc/Panel$Sheet;->title:Landroid/widget/TextView;

    .line 3542
    const-string v14, "sans-serif-medium"

    invoke-static {v14, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v14, 0x41500000    # 13.0f

    const v15, -0x66000001

    .line 3543
    invoke-static {v6, v1, v14, v15, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Ldev/colorcc/Panel$Sheet;->sub:Landroid/widget/TextView;

    .line 3544
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3545
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3546
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v4, v11, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3547
    new-instance v4, Ldev/colorcc/Panel$Toggle;

    invoke-direct {v4, v6, v1}, Ldev/colorcc/Panel$Toggle;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V

    iput-object v4, v0, Ldev/colorcc/Panel$Sheet;->toggle:Ldev/colorcc/Panel$Toggle;

    .line 3548
    new-instance v13, Ldev/colorcc/Panel$Sheet$36;

    invoke-direct {v13, v0}, Ldev/colorcc/Panel$Sheet$36;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {v4, v13}, Ldev/colorcc/Panel$Toggle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3549
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42500000    # 52.0f

    invoke-static {v6, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v15

    const/high16 v12, 0x41f00000    # 30.0f

    invoke-static {v6, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-direct {v13, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3550
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3553
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->loudIcon:Landroid/widget/ImageView;

    .line 3554
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v12, 0x41880000    # 17.0f

    .line 3555
    invoke-static {v6, v1, v12, v7, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->loudHeading:Landroid/widget/TextView;

    .line 3556
    new-instance v2, Ldev/colorcc/Slider;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v3

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-static {v6, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v6, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v2, v1, v3, v4, v5}, Ldev/colorcc/Slider;-><init>(Landroid/content/Context;Ldev/colorcc/Motion;FF)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->loud:Ldev/colorcc/Slider;

    .line 3557
    const-string v3, "volume"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3558
    new-instance v3, Ldev/colorcc/Panel$Sheet$37;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Sheet$37;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setListener(Ldev/colorcc/Slider$Listener;)V

    .line 3568
    new-instance v19, Ldev/colorcc/Glass;

    const/high16 v23, 0x3f000000    # 0.5f

    const/high16 v24, 0x3f000000    # 0.5f

    const/high16 v20, -0x40000000    # -2.0f

    const v21, 0x1affffff

    const v22, 0x1affffff

    invoke-direct/range {v19 .. v24}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual/range {v19 .. v19}, Ldev/colorcc/Glass;->recessed()Ldev/colorcc/Glass;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3570
    invoke-static {v1}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 3571
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    move v2, v11

    .line 3572
    :goto_0
    iget-object v3, v0, Ldev/colorcc/Panel$Sheet;->STREAMS:[I

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v3, v0, Ldev/colorcc/Panel$Sheet;->streamButtons:[Ldev/colorcc/Panel$Disc;

    invoke-direct {v0, v1, v15, v2}, Ldev/colorcc/Panel$Sheet;->streamButton(Landroid/content/Context;Landroid/widget/LinearLayout;I)Ldev/colorcc/Panel$Disc;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3573
    :cond_0
    invoke-static {v1}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 3574
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 3575
    const-string v3, "silent_mode"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Sheet$38;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Sheet$38;-><init>(Ldev/colorcc/Panel$Sheet;)V

    const-string v3, "M16.5,12c0,-1.77 -1.02,-3.29 -2.5,-4.03v2.21l2.45,2.45c0.03,-0.2 0.05,-0.41 0.05,-0.63zM19,12c0,0.94 -0.2,1.82 -0.54,2.64l1.51,1.51C20.63,14.91 21,13.5 21,12c0,-4.28 -2.99,-7.86 -7,-8.77v2.06c2.89,0.86 5,3.54 5,6.71zM4.27,3L3,4.27 7.73,9H3v6h4l5,5v-6.73l4.25,4.25c-0.67,0.52 -1.42,0.93 -2.25,1.18v2.06c1.38,-0.31 2.63,-0.95 3.69,-1.81L19.73,21 21,19.73l-9,-9L4.27,3zM12,4L9.91,6.09 12,8.18V4z"

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->roundSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/colorcc/Panel$Disc;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->silent:Ldev/colorcc/Panel$Disc;

    .line 3577
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3578
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3579
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3580
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41b00000    # 22.0f

    .line 3581
    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3582
    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3583
    iget-object v2, v0, Ldev/colorcc/Panel$Sheet;->loudIcon:Landroid/widget/ImageView;

    iget-object v3, v0, Ldev/colorcc/Panel$Sheet;->loudHeading:Landroid/widget/TextView;

    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->loud:Ldev/colorcc/Slider;

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->column(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;Ldev/colorcc/Slider;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->volumes:Landroid/widget/LinearLayout;

    .line 3587
    new-instance v15, Landroid/widget/ImageView;

    invoke-direct {v15, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v15, v0, Ldev/colorcc/Panel$Sheet;->sun:Landroid/widget/ImageView;

    .line 3588
    const-string v2, "M12,7c-2.76,0 -5,2.24 -5,5s2.24,5 5,5 5,-2.24 5,-5 -2.24,-5 -5,-5zM2,13h2c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1H2c-0.55,0 -1,0.45 -1,1s0.45,1 1,1zM20,13h2c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1h-2c-0.55,0 -1,0.45 -1,1s0.45,1 1,1zM11,2v2c0,0.55 0.45,1 1,1s1,-0.45 1,-1V2c0,-0.55 -0.45,-1 -1,-1s-1,0.45 -1,1zM11,20v2c0,0.55 0.45,1 1,1s1,-0.45 1,-1v-2c0,-0.55 -0.45,-1 -1,-1s-1,0.45 -1,1zM5.99,4.58c-0.39,-0.39 -1.03,-0.39 -1.41,0 -0.39,0.39 -0.39,1.03 0,1.41l1.06,1.06c0.39,0.39 1.03,0.39 1.41,0s0.39,-1.03 0,-1.41L5.99,4.58zM18.36,16.95c-0.39,-0.39 -1.03,-0.39 -1.41,0 -0.39,0.39 -0.39,1.03 0,1.41l1.06,1.06c0.39,0.39 1.03,0.39 1.41,0 0.39,-0.39 0.39,-1.03 0,-1.41l-1.06,-1.06zM19.42,5.99c0.39,-0.39 0.39,-1.03 0,-1.41 -0.39,-0.39 -1.03,-0.39 -1.41,0l-1.06,1.06c-0.39,0.39 -0.39,1.03 0,1.41s1.03,0.39 1.41,0l1.06,-1.06zM7.05,18.36c0.39,-0.39 0.39,-1.03 0,-1.41 -0.39,-0.39 -1.03,-0.39 -1.41,0l-1.06,1.06c-0.39,0.39 -0.39,1.03 0,1.41s1.03,0.39 1.41,0l1.06,-1.06z"

    invoke-static {v2}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3589
    invoke-static {v6, v1, v12, v7, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v12

    .line 3590
    new-array v2, v11, [Ljava/lang/Object;

    const-string v3, "brightness"

    invoke-virtual {v6, v3, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3591
    new-instance v2, Ldev/colorcc/Slider;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v4

    invoke-static {v6, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v6, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    int-to-float v13, v13

    invoke-direct {v2, v1, v4, v5, v13}, Ldev/colorcc/Slider;-><init>(Landroid/content/Context;Ldev/colorcc/Motion;FF)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->level:Ldev/colorcc/Slider;

    .line 3592
    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3593
    new-instance v3, Ldev/colorcc/Panel$Sheet$39;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Sheet$39;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setListener(Ldev/colorcc/Slider$Listener;)V

    .line 3598
    new-instance v19, Ldev/colorcc/Glass;

    const/high16 v23, 0x3f000000    # 0.5f

    const/high16 v24, 0x3f000000    # 0.5f

    const/high16 v20, -0x40000000    # -2.0f

    const v21, 0x1affffff

    const v22, 0x1affffff

    invoke-direct/range {v19 .. v24}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual/range {v19 .. v19}, Ldev/colorcc/Glass;->recessed()Ldev/colorcc/Glass;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3599
    invoke-static {v1}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 3600
    const-string v3, "auto_brightness"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v3, v2

    move-object v2, v5

    new-instance v5, Ldev/colorcc/Panel$Sheet$40;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Sheet$40;-><init>(Ldev/colorcc/Panel$Sheet;)V

    move-object v13, v3

    const-string v3, "M12,7c-2.76,0 -5,2.24 -5,5s2.24,5 5,5 5,-2.24 5,-5 -2.24,-5 -5,-5zM2,13h2c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1H2c-0.55,0 -1,0.45 -1,1s0.45,1 1,1zM20,13h2c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1h-2c-0.55,0 -1,0.45 -1,1s0.45,1 1,1zM11,2v2c0,0.55 0.45,1 1,1s1,-0.45 1,-1V2c0,-0.55 -0.45,-1 -1,-1s-1,0.45 -1,1zM11,20v2c0,0.55 0.45,1 1,1s1,-0.45 1,-1v-2c0,-0.55 -0.45,-1 -1,-1s-1,0.45 -1,1zM5.99,4.58c-0.39,-0.39 -1.03,-0.39 -1.41,0 -0.39,0.39 -0.39,1.03 0,1.41l1.06,1.06c0.39,0.39 1.03,0.39 1.41,0s0.39,-1.03 0,-1.41L5.99,4.58zM18.36,16.95c-0.39,-0.39 -1.03,-0.39 -1.41,0 -0.39,0.39 -0.39,1.03 0,1.41l1.06,1.06c0.39,0.39 1.03,0.39 1.41,0 0.39,-0.39 0.39,-1.03 0,-1.41l-1.06,-1.06zM19.42,5.99c0.39,-0.39 0.39,-1.03 0,-1.41 -0.39,-0.39 -1.03,-0.39 -1.41,0l-1.06,1.06c-0.39,0.39 -0.39,1.03 0,1.41s1.03,0.39 1.41,0l1.06,-1.06zM7.05,18.36c0.39,-0.39 0.39,-1.03 0,-1.41 -0.39,-0.39 -1.03,-0.39 -1.41,0l-1.06,1.06c-0.39,0.39 -0.39,1.03 0,1.41s1.03,0.39 1.41,0l1.06,-1.06z"

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->roundSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/colorcc/Panel$Disc;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->adaptive:Ldev/colorcc/Panel$Disc;

    .line 3606
    const-string v1, "dark_mode"

    new-array v3, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v1, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Sheet$41;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Sheet$41;-><init>(Ldev/colorcc/Panel$Sheet;)V

    const-string v3, "M12,22c5.52,0 10,-4.48 10,-10S17.52,2 12,2 2,6.48 2,12s4.48,10 10,10zM13,4.07c3.94,0.49 7,3.85 7,7.93s-3.05,7.44 -7,7.93V4.07z"

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->roundSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/colorcc/Panel$Disc;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->dark:Ldev/colorcc/Panel$Disc;

    .line 3612
    const-string v1, "extra_brightness"

    new-array v3, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v1, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Sheet$42;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Sheet$42;-><init>(Ldev/colorcc/Panel$Sheet;)V

    const-string v3, "M20,8.69V4h-4.69L12,0.69 8.69,4H4v4.69L0.69,12 4,15.31V20h4.69L12,23.31 15.31,20H20v-4.69L23.31,12 20,8.69zM12,18c-3.31,0 -6,-2.69 -6,-6s2.69,-6 6,-6 6,2.69 6,6 -2.69,6 -6,6zM12,8c-2.21,0 -4,1.79 -4,4s1.79,4 4,4 4,-1.79 4,-4 -1.79,-4 -4,-4z"

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->roundSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/colorcc/Panel$Disc;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->extra:Ldev/colorcc/Panel$Disc;

    .line 3619
    const-string v1, "QUICK_BAR_BRIGHTNESS_EXTRA_BRIGHTNESS"

    invoke-static {v6, v1}, Ldev/colorcc/Panel;->access$6300(Ldev/colorcc/Panel;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Ldev/colorcc/Panel$Sheet;->extra:Ldev/colorcc/Panel$Disc;

    invoke-virtual {v1}, Ldev/colorcc/Panel$Disc;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 3620
    :cond_1
    const-string v1, "colour_tone"

    new-array v3, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v1, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/colorcc/Panel$Sheet$43;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Sheet$43;-><init>(Ldev/colorcc/Panel$Sheet;)V

    const-string v3, "M12,3c-4.97,0 -9,4.03 -9,9s4.03,9 9,9c0.83,0 1.5,-0.67 1.5,-1.5 0,-0.39 -0.15,-0.74 -0.39,-1.01 -0.23,-0.26 -0.38,-0.61 -0.38,-0.99 0,-0.83 0.67,-1.5 1.5,-1.5H16c2.76,0 5,-2.24 5,-5 0,-4.42 -4.03,-8 -9,-8zM6.5,12c-0.83,0 -1.5,-0.67 -1.5,-1.5S5.67,9 6.5,9 8,9.67 8,10.5 7.33,12 6.5,12zM9.5,8C8.67,8 8,7.33 8,6.5S8.67,5 9.5,5s1.5,0.67 1.5,1.5S10.33,8 9.5,8zM14.5,8c-0.83,0 -1.5,-0.67 -1.5,-1.5S13.67,5 14.5,5s1.5,0.67 1.5,1.5S15.33,8 14.5,8zM17.5,12c-0.83,0 -1.5,-0.67 -1.5,-1.5S16.67,9 17.5,9s1.5,0.67 1.5,1.5 -0.67,1.5 -1.5,1.5z"

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->roundSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/colorcc/Panel$Disc;

    move-result-object v3

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->tone:Ldev/colorcc/Panel$Disc;

    move-object v5, v2

    move-object v3, v12

    move-object v4, v13

    move-object v2, v15

    .line 3626
    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->column(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;Ldev/colorcc/Slider;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->extras:Landroid/widget/LinearLayout;

    .line 3629
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    .line 3630
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3631
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Ldev/colorcc/Panel$Sheet;->listScroll:Landroid/widget/ScrollView;

    .line 3632
    invoke-virtual {v3, v11}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 3635
    sget-object v4, Landroid/view/ViewOutlineProvider;->BOUNDS:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 3636
    invoke-virtual {v3, v10}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    .line 3637
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3638
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 3639
    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3640
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3642
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->note:Landroid/widget/LinearLayout;

    .line 3643
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    .line 3644
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3645
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3646
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 3647
    const-string v5, "M12,3c-4.97,0 -9,4.03 -9,9s4.03,9 9,9 9,-4.03 9,-9c0,-0.46 -0.04,-0.92 -0.1,-1.36 -0.98,1.37 -2.58,2.26 -4.4,2.26 -2.98,0 -5.4,-2.42 -5.4,-5.4 0,-1.81 0.89,-3.42 2.26,-4.4C12.92,3.04 12.46,3 12,3z"

    invoke-static {v5}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v5, -0x7f000001

    .line 3648
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 3649
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42900000    # 72.0f

    invoke-static {v6, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    invoke-static {v6, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v12

    invoke-direct {v5, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41700000    # 15.0f

    const v5, -0x66000001

    .line 3650
    invoke-static {v6, v1, v4, v5, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v4

    .line 3651
    const-string v5, "dnd_off"

    new-array v12, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v12}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3652
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41800000    # 16.0f

    .line 3653
    invoke-static {v6, v12}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3654
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3655
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3657
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->torchMenu:Landroid/widget/LinearLayout;

    .line 3658
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3659
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3660
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3661
    invoke-static {v6, v1, v12, v7, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Ldev/colorcc/Panel$Sheet;->torchLabel:Landroid/widget/TextView;

    .line 3662
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3663
    new-instance v4, Ldev/colorcc/Panel$TorchBeam;

    new-instance v5, Ldev/colorcc/Panel$Sheet$44;

    invoke-direct {v5, v0}, Ldev/colorcc/Panel$Sheet$44;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-direct {v4, v6, v1, v5}, Ldev/colorcc/Panel$TorchBeam;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;Ljava/util/function/Consumer;)V

    iput-object v4, v0, Ldev/colorcc/Panel$Sheet;->beam:Ldev/colorcc/Panel$TorchBeam;

    .line 3664
    const-string v5, "torch_brightness"

    new-array v8, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ldev/colorcc/Panel$TorchBeam;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3665
    new-instance v19, Ldev/colorcc/Glass;

    const/high16 v5, 0x42080000    # 34.0f

    invoke-static {v6, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v23, 0x3f000000    # 0.5f

    const/high16 v24, 0x3f000000    # 0.5f

    const v21, 0x1fffffff

    const v22, 0x1fffffff

    move/from16 v20, v5

    invoke-direct/range {v19 .. v24}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    move-object/from16 v5, v19

    invoke-virtual {v4, v5}, Ldev/colorcc/Panel$TorchBeam;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3666
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x43c80000    # 400.0f

    invoke-static {v6, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x42200000    # 40.0f

    .line 3667
    invoke-static {v6, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3668
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3669
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3672
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3673
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3674
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v5, 0x1fffffff

    .line 3675
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3676
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3677
    invoke-static {v6, v1, v12, v7, v10}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Ldev/colorcc/Panel$Sheet;->settings:Landroid/widget/TextView;

    .line 3678
    const-string v4, "more_settings"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v6, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3679
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 3680
    new-instance v4, Ldev/colorcc/Panel$Sheet$34;

    invoke-direct {v4, v0}, Ldev/colorcc/Panel$Sheet$34;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3681
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42500000    # 52.0f

    invoke-static {v6, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3682
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 3683
    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3684
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3686
    iget-object v1, v0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x43920000    # 292.0f

    invoke-static {v6, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    const/high16 v5, 0x43be0000    # 380.0f

    invoke-static {v6, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Ldev/colorcc/Panel$Sheet;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3687
    invoke-static {v6}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object v1

    sget-object v2, Ldev/colorcc/Logic$Spring;->MENU:[F

    new-instance v3, Ldev/colorcc/Panel$Sheet$35;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Sheet$35;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object v1

    iput-object v1, v0, Ldev/colorcc/Panel$Sheet;->show:Ldev/colorcc/Motion$Value;

    .line 3688
    new-instance v2, Ldev/colorcc/Panel$Rewind;

    new-instance v3, Ldev/colorcc/Panel$Sheet$35;

    invoke-direct {v3, v0}, Ldev/colorcc/Panel$Sheet$35;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-direct {v2, v6, v1, v3}, Ldev/colorcc/Panel$Rewind;-><init>(Ldev/colorcc/Panel;Ldev/colorcc/Motion$Value;Ldev/colorcc/Motion$Listener;)V

    iput-object v2, v0, Ldev/colorcc/Panel$Sheet;->back:Ldev/colorcc/Panel$Rewind;

    return-void
.end method

.method static synthetic access$15900(Ldev/colorcc/Panel$Sheet;)[I
    .locals 0

    .line 3426
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->STREAMS:[I

    return-object p0
.end method

.method static synthetic access$300(Ldev/colorcc/Panel$Sheet;)Ldev/colorcc/Slider;
    .locals 0

    .line 3426
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->level:Ldev/colorcc/Slider;

    return-object p0
.end method

.method static synthetic access$4200(Ldev/colorcc/Panel$Sheet;)Ljava/lang/Object;
    .locals 0

    .line 3426
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$4300(Ldev/colorcc/Panel$Sheet;)Z
    .locals 0

    .line 3426
    iget-boolean p0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    return p0
.end method

.method static synthetic access$5600(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    .line 3426
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->refreshList()V

    return-void
.end method

.method static synthetic access$5800(Ldev/colorcc/Panel$Sheet;)F
    .locals 0

    .line 3426
    iget p0, p0, Ldev/colorcc/Panel$Sheet;->windowW:F

    return p0
.end method

.method static synthetic access$5900(Ldev/colorcc/Panel$Sheet;)F
    .locals 0

    .line 3426
    iget p0, p0, Ldev/colorcc/Panel$Sheet;->windowH:F

    return p0
.end method

.method static synthetic access$6000(Ldev/colorcc/Panel$Sheet;)F
    .locals 0

    .line 3426
    iget p0, p0, Ldev/colorcc/Panel$Sheet;->windowRound:F

    return p0
.end method

.method static synthetic access$8500(Ldev/colorcc/Panel$Sheet;)F
    .locals 0

    .line 3426
    iget p0, p0, Ldev/colorcc/Panel$Sheet;->torchStrength:F

    return p0
.end method

.method static synthetic access$8800(Ldev/colorcc/Panel$Sheet;)Ldev/colorcc/Panel$Bound;
    .locals 0

    .line 3426
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->watch:Ldev/colorcc/Panel$Bound;

    return-object p0
.end method

.method private addRow(Ldev/colorcc/Panel$Row;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 4590
    invoke-virtual {v0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 4591
    invoke-static {v2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0x10

    .line 4592
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4593
    iget-boolean v4, v1, Ldev/colorcc/Panel$Row;->header:Z

    const/high16 v5, 0x42200000    # 40.0f

    const v6, -0x66000001

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x41500000    # 13.0f

    const/high16 v9, 0x41400000    # 12.0f

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, -0x1

    if-eqz v4, :cond_1

    .line 4594
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, v2, v8, v6, v12}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v4

    .line 4595
    iget-object v6, v1, Ldev/colorcc/Panel$Row;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4596
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4597
    iget-object v4, v1, Ldev/colorcc/Panel$Row;->side:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 4598
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, v2, v8, v13, v12}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    .line 4599
    iget-object v4, v1, Ldev/colorcc/Panel$Row;->side:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4600
    iget-object v4, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iget-object v8, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v8, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-virtual {v2, v4, v6, v11, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 4601
    new-instance v4, Ldev/colorcc/Panel$Sheet$27;

    invoke-direct {v4, v0, v1}, Ldev/colorcc/Panel$Sheet$27;-><init>(Ldev/colorcc/Panel$Sheet;Ldev/colorcc/Panel$Row;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4602
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4604
    :cond_0
    iget-object v1, v0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v0, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    invoke-direct {v2, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 4607
    :cond_1
    iget-object v4, v1, Ldev/colorcc/Panel$Row;->icon:Ljava/lang/String;

    if-nez v4, :cond_3

    iget-object v4, v1, Ldev/colorcc/Panel$Row;->badge:Ljava/lang/String;

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    move v4, v11

    goto :goto_1

    :cond_3
    :goto_0
    move v4, v12

    .line 4608
    :goto_1
    iget-object v14, v1, Ldev/colorcc/Panel$Row;->badge:Ljava/lang/String;

    const/high16 v15, 0x41800000    # 16.0f

    if-eqz v14, :cond_4

    .line 4609
    iget-object v14, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v14, v2, v9, v13, v12}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v14

    .line 4610
    iget-object v5, v1, Ldev/colorcc/Panel$Row;->badge:Ljava/lang/String;

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v5, 0x11

    .line 4611
    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 4612
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 4613
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v9, -0xdd4eb4

    .line 4614
    invoke-virtual {v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 4615
    iget-object v9, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v9, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 4616
    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4617
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v6, v9}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iget-object v9, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-static {v9, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4618
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v6, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 4619
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x41900000    # 18.0f

    invoke-static {v6, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 4620
    invoke-virtual {v3, v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_3

    .line 4621
    :cond_4
    iget-object v5, v1, Ldev/colorcc/Panel$Row;->icon:Ljava/lang/String;

    if-eqz v5, :cond_a

    .line 4622
    iget-boolean v5, v1, Ldev/colorcc/Panel$Row;->on:Z

    if-eqz v5, :cond_5

    iget-object v5, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const v6, -0xa46401

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result v5

    goto :goto_2

    :cond_5
    move v5, v13

    .line 4623
    :goto_2
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 4624
    iget-object v8, v1, Ldev/colorcc/Panel$Row;->icon:Ljava/lang/String;

    invoke-static {v8}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4625
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 4626
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {v9, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    iget-object v10, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v10, v14}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4627
    iget-object v9, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v9, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 4629
    iget-boolean v9, v1, Ldev/colorcc/Panel$Row;->lock:Z

    if-nez v9, :cond_6

    iget-object v9, v1, Ldev/colorcc/Panel$Row;->standard:Ljava/lang/String;

    if-eqz v9, :cond_9

    .line 4631
    :cond_6
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 4632
    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 4633
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4634
    iget-boolean v6, v1, Ldev/colorcc/Panel$Row;->lock:Z

    const/high16 v10, 0x40400000    # 3.0f

    if-eqz v6, :cond_7

    .line 4635
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 4636
    const-string v14, "M18,8h-1V6c0,-2.76 -2.24,-5 -5,-5S7,3.24 7,6v2H6c-1.1,0 -2,0.9 -2,2v10c0,1.1 0.9,2 2,2h12c1.1,0 2,-0.9 2,-2V10c0,-1.1 -0.9,-2 -2,-2zM9,6c0,-1.66 1.34,-3 3,-3s3,1.34 3,3v2H9V6z"

    invoke-static {v14}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4637
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 4638
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v13, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v13, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v13

    iget-object v11, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11, v15}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    const v15, 0x800055

    invoke-direct {v14, v13, v11, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 4639
    iget-object v11, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    neg-int v11, v11

    iput v11, v14, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 4640
    iget-object v11, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    neg-int v11, v11

    iput v11, v14, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 4641
    invoke-virtual {v9, v6, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4643
    :cond_7
    iget-object v6, v1, Ldev/colorcc/Panel$Row;->standard:Ljava/lang/String;

    if-eqz v6, :cond_8

    .line 4644
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v11, 0x41100000    # 9.0f

    invoke-static {v6, v2, v11, v5, v12}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v5

    .line 4645
    iget-object v6, v1, Ldev/colorcc/Panel$Row;->standard:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4646
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v6, 0x0

    .line 4647
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 4648
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v11, 0x800035

    const/4 v13, -0x2

    invoke-direct {v6, v13, v13, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 4649
    iget-object v11, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v11, v13}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    neg-int v11, v11

    iput v11, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 4650
    iget-object v11, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v11, v10}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v10

    neg-int v10, v10

    iput v10, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 4651
    invoke-virtual {v9, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    move-object v6, v9

    .line 4655
    :cond_9
    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4657
    :cond_a
    :goto_3
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4658
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4659
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v8, 0x41800000    # 16.0f

    const/4 v9, -0x1

    invoke-static {v6, v2, v8, v9, v12}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v6

    .line 4660
    iget-object v8, v1, Ldev/colorcc/Panel$Row;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4661
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4662
    iget-object v6, v1, Ldev/colorcc/Panel$Row;->status:Ljava/lang/String;

    if-eqz v6, :cond_b

    .line 4663
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/4 v8, 0x2

    const v9, -0x66000001

    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v6, v2, v10, v9, v8}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v6

    .line 4664
    iget-object v8, v1, Ldev/colorcc/Panel$Row;->status:Ljava/lang/String;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4665
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4667
    :cond_b
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    const/4 v13, -0x2

    invoke-direct {v6, v8, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4668
    iget-object v5, v1, Ldev/colorcc/Panel$Row;->radio:Ljava/lang/Boolean;

    if-eqz v5, :cond_c

    .line 4669
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iget-object v9, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v9, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4670
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 4671
    iget-object v6, v1, Ldev/colorcc/Panel$Row;->radio:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-direct {v0, v2, v6}, Ldev/colorcc/Panel$Sheet;->radio(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4673
    :cond_c
    iget-object v5, v1, Ldev/colorcc/Panel$Row;->action:Ljava/lang/Runnable;

    if-eqz v5, :cond_d

    .line 4675
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v9, -0x1

    .line 4676
    invoke-virtual {v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 4677
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 4678
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    const v7, 0x33ffffff

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    const/4 v9, 0x0

    invoke-direct {v6, v7, v9, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4679
    new-instance v5, Ldev/colorcc/Panel$Sheet$28;

    invoke-direct {v5, v0, v1}, Ldev/colorcc/Panel$Sheet$28;-><init>(Ldev/colorcc/Panel$Sheet;Ldev/colorcc/Panel$Row;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4686
    :cond_d
    iget-object v5, v0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget-object v1, v1, Ldev/colorcc/Panel$Row;->status:Ljava/lang/String;

    if-eqz v1, :cond_e

    const/high16 v1, 0x42780000    # 62.0f

    goto :goto_4

    :cond_e
    const/high16 v1, 0x42480000    # 50.0f

    :goto_4
    invoke-static {v7, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    const/4 v9, -0x1

    invoke-direct {v6, v9, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_10

    .line 4688
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v2, 0x1fffffff

    .line 4689
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 4690
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v4, :cond_f

    .line 4691
    iget-object v3, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v11

    goto :goto_5

    :cond_f
    move v11, v8

    :goto_5
    iput v11, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 4692
    iget-object v0, v0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10
    return-void
.end method

.method private applyShow(FF)V
    .locals 12

    .line 4178
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p2

    .line 4180
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 4182
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    const/high16 v1, 0x40200000    # 2.5f

    mul-float/2addr v1, p1

    invoke-static {v1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const v0, 0x3e99999a    # 0.3f

    sub-float v0, p1, v0

    const/high16 v1, 0x3f000000    # 0.5f

    div-float/2addr v0, v1

    .line 4185
    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 4186
    :goto_0
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    .line 4190
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    if-ge v2, v3, :cond_0

    .line 4186
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4190
    :cond_0
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_3

    .line 4191
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->at:[I

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Sheet;->getLocationOnScreen([I)V

    .line 4192
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    .line 4193
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->at:[I

    aget v3, v3, v1

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    int-to-float v0, v0

    const/high16 v4, 0x40000000    # 2.0f

    div-float v5, v0, v4

    add-float/2addr v3, v5

    iget-object v6, p0, Ldev/colorcc/Panel$Sheet;->at:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    iget-object v8, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getTop()I

    move-result v8

    add-int/2addr v6, v8

    int-to-float v6, v6

    int-to-float v2, v2

    div-float v4, v2, v4

    add-float/2addr v6, v4

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v9, v8, p1

    .line 4194
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v10

    .line 4195
    iget-object v11, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 4196
    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 4197
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->origin:[I

    aget v5, v5, v1

    int-to-float v5, v5

    sub-float/2addr v5, v3

    mul-float/2addr v5, v9

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 4198
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->origin:[I

    aget v4, v4, v7

    int-to-float v4, v4

    sub-float/2addr v4, v6

    mul-float/2addr v4, v9

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 4200
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getHeight()I

    move-result v3

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 4204
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    aget v5, v4, v1

    div-float/2addr v5, v0

    aget v4, v4, v7

    div-float/2addr v4, v2

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v5, 0x3d4ccccd    # 0.05f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v3, v4

    .line 4206
    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 4207
    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 4208
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    aget v3, v3, v1

    div-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    aget v5, v5, v7

    div-float/2addr v5, v4

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 4209
    iget-object v6, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    aget v8, v6, v1

    aget v6, v6, v7

    invoke-static {v8, v6}, Ldev/colorcc/Glass;->pillRadius(FF)F

    move-result v6

    div-float/2addr v6, v4

    sub-float/2addr v0, v3

    mul-float/2addr v0, v10

    add-float/2addr v3, v0

    .line 4210
    iput v3, p0, Ldev/colorcc/Panel$Sheet;->windowW:F

    sub-float/2addr v2, v5

    mul-float/2addr v2, v10

    add-float/2addr v5, v2

    .line 4211
    iput v5, p0, Ldev/colorcc/Panel$Sheet;->windowH:F

    .line 4212
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-static {v0, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v6

    mul-float/2addr v0, v10

    add-float/2addr v6, v0

    iput v6, p0, Ldev/colorcc/Panel$Sheet;->windowRound:F

    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v10, v0

    if-gez v0, :cond_1

    move v1, v7

    .line 4215
    :cond_1
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getClipToOutline()Z

    move-result v0

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    :cond_2
    if-eqz v1, :cond_3

    .line 4216
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->invalidateOutline()V

    .line 4219
    :cond_3
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, p2}, Ldev/colorcc/Panel;->access$6902(Ldev/colorcc/Panel;F)F

    .line 4220
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$7000(Ldev/colorcc/Panel;)V

    .line 4221
    iget-boolean p2, p0, Ldev/colorcc/Panel$Sheet;->leaving:Z

    if-eqz p2, :cond_4

    const p2, 0x3c23d70a    # 0.01f

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_4

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getVisibility()I

    move-result p1

    const/16 p2, 0x8

    if-eq p1, p2, :cond_4

    .line 4222
    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$Sheet;->setVisibility(I)V

    .line 4223
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->land()V

    :cond_4
    return-void
.end method

.method private arrive()V
    .locals 1

    const/4 v0, 0x0

    .line 3723
    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->leaving:Z

    .line 3724
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->back:Ldev/colorcc/Panel$Rewind;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Rewind;->stop()V

    return-void
.end method

.method private bare(Z)V
    .locals 4

    .line 3944
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->cardGlass:Ldev/colorcc/Glass;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3946
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 3947
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    if-eqz p1, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3948
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_2

    move v1, v2

    :cond_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3949
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz p1, :cond_3

    const/4 p1, -0x2

    goto :goto_2

    :cond_3
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x43be0000    # 380.0f

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    :goto_2
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 3950
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    return-void
.end method

.method private bluetoothTap(Landroid/bluetooth/BluetoothDevice;Z)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 4339
    :try_start_0
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    const-string v2, "mController"

    invoke-static {p0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 4340
    const-string v2, "getDevices"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 4341
    const-string v3, "mDevice"

    invoke-static {v2, v3}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    move-object v1, v2

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 4344
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bluetooth devices not read from SystemUI: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 4346
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "bluetooth "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "disconnect"

    const-string v3, "connect"

    if-eqz p2, :cond_2

    move-object v4, v2

    goto :goto_1

    :cond_2
    move-object v4, v3

    :goto_1
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_3

    const-string v4, " via SystemUI"

    goto :goto_2

    :cond_3
    const-string v4, " direct"

    :goto_2
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    if-nez v1, :cond_5

    .line 4348
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "bluetooth result: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    move-object v2, v3

    :goto_3
    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {p1, v2, p2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void

    :cond_5
    if-eqz p2, :cond_6

    .line 4352
    new-array p0, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, p0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 4356
    :cond_6
    const-string p0, "connect$1"

    const-string p1, "connectDevice"

    filled-new-array {v3, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    move p1, v0

    :goto_4
    const/4 p2, 0x3

    if-ge p1, p2, :cond_7

    aget-object p2, p0, p1

    .line 4358
    :try_start_1
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, p2, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodError; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 4364
    :cond_7
    const-string p0, "bluetooth connect method missing"

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method private column(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;Ldev/colorcc/Slider;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 7

    .line 3693
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 3694
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3695
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x8

    .line 3696
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v1, 0x0

    .line 3697
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    const/4 v2, -0x1

    .line 3698
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 3699
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iget-object v6, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3700
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3701
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3702
    invoke-virtual {v0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3703
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42d00000    # 104.0f

    invoke-static {p3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x437a0000    # 250.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {p2, p3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3704
    iget-object p3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {p3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3705
    invoke-static {p1, p4}, Ldev/colorcc/Panel;->access$6400(Landroid/content/Context;Landroid/view/View;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3706
    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 3707
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3708
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x42100000    # 36.0f

    invoke-static {p2, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3709
    invoke-virtual {v0, p5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3710
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3711
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x41200000    # 10.0f

    invoke-static {p2, p3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3712
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private connectWifi(Landroid/net/wifi/WifiManager;I)V
    .locals 5

    .line 4464
    :try_start_0
    const-string p0, "android.net.wifi.WifiManager$ActionListener"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 4465
    const-class v0, Landroid/net/wifi/WifiManager;

    const-string v1, "connect"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p0, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x0

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 4467
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "wifi not connected: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method private connected(Landroid/bluetooth/BluetoothDevice;)Z
    .locals 2

    const/4 p0, 0x0

    .line 4369
    :try_start_0
    const-string v0, "isConnected"

    new-array v1, p0, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return p0
.end method

.method private dndEnd(Landroid/app/NotificationManager;)J
    .locals 3

    const-wide/16 v0, 0x0

    .line 4569
    :try_start_0
    const-string p0, "getZenModeConfig"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1, p0, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "manualRule"

    invoke-static {p0, p1}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    move-object p0, p1

    goto :goto_0

    .line 4570
    :cond_0
    const-string v2, "conditionId"

    invoke-static {p0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    return-wide v0

    .line 4571
    :cond_1
    const-string v2, "android.service.notification.ZenModeConfig"

    .line 4572
    invoke-static {v2, p1}, Ldev/colorcc/XpHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    const-string v2, "tryParseCountdownConditionId"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 4571
    invoke-static {p1, v2, p0}, Ldev/colorcc/XpHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    :catchall_0
    move-exception p0

    .line 4574
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "do not disturb end not read: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-wide v0
.end method

.method private findTorch()Z
    .locals 10

    const/4 v0, 0x0

    .line 4717
    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    .line 4718
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_5

    aget-object v5, v2, v4

    .line 4719
    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    .line 4720
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 4721
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    if-eqz v7, :cond_4

    .line 4722
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x1

    if-eq v7, v8, :cond_0

    goto :goto_4

    .line 4723
    :cond_0
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_STRENGTH_MAXIMUM_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 4724
    iput-object v5, p0, Ldev/colorcc/Panel$Sheet;->torchCamera:Ljava/lang/String;

    const/4 v3, 0x2

    if-eqz v2, :cond_2

    .line 4726
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ge v4, v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v8

    :goto_2
    iput v2, p0, Ldev/colorcc/Panel$Sheet;->torchMax:I

    const/4 v4, -0x1

    .line 4727
    iput v4, p0, Ldev/colorcc/Panel$Sheet;->torchLevel:I

    if-ge v2, v3, :cond_3

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_3

    .line 4728
    :cond_3
    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraManager;->getTorchStrengthLevel(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ldev/colorcc/Panel$Sheet;->torchMax:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    :goto_3
    iput v1, p0, Ldev/colorcc/Panel$Sheet;->torchStrength:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v8

    :cond_4
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 4732
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "torch levels missing: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_5
    const/4 v1, 0x0

    .line 4734
    iput-object v1, p0, Ldev/colorcc/Panel$Sheet;->torchCamera:Ljava/lang/String;

    return v0
.end method

.method private from(Landroid/view/View;)V
    .locals 5

    .line 3762
    iput-object p1, p0, Ldev/colorcc/Panel$Sheet;->held:Landroid/view/View;

    .line 3763
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->origin:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/high16 v0, 0x3f800000    # 1.0f

    move-object v1, p1

    :goto_0
    if-eqz v1, :cond_1

    .line 3766
    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    mul-float/2addr v0, v2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    .line 3767
    :cond_1
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 3768
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    const/4 v0, 0x1

    aput p1, v1, v0

    .line 3769
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->origin:[I

    aget v1, p1, v3

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    aget v2, v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v1, v2

    aput v1, p1, v3

    .line 3770
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->origin:[I

    aget v1, p1, v0

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->heldSize:[F

    aget p0, p0, v0

    div-float/2addr p0, v4

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr v1, p0

    aput v1, p1, v0

    return-void
.end method

.method private heading(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 4297
    new-instance v0, Ldev/colorcc/Panel$Row;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/colorcc/Panel$Row;-><init>(Ldev/colorcc/Panel$1;)V

    const/4 v1, 0x1

    .line 4298
    iput-boolean v1, v0, Ldev/colorcc/Panel$Row;->header:Z

    .line 4299
    iput-object p1, v0, Ldev/colorcc/Panel$Row;->name:Ljava/lang/String;

    .line 4300
    iput-object p2, v0, Ldev/colorcc/Panel$Row;->side:Ljava/lang/String;

    .line 4301
    iput-object p3, v0, Ldev/colorcc/Panel$Row;->sideAction:Ljava/lang/Runnable;

    .line 4302
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private headphonesOn()Z
    .locals 5

    .line 4047
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$6800(Ldev/colorcc/Panel;)Landroid/media/AudioManager;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 4048
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    const/4 v4, 0x4

    if-eq v3, v4, :cond_0

    const/16 v4, 0x8

    if-eq v3, v4, :cond_0

    const/16 v4, 0x16

    if-eq v3, v4, :cond_0

    const/16 v4, 0x1a

    if-eq v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private hotspotDevices()I
    .locals 6

    .line 4538
    const-string v0, "hotspotController"

    const-string v1, "mController"

    const-string v2, "mHotspotController"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    .line 4540
    :try_start_0
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    invoke-static {v4, v3}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "getNumConnectedDevices"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4545
    :cond_0
    const-string p0, "hotspot devices not read"

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method private item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;
    .locals 2

    .line 4306
    new-instance v0, Ldev/colorcc/Panel$Row;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/colorcc/Panel$Row;-><init>(Ldev/colorcc/Panel$1;)V

    .line 4307
    iput-object p1, v0, Ldev/colorcc/Panel$Row;->icon:Ljava/lang/String;

    .line 4308
    iput-object p2, v0, Ldev/colorcc/Panel$Row;->name:Ljava/lang/String;

    .line 4309
    iput-object p3, v0, Ldev/colorcc/Panel$Row;->status:Ljava/lang/String;

    .line 4310
    iput-boolean p4, v0, Ldev/colorcc/Panel$Row;->on:Z

    .line 4311
    iput-object p5, v0, Ldev/colorcc/Panel$Row;->action:Ljava/lang/Runnable;

    .line 4312
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method static synthetic lambda$close$29(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 4156
    const-string v0, "removeCallback"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$listOutputs$19(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V
    .locals 1

    .line 3877
    const-string v0, "deselectRoute"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$listOutputs$20(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V
    .locals 1

    .line 3878
    const-string v0, "selectRoute"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$listOutputs$21(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V
    .locals 1

    .line 3879
    const-string v0, "transferTo"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$listSims$40(Landroid/telephony/SubscriptionManager;I)V
    .locals 1

    .line 4485
    :try_start_0
    const-string v0, "setDefaultDataSubId"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 4487
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "data SIM not set: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$listWifi$36(Landroid/net/wifi/ScanResult;Landroid/net/wifi/ScanResult;)I
    .locals 0

    .line 4386
    iget p1, p1, Landroid/net/wifi/ScanResult;->level:I

    iget p0, p0, Landroid/net/wifi/ScanResult;->level:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$listWifi$38(Landroid/net/wifi/WifiManager;)V
    .locals 0

    .line 4406
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z

    return-void
.end method

.method private land()V
    .locals 1

    .line 3738
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->held:Landroid/view/View;

    invoke-static {v0, p0}, Ldev/colorcc/Panel;->access$6500(Ldev/colorcc/Panel;Landroid/view/View;)Ldev/colorcc/Panel$Body;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 3739
    iget-object p0, p0, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x40e00000    # 7.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->kick(F)V

    :cond_0
    return-void
.end method

.method private leave()V
    .locals 1

    const/4 v0, 0x1

    .line 3732
    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->leaving:Z

    .line 3733
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->back:Ldev/colorcc/Panel$Rewind;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Rewind;->start()V

    return-void
.end method

.method private listBluetooth()V
    .locals 11

    .line 4317
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    const/4 v6, 0x0

    if-eqz v1, :cond_6

    .line 4318
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 4322
    :cond_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v7, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4324
    new-instance v1, Ldev/colorcc/Panel$Sheet$25;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$25;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-interface {v7, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 4325
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v2, "paired_devices"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x0

    invoke-direct {p0, v1, v8, v8}, Ldev/colorcc/Panel$Sheet;->heading(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 4326
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 4327
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Sheet;->connected(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v4

    .line 4328
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    :goto_1
    if-eqz v4, :cond_3

    .line 4329
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v5, "connected"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {v3, v5, v10}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    move-object v3, v8

    :goto_2
    new-instance v5, Ldev/colorcc/Panel$Sheet$26;

    invoke-direct {v5, p0, v1, v4}, Ldev/colorcc/Panel$Sheet$26;-><init>(Ldev/colorcc/Panel$Sheet;Landroid/bluetooth/BluetoothDevice;Z)V

    const-string v1, "M17.71,7.71L12,2h-1v7.59L6.41,5 5,6.41 10.59,12 5,17.59 6.41,19 11,14.41V22h1l5.71,-5.71 -4.3,-4.29 4.3,-4.29zM13,5.83l1.88,1.88L13,9.59V5.83zM14.88,16.29L13,18.17v-3.76l1.88,1.88z"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    goto :goto_0

    .line 4331
    :cond_4
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v2, "no_paired"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    :cond_5
    return-void

    .line 4319
    :cond_6
    :goto_3
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v2, "bluetooth_off"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    return-void
.end method

.method private listDnd()V
    .locals 14

    .line 4551
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v1, 0x0

    .line 4552
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getZenMode"

    invoke-static {v0, v3, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v1

    .line 4553
    :goto_0
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->listScroll:Landroid/widget/ScrollView;

    const/16 v5, 0x8

    if-eqz v2, :cond_1

    move v6, v1

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 4554
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->note:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    move v6, v5

    goto :goto_2

    :cond_2
    move v6, v1

    :goto_2
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const-wide/16 v6, 0x0

    if-eqz v2, :cond_3

    .line 4555
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Sheet;->dndEnd(Landroid/app/NotificationManager;)J

    move-result-wide v8

    goto :goto_3

    :cond_3
    move-wide v8, v6

    .line 4556
    :goto_3
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->sub:Landroid/widget/TextView;

    cmp-long v6, v8, v6

    if-lez v6, :cond_4

    move v7, v1

    goto :goto_4

    :cond_4
    move v7, v5

    :goto_4
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    if-lez v6, :cond_5

    .line 4557
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->sub:Landroid/widget/TextView;

    iget-object v7, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v10

    new-instance v11, Ljava/util/Date;

    invoke-direct {v11, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v10, v11}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "off_at"

    invoke-virtual {v7, v9, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    if-nez v2, :cond_6

    goto :goto_9

    :cond_6
    if-gtz v6, :cond_7

    move v2, v1

    goto :goto_5

    .line 4560
    :cond_7
    iget v2, p0, Ldev/colorcc/Panel$Sheet;->dndHours:I

    if-lez v2, :cond_8

    goto :goto_5

    :cond_8
    const/4 v2, -0x1

    :goto_5
    const/4 v4, 0x2

    .line 4561
    filled-new-array {v1, v3, v4, v5}, [I

    move-result-object v4

    move v5, v1

    :goto_6
    const/4 v6, 0x4

    if-ge v5, v6, :cond_b

    aget v6, v4, v5

    .line 4562
    iget-object v7, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    if-nez v6, :cond_9

    const-string v8, "dnd_until_off"

    new-array v9, v1, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_7

    :cond_9
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "hours"

    invoke-virtual {v7, v9, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    :goto_7
    move-object v10, v7

    new-instance v13, Ldev/colorcc/Panel$Sheet$6;

    invoke-direct {v13, p0, v0, v6}, Ldev/colorcc/Panel$Sheet$6;-><init>(Ldev/colorcc/Panel$Sheet;Landroid/app/NotificationManager;I)V

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    move-result-object p0

    if-ne v6, v2, :cond_a

    move v6, v3

    goto :goto_8

    :cond_a
    move v6, v1

    .line 4563
    :goto_8
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, p0, Ldev/colorcc/Panel$Row;->radio:Ljava/lang/Boolean;

    add-int/lit8 v5, v5, 0x1

    move-object p0, v8

    goto :goto_6

    :cond_b
    :goto_9
    return-void
.end method

.method private listHotspot()V
    .locals 15

    const/4 v1, 0x0

    .line 4525
    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getSoftApConfiguration"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 4526
    const-string v2, "getSsid"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v3, "name"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    move-object v3, p0

    :try_start_1
    invoke-direct/range {v3 .. v8}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v9, v3

    .line 4528
    :try_start_2
    iget-object p0, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$7400(Ldev/colorcc/Panel;)Landroid/app/KeyguardManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0

    if-eqz p0, :cond_0

    iget-object p0, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v0, "unlock_to_see"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "getPassphrase"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, p0, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_0
    move-object v11, p0

    if-eqz v11, :cond_1

    .line 4529
    iget-object p0, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v0, "password"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v9 .. v14}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v9, v3

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v9, p0

    :goto_1
    move-object p0, v0

    .line 4531
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hotspot details not read: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 4533
    :cond_1
    :goto_2
    invoke-direct {v9}, Ldev/colorcc/Panel$Sheet;->hotspotDevices()I

    move-result p0

    if-ltz p0, :cond_3

    .line 4534
    iget-object v0, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/4 v2, 0x1

    if-ne p0, v2, :cond_2

    const-string p0, "device_connected"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_2
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "devices_connected"

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_3
    move-object v11, p0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    :cond_3
    return-void
.end method

.method private listOutputs()V
    .locals 17

    move-object/from16 v0, p0

    .line 3835
    iget-object v6, v0, Ldev/colorcc/Panel$Sheet;->outputRouter:Ljava/lang/Object;

    .line 3836
    const-string v7, "no_outputs"

    const/4 v8, 0x0

    if-nez v6, :cond_0

    .line 3837
    iget-object v1, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-array v2, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v7, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    return-void

    .line 3840
    :cond_0
    const-string v1, "getControllers"

    new-array v2, v8, [Ljava/lang/Object;

    invoke-static {v6, v1, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 3841
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 3843
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 3844
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 3845
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v12, 0x1

    if-eqz v2, :cond_1

    const/4 v14, 0x0

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v12

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    :goto_0
    if-eqz v14, :cond_4

    .line 3847
    const-string v1, "getSelectedRoutes"

    new-array v2, v8, [Ljava/lang/Object;

    invoke-static {v14, v1, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 3848
    check-cast v2, Landroid/media/MediaRoute2Info;

    invoke-virtual {v2}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 3850
    :cond_2
    const-string v1, "getSelectableRoutes"

    new-array v2, v8, [Ljava/lang/Object;

    invoke-static {v14, v1, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 3851
    check-cast v2, Landroid/media/MediaRoute2Info;

    invoke-virtual {v2}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 3853
    :cond_3
    const-string v1, "getDeselectableRoutes"

    new-array v2, v8, [Ljava/lang/Object;

    invoke-static {v14, v1, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 3854
    check-cast v2, Landroid/media/MediaRoute2Info;

    invoke-virtual {v2}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v11, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 3857
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " playing, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " can join"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3858
    iget-object v2, v0, Ldev/colorcc/Panel$Sheet;->outputNote:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 3859
    iput-object v1, v0, Ldev/colorcc/Panel$Sheet;->outputNote:Ljava/lang/String;

    .line 3860
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "media output: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 3862
    :cond_5
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 3863
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 3864
    const-string v2, "getAllRoutes"

    new-array v3, v8, [Ljava/lang/Object;

    invoke-static {v6, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 3865
    check-cast v3, Landroid/media/MediaRoute2Info;

    .line 3866
    invoke-virtual {v3}, Landroid/media/MediaRoute2Info;->getName()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_4

    .line 3867
    :cond_7
    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 3870
    :cond_8
    new-instance v1, Ldev/colorcc/Panel$Sheet$19;

    invoke-direct {v1, v0, v9}, Ldev/colorcc/Panel$Sheet$19;-><init>(Ldev/colorcc/Panel$Sheet;Ljava/util/Set;)V

    invoke-interface {v15, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 3871
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/MediaRoute2Info;

    .line 3872
    invoke-virtual {v1}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 3873
    invoke-virtual {v1}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    move v2, v12

    goto :goto_6

    :cond_9
    move v2, v8

    :goto_6
    if-eqz v4, :cond_a

    .line 3874
    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v3

    if-le v3, v12, :cond_a

    invoke-virtual {v1}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 3877
    new-instance v3, Ldev/colorcc/Panel$Sheet$20;

    invoke-direct {v3, v14, v1}, Ldev/colorcc/Panel$Sheet$20;-><init>(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V

    goto :goto_7

    :cond_a
    if-eqz v2, :cond_b

    .line 3878
    new-instance v3, Ldev/colorcc/Panel$Sheet$21;

    invoke-direct {v3, v14, v1}, Ldev/colorcc/Panel$Sheet$21;-><init>(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V

    goto :goto_7

    :cond_b
    if-eqz v4, :cond_c

    const/4 v3, 0x0

    goto :goto_7

    .line 3879
    :cond_c
    new-instance v3, Ldev/colorcc/Panel$Sheet$22;

    invoke-direct {v3, v6, v1}, Ldev/colorcc/Panel$Sheet$22;-><init>(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V

    .line 3880
    :goto_7
    invoke-virtual {v1}, Landroid/media/MediaRoute2Info;->getType()I

    move-result v5

    invoke-direct {v0, v5}, Ldev/colorcc/Panel$Sheet;->outputIcon(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Landroid/media/MediaRoute2Info;->getName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v4, :cond_d

    iget-object v2, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v12, "connected"

    new-array v13, v8, [Ljava/lang/Object;

    invoke-virtual {v2, v12, v13}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_8

    :cond_d
    if-eqz v2, :cond_e

    iget-object v2, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v12, "add"

    new-array v13, v8, [Ljava/lang/Object;

    invoke-virtual {v2, v12, v13}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_8

    :cond_e
    const/4 v2, 0x0

    :goto_8
    if-nez v3, :cond_f

    move-object v3, v2

    move-object v2, v1

    move-object v1, v5

    const/4 v5, 0x0

    goto :goto_9

    .line 3881
    :cond_f
    new-instance v12, Ldev/colorcc/Panel$Sheet$23;

    invoke-direct {v12, v0, v3}, Ldev/colorcc/Panel$Sheet$23;-><init>(Ldev/colorcc/Panel$Sheet;Ljava/lang/Runnable;)V

    move-object v3, v2

    move-object v2, v1

    move-object v1, v5

    move-object v5, v12

    .line 3880
    :goto_9
    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    move-result-object v1

    .line 3884
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v1, Ldev/colorcc/Panel$Row;->radio:Ljava/lang/Boolean;

    const/4 v12, 0x1

    goto/16 :goto_5

    .line 3886
    :cond_10
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    iget-object v1, v0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-array v2, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v7, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    :cond_11
    return-void
.end method

.method private listSims()V
    .locals 13

    .line 4473
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/telephony/SubscriptionManager;

    .line 4474
    invoke-virtual {v6}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    const/4 v7, 0x0

    if-eqz v1, :cond_5

    .line 4475
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_3

    .line 4479
    :cond_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v8

    .line 4480
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/telephony/SubscriptionInfo;

    .line 4481
    invoke-virtual {v10}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    const/4 v11, 0x1

    if-ne v1, v8, :cond_1

    move v12, v11

    goto :goto_1

    :cond_1
    move v12, v7

    :goto_1
    const/4 v2, 0x0

    if-eqz v12, :cond_2

    move-object v5, v2

    goto :goto_2

    .line 4483
    :cond_2
    new-instance v3, Ldev/colorcc/Panel$Sheet$29;

    invoke-direct {v3, p0, v6, v1}, Ldev/colorcc/Panel$Sheet$29;-><init>(Ldev/colorcc/Panel$Sheet;Landroid/telephony/SubscriptionManager;I)V

    move-object v5, v3

    .line 4490
    :goto_2
    invoke-virtual {v10}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v12, :cond_3

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->usage:Ljava/lang/String;

    :cond_3
    move-object v3, v2

    const/4 v4, 0x0

    move-object v2, v1

    const/4 v1, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    move-result-object v1

    .line 4491
    invoke-virtual {v10}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v2

    add-int/2addr v2, v11

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldev/colorcc/Panel$Row;->badge:Ljava/lang/String;

    .line 4492
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v1, Ldev/colorcc/Panel$Row;->radio:Ljava/lang/Boolean;

    goto :goto_0

    :cond_4
    return-void

    .line 4476
    :cond_5
    :goto_3
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v2, "no_sim"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    return-void
.end method

.method private listWifi()V
    .locals 15

    .line 4376
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 4377
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 4378
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v1, "wifi_off"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    return-void

    :cond_0
    move-object v9, p0

    .line 4381
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v9, p0}, Ldev/colorcc/Panel$Sheet;->ssid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 4382
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 4383
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 4384
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {v9, v5}, Ldev/colorcc/Panel$Sheet;->ssid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 4385
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4386
    new-instance v4, Ldev/colorcc/Panel$Sheet$8;

    invoke-direct {v4}, Ldev/colorcc/Panel$Sheet$8;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 4388
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4389
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    .line 4390
    iget-object v6, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-direct {v9, v6}, Ldev/colorcc/Panel$Sheet;->ssid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 4391
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v4, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 4393
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4394
    invoke-interface {v3, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3, v2, p0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 4395
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xc

    if-le v5, v6, :cond_5

    invoke-interface {v3, v2, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    .line 4398
    :cond_5
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v2

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v11, v7

    check-cast v11, Ljava/lang/String;

    .line 4399
    invoke-virtual {v11, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 4400
    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-nez v13, :cond_6

    if-nez v7, :cond_6

    goto :goto_2

    :cond_6
    const/4 v10, 0x0

    if-nez v6, :cond_7

    .line 4402
    iget-object v6, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v12, "saved_networks"

    new-array v14, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v12, v14}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v9, v6, v10, v10}, Ldev/colorcc/Panel$Sheet;->heading(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_7
    if-eqz v13, :cond_8

    .line 4404
    iget-object v6, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v12, "connected"

    new-array v14, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v12, v14}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object v12, v6

    goto :goto_3

    :cond_8
    move-object v12, v10

    :goto_3
    if-eqz v13, :cond_9

    goto :goto_4

    :cond_9
    new-instance v10, Ldev/colorcc/Panel$Sheet$9;

    invoke-direct {v10, v9, v0, v11, v7}, Ldev/colorcc/Panel$Sheet$9;-><init>(Ldev/colorcc/Panel$Sheet;Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V

    :goto_4
    move-object v14, v10

    const-string v10, "M1,9l2,2c4.97,-4.97 13.03,-4.97 18,0l2,-2C16.93,2.93 7.08,2.93 1,9zM9,17l3,3 3,-3c-1.65,-1.66 -4.34,-1.66 -6,0zM5,13l2,2c2.76,-2.76 7.24,-2.76 10,0l2,-2C15.14,9.14 8.87,9.14 5,13z"

    invoke-direct/range {v9 .. v14}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    move-result-object v6

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/ScanResult;

    invoke-direct {v9, v6, v7}, Ldev/colorcc/Panel$Sheet;->mark(Ldev/colorcc/Panel$Row;Landroid/net/wifi/ScanResult;)V

    move v6, v8

    goto :goto_2

    .line 4406
    :cond_a
    iget-object v5, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v6, "other_networks"

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v7, "refresh"

    new-array v10, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v7, v10}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ldev/colorcc/Panel$Sheet$10;

    invoke-direct {v7, v0}, Ldev/colorcc/Panel$Sheet$10;-><init>(Landroid/net/wifi/WifiManager;)V

    invoke-direct {v9, v5, v6, v7}, Ldev/colorcc/Panel$Sheet;->heading(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 4408
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v5, v2

    :cond_b
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Ljava/lang/String;

    .line 4409
    invoke-virtual {v11, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b

    invoke-interface {v1, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_5

    .line 4411
    :cond_c
    new-instance v14, Ldev/colorcc/Panel$Sheet$11;

    invoke-direct {v14, v9, v0, v11}, Ldev/colorcc/Panel$Sheet$11;-><init>(Ldev/colorcc/Panel$Sheet;Landroid/net/wifi/WifiManager;Ljava/lang/String;)V

    const-string v10, "M1,9l2,2c4.97,-4.97 13.03,-4.97 18,0l2,-2C16.93,2.93 7.08,2.93 1,9zM9,17l3,3 3,-3c-1.65,-1.66 -4.34,-1.66 -6,0zM5,13l2,2c2.76,-2.76 7.24,-2.76 10,0l2,-2C15.14,9.14 8.87,9.14 5,13z"

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v14}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    move-result-object v5

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/ScanResult;

    invoke-direct {v9, v5, v6}, Ldev/colorcc/Panel$Sheet;->mark(Ldev/colorcc/Panel$Row;Landroid/net/wifi/ScanResult;)V

    move v5, v8

    goto :goto_5

    :cond_d
    if-nez v5, :cond_e

    .line 4413
    iget-object p0, v9, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v0, "searching"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Ldev/colorcc/Panel$Sheet;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/colorcc/Panel$Row;

    :cond_e
    return-void
.end method

.method private mark(Ldev/colorcc/Panel$Row;Landroid/net/wifi/ScanResult;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 4422
    :cond_0
    iget-object p0, p2, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    iget-object p0, p2, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    .line 4423
    :goto_0
    const-string v0, "WEP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "PSK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "SAE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "EAP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p0, 0x1

    :goto_2
    iput-boolean p0, p1, Ldev/colorcc/Panel$Row;->lock:Z

    .line 4424
    invoke-virtual {p2}, Landroid/net/wifi/ScanResult;->getWifiStandard()I

    move-result p0

    const/16 v0, 0x8

    if-ne p0, v0, :cond_4

    .line 4425
    const-string p0, "7"

    goto :goto_3

    :cond_4
    const/4 v0, 0x6

    if-ne p0, v0, :cond_6

    .line 4426
    iget p0, p2, Landroid/net/wifi/ScanResult;->frequency:I

    const/16 p2, 0x1725

    if-lt p0, p2, :cond_5

    const-string p0, "6E"

    goto :goto_3

    :cond_5
    const-string p0, "6"

    goto :goto_3

    :cond_6
    const/4 p0, 0x0

    :goto_3
    iput-object p0, p1, Ldev/colorcc/Panel$Row;->standard:Ljava/lang/String;

    return-void
.end method

.method private onTorch(F)V
    .locals 4

    const v0, 0x3cf5c28f    # 0.03f

    cmpg-float v0, p1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_0

    move p1, v1

    goto :goto_0

    .line 4740
    :cond_0
    iget v0, p0, Ldev/colorcc/Panel$Sheet;->torchMax:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 4741
    :goto_0
    iget v0, p0, Ldev/colorcc/Panel$Sheet;->torchLevel:I

    if-eq p1, v0, :cond_5

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->torchCamera:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_1

    .line 4742
    :cond_1
    iput p1, p0, Ldev/colorcc/Panel$Sheet;->torchLevel:I

    if-lez p1, :cond_2

    int-to-float v0, p1

    .line 4743
    iget v3, p0, Ldev/colorcc/Panel$Sheet;->torchMax:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    iput v0, p0, Ldev/colorcc/Panel$Sheet;->torchStrength:F

    .line 4745
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v3, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    if-gtz p1, :cond_3

    .line 4746
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->torchCamera:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    return-void

    .line 4747
    :cond_3
    iget v1, p0, Ldev/colorcc/Panel$Sheet;->torchMax:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4748
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->torchCamera:Ljava/lang/String;

    const/4 v3, 0x2

    if-ge v1, v3, :cond_4

    .line 4747
    :try_start_1
    invoke-virtual {v0, p0, v2}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    return-void

    .line 4748
    :cond_4
    invoke-virtual {v0, p0, p1}, Landroid/hardware/camera2/CameraManager;->turnOnTorchWithStrengthLevel(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 4750
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "torch not set: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private only(Landroid/view/View;)V
    .locals 5

    const/4 v0, 0x5

    .line 3718
    new-array v1, v0, [Landroid/view/View;

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->volumes:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->extras:Landroid/widget/LinearLayout;

    aput-object v4, v1, v2

    const/4 v2, 0x2

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->listScroll:Landroid/widget/ScrollView;

    aput-object v4, v1, v2

    const/4 v2, 0x3

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->note:Landroid/widget/LinearLayout;

    aput-object v4, v1, v2

    const/4 v2, 0x4

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->torchMenu:Landroid/widget/LinearLayout;

    aput-object p0, v1, v2

    move p0, v3

    :goto_0
    if-ge p0, v0, :cond_1

    aget-object v2, v1, p0

    if-ne v2, p1, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private openTileSettings()V
    .locals 9

    .line 4755
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    if-eqz v0, :cond_0

    .line 4756
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->outputPackage:Ljava/lang/String;

    invoke-static {v0, p0}, Ldev/colorcc/Panel;->access$7600(Ldev/colorcc/Panel;Ljava/lang/String;)V

    return-void

    .line 4759
    :cond_0
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    if-eqz v0, :cond_1

    .line 4760
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v0, "android.settings.SOUND_SETTINGS"

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$7700(Ldev/colorcc/Panel;Ljava/lang/String;)V

    return-void

    .line 4763
    :cond_1
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-eqz v0, :cond_2

    .line 4764
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v0, "android.settings.DISPLAY_SETTINGS"

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$7700(Ldev/colorcc/Panel;Ljava/lang/String;)V

    return-void

    .line 4767
    :cond_2
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getLongClickIntent"

    invoke-static {v0, v2, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 4768
    :goto_0
    instance-of v1, v0, Landroid/content/Intent;

    if-eqz v1, :cond_4

    .line 4769
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Landroid/content/Intent;

    check-cast v0, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-static {p0, v1}, Ldev/colorcc/Panel;->access$7800(Ldev/colorcc/Panel;Landroid/content/Intent;)V

    return-void

    .line 4774
    :cond_4
    const-string v7, "android.settings.ZEN_MODE_PRIORITY_SETTINGS"

    const/4 v8, 0x0

    const/4 v2, 0x0

    const-string v3, "android.settings.WIFI_SETTINGS"

    const-string v4, "android.settings.BLUETOOTH_SETTINGS"

    const-string v5, "android.settings.DATA_USAGE_SETTINGS"

    const-string v6, "android.settings.WIRELESS_SETTINGS"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    .line 4776
    iget v1, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_5

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$7700(Ldev/colorcc/Panel;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private outputIcon(I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1

    const/4 p0, 0x3

    if-eq p1, p0, :cond_0

    const/4 p0, 0x4

    if-eq p1, p0, :cond_0

    const/16 p0, 0x8

    if-eq p1, p0, :cond_0

    const/16 p0, 0x1a

    if-eq p1, p0, :cond_0

    const/16 p0, 0x16

    if-eq p1, p0, :cond_0

    const/16 p0, 0x17

    if-eq p1, p0, :cond_0

    .line 3905
    const-string p0, "M21,3H3C1.9,3 1,3.9 1,5v3h2V5h18v14h-7v2h7c1.1,0 2,-0.9 2,-2V5C23,3.9 22.1,3 21,3zM1,18v3h3C4,19.34 2.66,18 1,18zM1,14v2c2.76,0 5,2.24 5,5h2C8,17.13 4.87,14 1,14zM1,10v2c4.97,0 9,4.03 9,9h2C12,14.92 7.07,10 1,10z"

    return-object p0

    .line 3903
    :cond_0
    const-string p0, "M12,3c-4.97,0 -9,4.03 -9,9v7c0,1.1 0.9,2 2,2h4v-8H5v-1c0,-3.87 3.13,-7 7,-7s7,3.13 7,7v1h-4v8h4c1.1,0 2,-0.9 2,-2v-7c0,-4.97 -4.03,-9 -9,-9z"

    return-object p0

    .line 3896
    :cond_1
    const-string p0, "M16.5,3h-9C6.67,3 6,3.67 6,4.5v15c0,0.83 0.67,1.5 1.5,1.5h9c0.83,0 1.5,-0.67 1.5,-1.5v-15c0,-0.83 -0.67,-1.5 -1.5,-1.5zM16,19H8V5h8v14z"

    return-object p0
.end method

.method private outputRank(Landroid/media/MediaRoute2Info;Ljava/util/Set;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/MediaRoute2Info;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 3890
    invoke-virtual {p1}, Landroid/media/MediaRoute2Info;->getType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private pickStream(IZ)V
    .locals 5

    .line 4004
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->STREAMS:[I

    aget v0, v0, p1

    iput v0, p0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    const/4 v0, 0x0

    move v1, v0

    .line 4005
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->STREAMS:[I

    array-length v2, v2

    if-ge v1, v2, :cond_4

    .line 4007
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->streamButtons:[Ldev/colorcc/Panel$Disc;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz p2, :cond_1

    .line 4006
    aget-object v2, v2, v1

    iget-object v2, v2, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    if-ne v1, p1, :cond_0

    goto :goto_1

    :cond_0
    move v3, v4

    :goto_1
    invoke-virtual {v2, v3}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_3

    .line 4007
    :cond_1
    aget-object v2, v2, v1

    iget-object v2, v2, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    if-ne v1, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-virtual {v2, v3}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 4008
    :goto_3
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->streamButtons:[Ldev/colorcc/Panel$Disc;

    aget-object v2, v2, v1

    if-ne v1, p1, :cond_3

    const/4 v3, 0x1

    goto :goto_4

    :cond_3
    move v3, v0

    :goto_4
    invoke-virtual {v2, v3}, Ldev/colorcc/Panel$Disc;->setSelected(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4010
    :cond_4
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->loudIcon:Landroid/widget/ImageView;

    iget v0, p0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->STREAM_ICONS:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_5

    .line 4011
    :cond_5
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->headphonesOn()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->headphones:Landroid/graphics/drawable/Drawable;

    goto :goto_5

    :cond_6
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->speaker:Landroid/graphics/drawable/Drawable;

    .line 4010
    :goto_5
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4012
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->loud:Ldev/colorcc/Slider;

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->streamButtons:[Ldev/colorcc/Panel$Disc;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ldev/colorcc/Panel$Disc;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldev/colorcc/Slider;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 4013
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1700(Ldev/colorcc/Panel;)V

    return-void
.end method

.method private radio(Landroid/content/Context;Z)Landroid/view/View;
    .locals 4

    .line 4698
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 4699
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 4700
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 4709
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    if-eqz p2, :cond_0

    const p2, -0xea9a18

    .line 4702
    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 4703
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 4704
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 p2, -0x1

    .line 4705
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 4706
    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4707
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 p2, 0x40e00000    # 7.0f

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    invoke-virtual {v2, p1, v1, v3, p0}, Landroid/widget/ImageView;->setPadding(IIII)V

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3fc00000    # 1.5f

    .line 4709
    invoke-static {p1, p0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    const p1, -0x7f000001

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 4711
    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private readUsage()Ljava/lang/String;
    .locals 11

    .line 4499
    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/app/usage/NetworkStatsManager;

    .line 4500
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 4501
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    const/16 v1, 0xb

    const/4 v3, 0x0

    .line 4502
    invoke-virtual {v0, v1, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 4503
    invoke-virtual {v0, v1, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 4504
    invoke-virtual {v0, v1, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 4505
    invoke-virtual {v0, v1, v3}, Ljava/util/Calendar;->set(II)V

    .line 4506
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    const/4 v1, 0x5

    const/4 v7, 0x1

    .line 4507
    invoke-virtual {v0, v1, v7}, Ljava/util/Calendar;->set(II)V

    .line 4508
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    .line 4509
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v9, "data_used"

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v10

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Panel$Sheet;->used(Landroid/app/usage/NetworkStatsManager;JJ)J

    move-result-wide v3

    invoke-static {v10, v3, v4}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p0

    .line 4510
    invoke-virtual {v1}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v10

    move-wide v3, v7

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Panel$Sheet;->used(Landroid/app/usage/NetworkStatsManager;JJ)J

    move-result-wide v1

    invoke-static {v10, v1, v2}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    .line 4509
    invoke-virtual {v0, v9, p0}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 4512
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "data usage not read: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private refreshList()V
    .locals 6

    .line 4271
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 4272
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 4274
    :try_start_0
    iget v1, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->listBluetooth()V

    goto :goto_0

    :cond_1
    if-ne v1, v0, :cond_2

    .line 4275
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->listWifi()V

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 4276
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->listSims()V

    goto :goto_0

    :cond_3
    const/4 v2, 0x4

    if-ne v1, v2, :cond_4

    .line 4277
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->listHotspot()V

    goto :goto_0

    :cond_4
    const/4 v2, 0x5

    if-ne v1, v2, :cond_5

    .line 4278
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->listDnd()V

    goto :goto_0

    :cond_5
    const/4 v2, 0x7

    if-ne v1, v2, :cond_6

    .line 4279
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->listOutputs()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 4281
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "menu not listed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 4283
    :cond_6
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 4284
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/colorcc/Panel$Row;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 4286
    :cond_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->shownRows:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_4

    .line 4287
    :cond_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$Sheet;->shownRows:Ljava/lang/String;

    .line 4288
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v1, 0x0

    move v2, v1

    .line 4289
    :goto_2
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 4290
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/colorcc/Panel$Row;

    .line 4291
    iget-boolean v4, v3, Ldev/colorcc/Panel$Row;->header:Z

    if-nez v4, :cond_9

    add-int/lit8 v4, v2, 0x1

    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_9

    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->rows:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/colorcc/Panel$Row;

    iget-boolean v4, v4, Ldev/colorcc/Panel$Row;->header:Z

    if-nez v4, :cond_9

    move v4, v0

    goto :goto_3

    :cond_9
    move v4, v1

    .line 4292
    :goto_3
    invoke-direct {p0, v3, v4}, Ldev/colorcc/Panel$Sheet;->addRow(Ldev/colorcc/Panel$Row;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_a
    :goto_4
    return-void
.end method

.method private render(Ljava/lang/Object;)V
    .locals 6

    if-eqz p1, :cond_8

    .line 4228
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 4229
    :cond_0
    invoke-static {p1}, Ldev/colorcc/Panel;->access$7100(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 4231
    :goto_0
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->toggle:Ldev/colorcc/Panel$Toggle;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    invoke-virtual {v3, v0, v4}, Ldev/colorcc/Panel$Toggle;->set(ZZ)V

    .line 4232
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->toggle:Ldev/colorcc/Panel$Toggle;

    if-eqz p1, :cond_3

    move p1, v1

    goto :goto_2

    :cond_3
    move p1, v2

    :goto_2
    invoke-virtual {v3, p1}, Ldev/colorcc/Panel$Toggle;->setEnabled(Z)V

    .line 4233
    iget p1, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    const/4 v3, 0x6

    if-ne p1, v3, :cond_7

    .line 4234
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->torchLabel:Landroid/widget/TextView;

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    if-eqz v0, :cond_4

    const-string v4, "torch_on"

    goto :goto_3

    :cond_4
    const-string v4, "torch_off"

    :goto_3
    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4235
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->beam:Ldev/colorcc/Panel$TorchBeam;

    invoke-virtual {p1}, Ldev/colorcc/Panel$TorchBeam;->held()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->beam:Ldev/colorcc/Panel$TorchBeam;

    if-eqz v0, :cond_5

    iget v0, p0, Ldev/colorcc/Panel$Sheet;->torchStrength:F

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getVisibility()I

    move-result p0

    if-nez p0, :cond_6

    goto :goto_5

    :cond_6
    move v1, v2

    :goto_5
    invoke-virtual {p1, v0, v1}, Ldev/colorcc/Panel$TorchBeam;->set(FZ)V

    return-void

    .line 4239
    :cond_7
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->refreshList()V

    :cond_8
    :goto_6
    return-void
.end method

.method private roundSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/colorcc/Panel$Disc;
    .locals 7

    .line 3955
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 3956
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3957
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x0

    .line 3958
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 3959
    new-instance v3, Ldev/colorcc/Panel$Disc;

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v3, v4, p1, v5}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    .line 3960
    iget-object v4, v3, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-static {p3}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v4, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3961
    new-instance p3, Ldev/colorcc/Panel$Sheet$49;

    invoke-direct {p3, p0, p5}, Ldev/colorcc/Panel$Sheet$49;-><init>(Ldev/colorcc/Panel$Sheet;Ljava/lang/Runnable;)V

    invoke-virtual {v3, p3}, Ldev/colorcc/Panel$Disc;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3962
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p5, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x42680000    # 58.0f

    invoke-static {p5, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p5

    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {p3, p5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3963
    iget-object p3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/4 p5, -0x1

    const/4 v4, 0x2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p3, p1, v5, p5, v4}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p3

    .line 3964
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3965
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 3966
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 3967
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {p5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3968
    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    iput v5, p5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3969
    invoke-virtual {v0, p3, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3970
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x41300000    # 11.0f

    const p5, -0x4c000001

    invoke-static {p0, p1, p3, p5, v1}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p0

    .line 3971
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 3972
    invoke-virtual {v3, p0}, Ldev/colorcc/Panel$Disc;->setTag(Ljava/lang/Object;)V

    .line 3973
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3974
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v4, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p0, 0xa

    const/16 p1, 0x20

    .line 3975
    invoke-virtual {p4, p0, p1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ldev/colorcc/Panel$Disc;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v3
.end method

.method private setDnd(Landroid/app/NotificationManager;I)V
    .locals 6

    .line 4581
    iput p2, p0, Ldev/colorcc/Panel$Sheet;->dndHours:I

    const/4 p0, 0x0

    if-nez p2, :cond_0

    goto :goto_0

    .line 4582
    :cond_0
    const-string v0, "android.service.notification.ZenModeConfig"

    .line 4583
    invoke-static {v0, p0}, Ldev/colorcc/XpHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 4584
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    int-to-long v2, p2

    const-wide/32 v4, 0x36ee80

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 4582
    const-string v0, "toCountdownConditionId"

    invoke-static {p0, v0, p2}, Ldev/colorcc/XpHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    const/4 p2, 0x3

    .line 4585
    new-array p2, p2, [Ljava/lang/Class;

    const/4 v0, 0x0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, p2, v0

    const-class v0, Landroid/net/Uri;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    const/4 v0, 0x2

    const-class v2, Ljava/lang/String;

    aput-object v2, p2, v0

    .line 4586
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "ColorCC"

    filled-new-array {v0, p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    .line 4585
    const-string v0, "setZenMode"

    invoke-static {p1, v0, p2, p0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private showLoudness(F)V
    .locals 4

    .line 4063
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 4064
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->loudHeading:Landroid/widget/TextView;

    if-nez v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "volume"

    invoke-virtual {v0, v3, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4066
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->loudIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    const v0, 0x461c4000    # 10000.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    return-void
.end method

.method private showSilentIcon(Z)V
    .locals 1

    .line 4099
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->silentShown:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 4100
    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$Sheet;->silentShown:Ljava/lang/Boolean;

    .line 4101
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->silent:Ldev/colorcc/Panel$Disc;

    iget-object p0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    const-string p1, "M16.5,12c0,-1.77 -1.02,-3.29 -2.5,-4.03v2.21l2.45,2.45c0.03,-0.2 0.05,-0.41 0.05,-0.63zM19,12c0,0.94 -0.2,1.82 -0.54,2.64l1.51,1.51C20.63,14.91 21,13.5 21,12c0,-4.28 -2.99,-7.86 -7,-8.77v2.06c2.89,0.86 5,3.54 5,6.71zM4.27,3L3,4.27 7.73,9H3v6h4l5,5v-6.73l4.25,4.25c-0.67,0.52 -1.42,0.93 -2.25,1.18v2.06c1.38,-0.31 2.63,-0.95 3.69,-1.81L19.73,21 21,19.73l-9,-9L4.27,3zM12,4L9.91,6.09 12,8.18V4z"

    goto :goto_0

    :cond_1
    const-string p1, "M18,16v-5c0,-3.07 -1.63,-5.64 -4.5,-6.32V4c0,-0.83 -0.67,-1.5 -1.5,-1.5s-1.5,0.67 -1.5,1.5v0.68C7.64,5.36 6,7.92 6,11v5l-2,2v1h16v-1l-2,-2zM12,22c1.1,0 2,-0.9 2,-2h-4c0,1.1 0.9,2 2,2z"

    :goto_0
    invoke-static {p1}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private showSun(F)V
    .locals 2

    .line 4071
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    .line 4072
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->sun:Landroid/widget/ImageView;

    const/high16 v1, 0x42f00000    # 120.0f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 4073
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->sun:Landroid/widget/ImageView;

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr p1, v1

    const v1, 0x3f4ccccd    # 0.8f

    add-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 4074
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->sun:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setScaleY(F)V

    return-void
.end method

.method private showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V
    .locals 6

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p3, :cond_1

    .line 4017
    iget-object p3, p1, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p3, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_2

    .line 4018
    :cond_1
    iget-object p3, p1, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    invoke-virtual {p3, v0}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 4019
    :goto_2
    invoke-virtual {p1}, Ldev/colorcc/Panel$Disc;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v1, "on"

    const-string v2, "off"

    if-eqz p2, :cond_3

    move-object v3, v1

    goto :goto_3

    :cond_3
    move-object v3, v2

    :goto_3
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4020
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    if-eqz p2, :cond_4

    goto :goto_4

    :cond_4
    move-object v1, v2

    :goto_4
    new-array p2, v4, [Ljava/lang/Object;

    invoke-virtual {p0, v1, p2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ldev/colorcc/Panel$Disc;->setStateDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private ssid(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_2

    .line 4430
    const-string p0, "<unknown ssid>"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 4431
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_1

    const-string p0, "\""

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1

    .line 4430
    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private startOutputScan()V
    .locals 5

    const-string v0, "outputs not scanned, the known ones only: "

    const/4 v1, 0x0

    .line 3808
    iput-object v1, p0, Ldev/colorcc/Panel$Sheet;->outputRouter:Ljava/lang/Object;

    .line 3809
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->outputPackage:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    .line 3811
    :cond_0
    :try_start_0
    const-class v1, Landroid/media/MediaRouter2;

    const-string v2, "getInstance"

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->outputPackage:Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ldev/colorcc/XpHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 3812
    iput-object v1, p0, Ldev/colorcc/Panel$Sheet;->outputRouter:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3814
    :try_start_1
    const-string p0, "startScan"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 3816
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 3819
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "outputs not read: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private stopOutputScan()V
    .locals 2

    .line 3824
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->outputRouter:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 3825
    iput-object v1, p0, Ldev/colorcc/Panel$Sheet;->outputRouter:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_0

    .line 3828
    :cond_0
    :try_start_0
    const-string p0, "stopScan"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private streamButton(Landroid/content/Context;Landroid/widget/LinearLayout;I)Ldev/colorcc/Panel$Disc;
    .locals 10

    .line 3981
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 3982
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3983
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x0

    .line 3984
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 3985
    new-instance v3, Ldev/colorcc/Panel$Disc;

    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v3, v4, p1, v5}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    .line 3986
    iget-object v4, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v5, "media"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v6, "ringtone"

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v7, "notifications"

    new-array v8, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v7, v8}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v8, "system"

    new-array v9, v2, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v9}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    .line 3987
    iget-object v5, v3, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    iget-object v6, p0, Ldev/colorcc/Panel$Sheet;->STREAM_ICONS:[Ljava/lang/String;

    aget-object v6, v6, p3

    invoke-static {v6}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3988
    aget-object v5, v4, p3

    invoke-virtual {v3, v5}, Ldev/colorcc/Panel$Disc;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3989
    new-instance v5, Ldev/colorcc/Panel$Sheet$45;

    invoke-direct {v5, p0, p3}, Ldev/colorcc/Panel$Sheet$45;-><init>(Ldev/colorcc/Panel$Sheet;I)V

    invoke-virtual {v3, v5}, Ldev/colorcc/Panel$Disc;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3990
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x42380000    # 46.0f

    invoke-static {v6, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    iget-object v8, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v8, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3991
    iget-object v5, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v6, 0x41300000    # 11.0f

    const/4 v7, -0x1

    invoke-static {v5, p1, v6, v7, v1}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 3992
    aget-object p3, v4, p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3993
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 3994
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 3995
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p3, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3996
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3997
    invoke-virtual {v0, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3998
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private used(Landroid/app/usage/NetworkStatsManager;JJ)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 4518
    invoke-virtual/range {v0 .. v6}, Landroid/app/usage/NetworkStatsManager;->querySummaryForDevice(ILjava/lang/String;JJ)Landroid/app/usage/NetworkStats$Bucket;

    move-result-object p0

    .line 4519
    invoke-virtual {p0}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide p1

    invoke-virtual {p0}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide p3

    add-long/2addr p1, p3

    return-wide p1
.end method

.method private watchList()V
    .locals 7

    .line 4243
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 4244
    iget v0, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    const/4 v1, 0x2

    const/4 v6, 0x1

    if-ne v0, v1, :cond_0

    .line 4245
    const-string v0, "android.bluetooth.device.action.ACL_CONNECTED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4246
    const-string v0, "android.bluetooth.device.action.ACL_DISCONNECTED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4247
    const-string v0, "android.bluetooth.device.action.BOND_STATE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4248
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-ne v0, v6, :cond_1

    .line 4250
    const-string v0, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4251
    const-string v0, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4252
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4253
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$47;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$47;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    .line 4255
    iput-object v0, p0, Ldev/colorcc/Panel$Sheet;->usage:Ljava/lang/String;

    .line 4256
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Ldev/colorcc/Panel$Sheet$48;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$48;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 4264
    :cond_2
    :goto_0
    invoke-virtual {v2}, Landroid/content/IntentFilter;->countActions()I

    move-result v0

    if-lez v0, :cond_3

    .line 4265
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->listReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v4

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 4266
    iput-boolean v6, p0, Ldev/colorcc/Panel$Sheet;->listWatched:Z

    :cond_3
    return-void
.end method

.method private wifiTap(Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 4439
    :try_start_0
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    const-string v3, "accessPointController"

    .line 4440
    invoke-static {v2, v3}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "mWifiPickerTracker"

    .line 4439
    invoke-static {v2, v3}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 4441
    const-string v3, "getWifiEntries"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v3, v1

    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 4442
    const-string v5, "getSsid"

    new-array v6, v0, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_0

    move-object v3, v4

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catchall_1
    move-exception p2

    move-object v3, v1

    .line 4445
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "wifi entries not read from SystemUI: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 4447
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "wifi connect "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v3, :cond_2

    const-string v2, "via SystemUI"

    goto :goto_2

    :cond_2
    const-string v2, "direct"

    :goto_2
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", saved "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    if-eqz p3, :cond_3

    move v4, v2

    goto :goto_3

    :cond_3
    move v4, v0

    :goto_3
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 4448
    const-string p2, "isSaved"

    if-eqz v3, :cond_6

    .line 4449
    const-string v4, "getSecurity"

    new-array v5, v0, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_4

    :cond_4
    move v2, v0

    .line 4450
    :goto_4
    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v3, p2, v4}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_5

    if-eqz v2, :cond_6

    :cond_5
    const-string v2, "shouldEditBeforeConnect"

    new-array v4, v0, [Ljava/lang/Object;

    .line 4451
    invoke-static {v3, v2, v4}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_6

    .line 4452
    const-string v2, "canConnect"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v3, v2, v4}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 4453
    const-string p0, "connect"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3, p0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_6
    if-eqz p3, :cond_8

    if-eqz v3, :cond_7

    .line 4457
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v3, p2, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_8

    :cond_7
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->connectWifi(Landroid/net/wifi/WifiManager;I)V

    goto :goto_5

    .line 4458
    :cond_8
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->openTileSettings()V

    :goto_5
    return-void
.end method


# virtual methods
.method close()V
    .locals 5

    .line 4147
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4153
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_1

    return-void

    .line 4155
    :cond_1
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->watch:Ldev/colorcc/Panel$Bound;

    iget-object v2, v2, Ldev/colorcc/Panel$Bound;->callback:Ljava/lang/Object;

    .line 4156
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v4, Ldev/colorcc/Panel$Sheet$4;

    invoke-direct {v4, v0, v2}, Ldev/colorcc/Panel$Sheet$4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 4157
    iput-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    .line 4158
    iput-object v0, p0, Ldev/colorcc/Panel$Sheet;->watch:Ldev/colorcc/Panel$Bound;

    const/4 v0, 0x1

    .line 4159
    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->leaving:Z

    .line 4160
    const-string v0, ""

    iput-object v0, p0, Ldev/colorcc/Panel$Sheet;->shownRows:Ljava/lang/String;

    .line 4161
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->listWatched:Z

    if-eqz v0, :cond_2

    .line 4162
    iput-boolean v1, p0, Ldev/colorcc/Panel$Sheet;->listWatched:Z

    .line 4163
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$5;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$5;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 4165
    :cond_2
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->leave()V

    return-void

    .line 4148
    :cond_3
    :goto_0
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    if-eqz v0, :cond_4

    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->stopOutputScan()V

    .line 4149
    :cond_4
    iput-boolean v1, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    iput-boolean v1, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    iput-boolean v1, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    .line 4150
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->leave()V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 3754
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3755
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 3757
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method synthetic lambda$addRow$43$dev-colorcc-Panel$Sheet(Ldev/colorcc/Panel$Row;Landroid/view/View;)V
    .locals 0

    .line 4601
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget-object p1, p1, Ldev/colorcc/Panel$Row;->sideAction:Ljava/lang/Runnable;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$addRow$44$dev-colorcc-Panel$Sheet()V
    .locals 2

    .line 4683
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$0;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$addRow$45$dev-colorcc-Panel$Sheet(Ldev/colorcc/Panel$Row;Landroid/view/View;)V
    .locals 2

    .line 4680
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "menu row tapped: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Ldev/colorcc/Panel$Row;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 4681
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget-object p1, p1, Ldev/colorcc/Panel$Row;->action:Ljava/lang/Runnable;

    invoke-static {p2, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 4683
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Ldev/colorcc/Panel$Sheet$51;

    invoke-direct {p2, p0}, Ldev/colorcc/Panel$Sheet$51;-><init>(Ldev/colorcc/Panel$Sheet;)V

    const-wide/16 v0, 0x4b0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$close$30$dev-colorcc-Panel$Sheet()V
    .locals 1

    .line 4163
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->listReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method synthetic lambda$listBluetooth$34$dev-colorcc-Panel$Sheet(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothDevice;)I
    .locals 0

    .line 4324
    invoke-direct {p0, p2}, Ldev/colorcc/Panel$Sheet;->connected(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p2

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->connected(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Boolean;->compare(ZZ)I

    move-result p0

    return p0
.end method

.method synthetic lambda$listBluetooth$35$dev-colorcc-Panel$Sheet(Landroid/bluetooth/BluetoothDevice;Z)V
    .locals 0

    .line 4329
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->bluetoothTap(Landroid/bluetooth/BluetoothDevice;Z)V

    return-void
.end method

.method synthetic lambda$listDnd$42$dev-colorcc-Panel$Sheet(Landroid/app/NotificationManager;I)V
    .locals 0

    .line 4563
    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->setDnd(Landroid/app/NotificationManager;I)V

    return-void
.end method

.method synthetic lambda$listOutputs$18$dev-colorcc-Panel$Sheet(Ljava/util/Set;Landroid/media/MediaRoute2Info;Landroid/media/MediaRoute2Info;)I
    .locals 0

    .line 3870
    invoke-direct {p0, p2, p1}, Ldev/colorcc/Panel$Sheet;->outputRank(Landroid/media/MediaRoute2Info;Ljava/util/Set;)I

    move-result p2

    invoke-direct {p0, p3, p1}, Ldev/colorcc/Panel$Sheet;->outputRank(Landroid/media/MediaRoute2Info;Ljava/util/Set;)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method synthetic lambda$listOutputs$22$dev-colorcc-Panel$Sheet()V
    .locals 2

    .line 3883
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$0;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$listOutputs$23$dev-colorcc-Panel$Sheet(Ljava/lang/Runnable;)V
    .locals 2

    .line 3882
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 3883
    new-instance p1, Ldev/colorcc/Panel$Sheet$14;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$Sheet$14;-><init>(Ldev/colorcc/Panel$Sheet;)V

    const-wide/16 v0, 0x258

    invoke-virtual {p0, p1, v0, v1}, Ldev/colorcc/Panel$Sheet;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$listSims$41$dev-colorcc-Panel$Sheet(Landroid/telephony/SubscriptionManager;I)V
    .locals 1

    .line 4483
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    new-instance v0, Ldev/colorcc/Panel$Sheet$12;

    invoke-direct {v0, p1, p2}, Ldev/colorcc/Panel$Sheet$12;-><init>(Landroid/telephony/SubscriptionManager;I)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$listWifi$37$dev-colorcc-Panel$Sheet(Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 0

    .line 4404
    invoke-direct {p0, p1, p2, p3}, Ldev/colorcc/Panel$Sheet;->wifiTap(Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method synthetic lambda$listWifi$39$dev-colorcc-Panel$Sheet(Landroid/net/wifi/WifiManager;Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 4411
    invoke-direct {p0, p1, p2, v0}, Ldev/colorcc/Panel$Sheet;->wifiTap(Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Sheet(Landroid/view/View;)V
    .locals 0

    .line 3516
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->close()V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Sheet()V
    .locals 2

    .line 3548
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    const/4 v0, 0x0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "click"

    invoke-static {p0, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method synthetic lambda$new$10$dev-colorcc-Panel$Sheet(Z)V
    .locals 2

    .line 3616
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-class v0, Landroid/provider/Settings$Secure;

    const-string v1, "screen_extra_brightness"

    invoke-static {p0, v0, v1, p1}, Ldev/colorcc/Panel;->access$8000(Ldev/colorcc/Panel;Ljava/lang/Class;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$new$11$dev-colorcc-Panel$Sheet()V
    .locals 3

    .line 3613
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->extraOn:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->extraOn:Z

    .line 3614
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->extra:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, v2, v0, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3615
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->extraOn:Z

    .line 3616
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Ldev/colorcc/Panel$Sheet$18;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Sheet$18;-><init>(Ldev/colorcc/Panel$Sheet;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$12$dev-colorcc-Panel$Sheet(Z)V
    .locals 2

    .line 3624
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-class v0, Landroid/provider/Settings$System;

    const-string v1, "ead_enabled"

    invoke-static {p0, v0, v1, p1}, Ldev/colorcc/Panel;->access$8000(Ldev/colorcc/Panel;Ljava/lang/Class;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$new$13$dev-colorcc-Panel$Sheet()V
    .locals 3

    .line 3621
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->toneOn:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->toneOn:Z

    .line 3622
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->tone:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, v2, v0, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3623
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->toneOn:Z

    .line 3624
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Ldev/colorcc/Panel$Sheet$7;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Sheet$7;-><init>(Ldev/colorcc/Panel$Sheet;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$14$dev-colorcc-Panel$Sheet(Ljava/lang/Float;)V
    .locals 0

    .line 3663
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->onTorch(F)V

    return-void
.end method

.method synthetic lambda$new$15$dev-colorcc-Panel$Sheet(Ljava/lang/Float;)V
    .locals 2

    .line 3663
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$17;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$Sheet$17;-><init>(Ldev/colorcc/Panel$Sheet;Ljava/lang/Float;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$16$dev-colorcc-Panel$Sheet(Landroid/view/View;)V
    .locals 1

    .line 3680
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Sheet$30;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Sheet$30;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Panel$Sheet(Landroid/view/View;)V
    .locals 1

    .line 3548
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Sheet$24;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Sheet$24;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$dev-colorcc-Panel$Sheet(FZ)V
    .locals 3

    .line 3559
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget v0, p0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    invoke-static {p2, v0, p1}, Ldev/colorcc/Panel;->access$8400(Ldev/colorcc/Panel;IF)V

    .line 3560
    iget p2, p0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$5500(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldev/colorcc/Slider;->setValue(F)V

    .line 3561
    :cond_0
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->showLoudness(F)V

    .line 3563
    iget p2, p0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    goto :goto_3

    :cond_1
    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    const/4 p2, 0x1

    const/4 v1, 0x0

    if-gtz p1, :cond_2

    move p1, p2

    goto :goto_0

    :cond_2
    move p1, v1

    .line 3565
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result v2

    if-ne v2, v0, :cond_3

    goto :goto_1

    :cond_3
    move p2, v1

    :goto_1
    if-eq p1, p2, :cond_5

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$8300(Ldev/colorcc/Panel;I)V

    :cond_5
    :goto_3
    return-void
.end method

.method synthetic lambda$new$4$dev-colorcc-Panel$Sheet()V
    .locals 2

    .line 3576
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v1, 0x0

    :cond_0
    invoke-static {p0, v1}, Ldev/colorcc/Panel;->access$8300(Ldev/colorcc/Panel;I)V

    return-void
.end method

.method synthetic lambda$new$5$dev-colorcc-Panel$Sheet(FZ)V
    .locals 1

    .line 3594
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, p1, p2}, Ldev/colorcc/Panel;->access$8200(Ldev/colorcc/Panel;FZ)V

    .line 3595
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldev/colorcc/Slider;->setValue(F)V

    .line 3596
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->showSun(F)V

    return-void
.end method

.method synthetic lambda$new$6$dev-colorcc-Panel$Sheet(Z)V
    .locals 2

    .line 3604
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-class v0, Landroid/provider/Settings$System;

    const-string v1, "screen_brightness_mode"

    invoke-static {p0, v0, v1, p1}, Ldev/colorcc/Panel;->access$8000(Ldev/colorcc/Panel;Ljava/lang/Class;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$new$7$dev-colorcc-Panel$Sheet()V
    .locals 3

    .line 3601
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->adaptiveOn:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->adaptiveOn:Z

    .line 3602
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->adaptive:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, v2, v0, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3603
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->adaptiveOn:Z

    .line 3604
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Ldev/colorcc/Panel$Sheet$3;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Sheet$3;-><init>(Ldev/colorcc/Panel$Sheet;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$8$dev-colorcc-Panel$Sheet(Z)V
    .locals 0

    .line 3610
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$8100(Ldev/colorcc/Panel;Z)V

    return-void
.end method

.method synthetic lambda$new$9$dev-colorcc-Panel$Sheet()V
    .locals 3

    .line 3607
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->darkOn:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->darkOn:Z

    .line 3608
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->dark:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, v2, v0, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3609
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->darkOn:Z

    .line 3610
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Ldev/colorcc/Panel$Sheet$13;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Sheet$13;-><init>(Ldev/colorcc/Panel$Sheet;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$openBrightness$24$dev-colorcc-Panel$Sheet(ZZZ)V
    .locals 2

    .line 3925
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-nez v0, :cond_0

    return-void

    .line 3926
    :cond_0
    iput-boolean p1, p0, Ldev/colorcc/Panel$Sheet;->adaptiveOn:Z

    .line 3927
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->adaptive:Ldev/colorcc/Panel$Disc;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3928
    iput-boolean p2, p0, Ldev/colorcc/Panel$Sheet;->extraOn:Z

    .line 3929
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->extra:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, p1, p2, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3930
    iput-boolean p3, p0, Ldev/colorcc/Panel$Sheet;->toneOn:Z

    .line 3931
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->tone:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, p1, p3, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    return-void
.end method

.method synthetic lambda$openBrightness$25$dev-colorcc-Panel$Sheet()V
    .locals 5

    .line 3921
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-class v1, Landroid/provider/Settings$System;

    const-string v2, "screen_brightness_mode"

    invoke-static {v0, v1, v2}, Ldev/colorcc/Panel;->access$7900(Ldev/colorcc/Panel;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v0

    .line 3922
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-class v2, Landroid/provider/Settings$Secure;

    const-string v3, "screen_extra_brightness"

    invoke-static {v1, v2, v3}, Ldev/colorcc/Panel;->access$7900(Ldev/colorcc/Panel;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v1

    .line 3923
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-class v3, Landroid/provider/Settings$System;

    const-string v4, "ead_enabled"

    invoke-static {v2, v3, v4}, Ldev/colorcc/Panel;->access$7900(Ldev/colorcc/Panel;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v2

    .line 3924
    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Ldev/colorcc/Panel$Sheet$32;

    invoke-direct {v4, p0, v0, v1, v2}, Ldev/colorcc/Panel$Sheet$32;-><init>(Ldev/colorcc/Panel$Sheet;ZZZ)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$openOutput$17$dev-colorcc-Panel$Sheet()V
    .locals 2

    .line 3799
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$0;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$roundSwitch$26$dev-colorcc-Panel$Sheet(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 3961
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$streamButton$27$dev-colorcc-Panel$Sheet(I)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 3989
    invoke-direct {p0, p1, v0}, Ldev/colorcc/Panel$Sheet;->pickStream(IZ)V

    return-void
.end method

.method synthetic lambda$streamButton$28$dev-colorcc-Panel$Sheet(ILandroid/view/View;)V
    .locals 1

    .line 3989
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Sheet$31;

    invoke-direct {v0, p0, p1}, Ldev/colorcc/Panel$Sheet$31;-><init>(Ldev/colorcc/Panel$Sheet;I)V

    invoke-static {p2, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$watchList$31$dev-colorcc-Panel$Sheet()V
    .locals 1

    .line 4253
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z

    return-void
.end method

.method synthetic lambda$watchList$32$dev-colorcc-Panel$Sheet(Ljava/lang/String;)V
    .locals 1

    .line 4259
    iput-object p1, p0, Ldev/colorcc/Panel$Sheet;->usage:Ljava/lang/String;

    .line 4260
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v0, Ldev/colorcc/Panel$Sheet$0;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Sheet$0;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$watchList$33$dev-colorcc-Panel$Sheet()V
    .locals 3

    .line 4257
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->readUsage()Ljava/lang/String;

    move-result-object v0

    .line 4258
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldev/colorcc/Panel$Sheet$46;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Sheet$46;-><init>(Ldev/colorcc/Panel$Sheet;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 4173
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    .line 4174
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->show:Ldev/colorcc/Motion$Value;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->applyShow(FF)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 3745
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 3746
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 p2, -0x2

    if-ne p1, p2, :cond_0

    .line 3747
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    const/4 p2, 0x0

    .line 3748
    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 3747
    invoke-virtual {p0, p1, p2}, Landroid/widget/LinearLayout;->measure(II)V

    :cond_0
    return-void
.end method

.method open(Ljava/lang/Object;Landroid/view/View;)V
    .locals 4

    .line 4116
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->close()V

    .line 4117
    :cond_1
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1600(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Player;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Panel$Player;->close()V

    .line 4118
    invoke-direct {p0, p2}, Ldev/colorcc/Panel$Sheet;->from(Landroid/view/View;)V

    .line 4120
    :try_start_0
    new-instance p2, Ldev/colorcc/Panel$Bound;

    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Sheet$16;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$16;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-direct {p2, v0, p1, v1}, Ldev/colorcc/Panel$Bound;-><init>(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet;->watch:Ldev/colorcc/Panel$Bound;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4124
    iput-object p1, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    .line 4125
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->toggle:Ldev/colorcc/Panel$Toggle;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ldev/colorcc/Panel$Toggle;->setVisibility(I)V

    .line 4126
    const-string p2, "getTileSpec"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, p2, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldev/colorcc/Logic;->menu(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    .line 4127
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->title:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    sget-object v2, Ldev/colorcc/Logic;->MENU_WORDS:[Ljava/lang/String;

    iget v3, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    aget-object v2, v2, v3

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4128
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->sub:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4129
    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 4130
    const-string p2, ""

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet;->shownRows:Ljava/lang/String;

    .line 4131
    iget p2, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    const/4 v1, 0x6

    if-ne p2, v1, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    move p2, v0

    .line 4132
    :goto_0
    invoke-direct {p0, p2}, Ldev/colorcc/Panel$Sheet;->bare(Z)V

    if-eqz p2, :cond_3

    .line 4133
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->torchMenu:Landroid/widget/LinearLayout;

    goto :goto_1

    :cond_3
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->listScroll:Landroid/widget/ScrollView;

    :goto_1
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Sheet;->only(Landroid/view/View;)V

    if-eqz p2, :cond_4

    .line 4135
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->findTorch()Z

    move-result p2

    if-nez p2, :cond_5

    const-string p2, "torch menu without a camera torch"

    invoke-static {p2}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    goto :goto_2

    .line 4137
    :cond_4
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->watchList()V

    .line 4139
    :cond_5
    :goto_2
    const-string p2, "getState"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, p2, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->render(Ljava/lang/Object;)V

    .line 4140
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->settings:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4141
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->arrive()V

    .line 4142
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Sheet;->setVisibility(I)V

    .line 4143
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->show:Ldev/colorcc/Motion$Value;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void

    :catch_0
    move-exception p0

    .line 4122
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method openBrightness()V
    .locals 4

    .line 3910
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->close()V

    .line 3911
    :cond_1
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1600(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Player;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Panel$Player;->close()V

    .line 3912
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Sheet;->from(Landroid/view/View;)V

    const/4 v0, 0x1

    .line 3913
    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    .line 3914
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Sheet;->bare(Z)V

    .line 3915
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->extras:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Sheet;->only(Landroid/view/View;)V

    .line 3916
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->level:Ldev/colorcc/Slider;

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v2

    invoke-virtual {v2}, Ldev/colorcc/Slider;->value()F

    move-result v2

    invoke-virtual {v1, v2}, Ldev/colorcc/Slider;->setValue(F)V

    .line 3917
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v1

    invoke-virtual {v1}, Ldev/colorcc/Slider;->value()F

    move-result v1

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Sheet;->showSun(F)V

    .line 3918
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_2
    move v0, v3

    :goto_0
    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->darkOn:Z

    .line 3919
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->dark:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, v1, v0, v3}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 3920
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$6600(Ldev/colorcc/Panel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Ldev/colorcc/Panel$Sheet$15;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Sheet$15;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3934
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->arrive()V

    .line 3935
    invoke-virtual {p0, v3}, Ldev/colorcc/Panel$Sheet;->setVisibility(I)V

    .line 3936
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->show:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method openOutput(Landroid/view/View;Ljava/lang/String;)V
    .locals 5

    .line 3783
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->close()V

    .line 3784
    :cond_1
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->from(Landroid/view/View;)V

    .line 3785
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$1600(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Player;

    move-result-object p1

    invoke-virtual {p1}, Ldev/colorcc/Panel$Player;->close()V

    const/4 p1, 0x1

    .line 3786
    iput-boolean p1, p0, Ldev/colorcc/Panel$Sheet;->outputOpen:Z

    .line 3787
    iput-object p2, p0, Ldev/colorcc/Panel$Sheet;->outputPackage:Ljava/lang/String;

    const/4 p1, 0x7

    .line 3788
    iput p1, p0, Ldev/colorcc/Panel$Sheet;->menu:I

    .line 3789
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->title:Landroid/widget/TextView;

    iget-object p2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    const-string v0, "media_output"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p2, v0, v2}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3790
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->toggle:Ldev/colorcc/Panel$Toggle;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Ldev/colorcc/Panel$Toggle;->setVisibility(I)V

    .line 3791
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->sub:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3792
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->list:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 3793
    const-string p1, ""

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet;->shownRows:Ljava/lang/String;

    .line 3794
    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Sheet;->bare(Z)V

    .line 3795
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->listScroll:Landroid/widget/ScrollView;

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->only(Landroid/view/View;)V

    .line 3796
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->startOutputScan()V

    .line 3797
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->refreshList()V

    const/4 p1, 0x3

    .line 3799
    new-array p2, p1, [J

    fill-array-data p2, :array_0

    move v0, v1

    :goto_0
    if-ge v0, p1, :cond_2

    aget-wide v2, p2, v0

    new-instance v4, Ldev/colorcc/Panel$Sheet$50;

    invoke-direct {v4, p0}, Ldev/colorcc/Panel$Sheet$50;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-virtual {p0, v4, v2, v3}, Ldev/colorcc/Panel$Sheet;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3800
    :cond_2
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->settings:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3801
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->arrive()V

    .line 3802
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Sheet;->setVisibility(I)V

    .line 3803
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->show:Ldev/colorcc/Motion$Value;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void

    nop

    :array_0
    .array-data 8
        0x2bc
        0x708
        0xdac
    .end array-data
.end method

.method openVolumes()V
    .locals 5

    .line 4024
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->tile:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->close()V

    .line 4025
    :cond_1
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1600(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Player;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Panel$Player;->close()V

    .line 4026
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$5500(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Sheet;->from(Landroid/view/View;)V

    const/4 v0, 0x1

    .line 4027
    iput-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    .line 4028
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Sheet;->bare(Z)V

    .line 4029
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->volumes:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Sheet;->only(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 4031
    invoke-direct {p0, v1, v1}, Ldev/colorcc/Panel$Sheet;->pickStream(IZ)V

    .line 4032
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->loud:Ldev/colorcc/Slider;

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$5500(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v3

    invoke-virtual {v3}, Ldev/colorcc/Slider;->value()F

    move-result v3

    invoke-virtual {v2, v3}, Ldev/colorcc/Slider;->setValue(F)V

    .line 4033
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$5500(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v2

    invoke-virtual {v2}, Ldev/colorcc/Slider;->value()F

    move-result v2

    invoke-direct {p0, v2}, Ldev/colorcc/Panel$Sheet;->showLoudness(F)V

    .line 4034
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->silent:Ldev/colorcc/Panel$Disc;

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    move v3, v0

    goto :goto_0

    :cond_2
    move v3, v1

    :goto_0
    invoke-direct {p0, v2, v3, v1}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 4035
    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$6700(Ldev/colorcc/Panel;)I

    move-result v2

    if-ne v2, v4, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    invoke-direct {p0, v0}, Ldev/colorcc/Panel$Sheet;->showSilentIcon(Z)V

    .line 4036
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$1700(Ldev/colorcc/Panel;)V

    .line 4037
    invoke-direct {p0}, Ldev/colorcc/Panel$Sheet;->arrive()V

    .line 4038
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Sheet;->setVisibility(I)V

    .line 4039
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet;->show:Ldev/colorcc/Motion$Value;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method showBrightness(F)V
    .locals 1

    .line 4079
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->brightnessOpen:Z

    if-nez v0, :cond_0

    return-void

    .line 4081
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet;->level:Ldev/colorcc/Slider;

    invoke-virtual {v0, p1}, Ldev/colorcc/Slider;->setValue(F)V

    .line 4082
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->level:Ldev/colorcc/Slider;

    invoke-virtual {p1}, Ldev/colorcc/Slider;->value()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->showSun(F)V

    return-void
.end method

.method showMuted([Z)V
    .locals 4

    const/4 v0, 0x0

    .line 4108
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 4109
    aget-boolean v1, p1, v0

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet;->mutedShown:[Z

    aget-boolean v3, v2, v0

    if-ne v1, v3, :cond_0

    goto :goto_2

    .line 4110
    :cond_0
    aput-boolean v1, v2, v0

    .line 4111
    iget-object v1, p0, Ldev/colorcc/Panel$Sheet;->streamButtons:[Ldev/colorcc/Panel$Disc;

    aget-object v1, v1, v0

    iget-object v1, v1, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    aget-boolean v2, p1, v0

    iget-object v3, p0, Ldev/colorcc/Panel$Sheet;->STREAM_ICONS:[Ljava/lang/String;

    if-eqz v2, :cond_1

    aget-object v2, v3, v0

    invoke-static {v2}, Ldev/colorcc/Icons;->muted(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_1

    :cond_1
    aget-object v2, v3, v0

    invoke-static {v2}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method showRing(IFZZ)V
    .locals 1

    .line 4087
    iget-boolean v0, p0, Ldev/colorcc/Panel$Sheet;->volumesOpen:Z

    if-nez v0, :cond_0

    return-void

    .line 4089
    :cond_0
    iget v0, p0, Ldev/colorcc/Panel$Sheet;->menuStream:I

    if-ne p1, v0, :cond_1

    .line 4090
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->loud:Ldev/colorcc/Slider;

    invoke-virtual {p1, p2}, Ldev/colorcc/Slider;->setValue(F)V

    .line 4091
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->loud:Ldev/colorcc/Slider;

    invoke-virtual {p1}, Ldev/colorcc/Slider;->value()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Sheet;->showLoudness(F)V

    .line 4093
    :cond_1
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet;->silent:Ldev/colorcc/Panel$Disc;

    invoke-direct {p0, p1, p3, p4}, Ldev/colorcc/Panel$Sheet;->showSwitch(Ldev/colorcc/Panel$Disc;ZZ)V

    .line 4094
    invoke-direct {p0, p3}, Ldev/colorcc/Panel$Sheet;->showSilentIcon(Z)V

    return-void
.end method
