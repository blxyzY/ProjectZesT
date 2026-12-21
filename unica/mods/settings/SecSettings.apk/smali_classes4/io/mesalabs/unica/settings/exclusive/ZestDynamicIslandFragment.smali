.class public Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestDynamicIslandFragment.java"


# static fields
.field private static final KEY_MASTER:Ljava/lang/String; = "unica_dynamic_island"

.field private static final KEY_PREFS:Ljava/lang/String; = "unica_dynamicx_prefs"

.field private static final URI_CHANGED:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mputBool(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->putBool(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mputInt(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mputString(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadPrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowPluginDialog(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->showPluginDialog(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePluginSummary(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->updatePluginSummary(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetURI_CHANGED()Landroid/net/Uri;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 29
    const-string v0, "content://io.dynamicx.zoryx.prefs-sync/changed"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private addDialogRadio(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 13

    .line 438
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 439
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 440
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 441
    const/4 p3, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, p3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 442
    const/high16 p3, 0x41200000    # 10.0f

    mul-float/2addr p3, v0

    float-to-int p3, p3

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p3, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 443
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 445
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p3, p4, p5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 446
    new-instance p5, Landroid/widget/RadioGroup;

    invoke-direct {p5, p1}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 447
    const/4 v0, 0x1

    invoke-virtual {p5, v0}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 448
    nop

    :goto_39
    array-length v1, p6

    if-ge v2, v1, :cond_66

    .line 449
    aget-object v1, p7, v2

    .line 450
    new-instance v3, Landroid/widget/RadioButton;

    invoke-direct {v3, p1}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 451
    aget-object v4, p6, v2

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 452
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setId(I)V

    .line 453
    invoke-virtual {p5, v3}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 454
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5b

    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 455
    :cond_5b
    new-instance v4, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$9;

    invoke-direct {v4, p0, p4, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$9;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    add-int/lit8 v2, v2, 0x1

    goto :goto_39

    .line 462
    :cond_66
    invoke-virtual {p2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 463
    return-void
.end method

.method private addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V
    .registers 19

    .line 407
    move/from16 v0, p6

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 408
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v2

    move/from16 v3, p7

    invoke-virtual {v2, p4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 409
    if-ge v2, p5, :cond_19

    move v2, p5

    .line 410
    :cond_19
    if-le v2, v0, :cond_1c

    move v2, v0

    .line 412
    :cond_1c
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 413
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v8, p8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 414
    const/4 v3, 0x2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v6, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 415
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v1

    float-to-int v3, v3

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v1, v4

    float-to-int v1, v1

    const/4 v4, 0x0

    invoke-virtual {v6, v4, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 416
    invoke-virtual {p2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 418
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 419
    sub-int p1, v0, p5

    invoke-virtual {v1, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 420
    sub-int/2addr v2, p5

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 421
    new-instance v3, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$8;

    move-object v4, p0

    move-object v7, p3

    move-object v9, p4

    move v5, p5

    invoke-direct/range {v3 .. v9}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$8;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;ILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 433
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    return-void
.end method

.method private addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .registers 12

    .line 380
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 381
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 382
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 383
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 384
    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    invoke-virtual {v1, v2, v0, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 386
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 387
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    const/4 p3, 0x2

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v0, p3, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 389
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p3, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 390
    invoke-virtual {v1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance p3, Landroid/widget/Switch;

    invoke-direct {p3, p1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 393
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, p4, p5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 394
    new-instance p1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$7;

    invoke-direct {p1, p0, p4, p6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$7;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p3, p1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 401
    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 403
    return-void
.end method

.method private bindAll()V
    .registers 16

    .line 119
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindMaster()V

    .line 122
    const-string v0, "show_as_notch"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 123
    const-string v0, "hide_in_landscape"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 124
    const-string v0, "keep_position_in_landscape"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 125
    const-string v0, "hide_when_idle"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 126
    const-string v0, "bubble_ios_behavior"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 127
    const-string v0, "smart_ios_behavior"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 128
    const-string v0, "iphone_18_behavior"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 129
    const-string v0, "triple_island_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 132
    const/4 v7, 0x0

    const-string v8, " dp"

    const-string v4, "island_x"

    const/16 v5, -0x64

    const/16 v6, 0x64

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 133
    const/4 v13, 0x0

    const-string v14, " dp"

    const-string v10, "island_y"

    const/16 v11, -0x78

    const/16 v12, 0x50

    move-object v9, p0

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 134
    const/16 v13, 0x5a

    const-string v14, " dp"

    const-string v10, "island_width"

    const/16 v11, 0x3c

    const/16 v12, 0xdc

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 135
    const/16 v13, 0x20

    const-string v14, " dp"

    const-string v10, "island_height"

    const/16 v11, 0x14

    const/16 v12, 0x3c

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 136
    const/16 v13, 0x7e

    const-string v14, " dp"

    const-string v10, "island_compact_width"

    const/16 v11, 0x3c

    const/16 v12, 0x104

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 137
    const/16 v13, 0x24

    const-string v14, " dp"

    const-string v10, "island_compact_height"

    const/16 v11, 0x18

    const/16 v12, 0x40

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 138
    const/16 v13, 0x14

    const-string v14, " dp"

    const-string v10, "island_corner_radius"

    const/16 v11, 0x8

    const/16 v12, 0x28

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 139
    const/16 v13, 0x24

    const-string v14, " dp"

    const-string v10, "island_corner_radius_expanded"

    const/16 v11, 0x10

    const/16 v12, 0x38

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 140
    const/4 v13, 0x0

    const-string v14, " dp"

    const-string v10, "island_expanded_margin"

    const/4 v11, 0x0

    const/16 v12, 0x20

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 143
    const-string v0, "island_stroke_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 144
    const-string v0, "island_stroke_in_idle"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 145
    const-string v0, "island_stroke_in_expanded"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 146
    const-string v0, "island_shadow_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 147
    const-string v0, "island_shadow_in_idle"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 148
    const/16 v13, 0x32

    const-string v14, "%"

    const-string v10, "island_shadow_intensity"

    const/4 v11, 0x0

    const/16 v12, 0x64

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 149
    const/16 v13, 0x10

    const-string v14, " dp"

    const-string v10, "island_shadow_depth"

    const/16 v12, 0x32

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 150
    const/16 v13, 0x14

    const-string v14, " dp"

    const-string v10, "island_shadow_softness"

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 151
    const-string v0, "liquid_island_enabled"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    const-string v0, "blur_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 152
    const/16 v13, 0x32

    const-string v14, "%"

    const-string v10, "blur_intensity"

    const/16 v12, 0x64

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    const-string v0, "Snappy Vortex Suction"

    const-string v3, "iOS Fluid Absorb (Metaball)"

    const-string v4, "Airy Float Glide"

    filled-new-array {v3, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "vortex"

    const-string v5, "fluid"

    const-string v6, "float"

    filled-new-array {v5, v6, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v7, "close_anim_style"

    invoke-direct {p0, v7, v5, v0, v3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindList(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 155
    const-string v0, "Swipe Down"

    const-string v3, "One Tap"

    const-string v4, "Long Press"

    filled-new-array {v3, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "swipe_down"

    const-string v5, "one_tap"

    const-string v6, "long_press"

    filled-new-array {v5, v6, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v7, "expand_mode"

    invoke-direct {p0, v7, v5, v0, v3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindList(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 158
    const-string v0, "bubble_direct_expand"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 159
    const-string v0, "Tap"

    const-string v3, "Double Tap"

    filled-new-array {v0, v4, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "double_tap"

    const-string v4, "tap"

    filled-new-array {v4, v6, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "open_app_mode"

    invoke-direct {p0, v5, v4, v0, v3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindList(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 162
    const-string v0, "open_app_in_compact"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 163
    const-string v0, "suppress_when_app_open"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 164
    const-string v0, "hide_during_system_panels"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 167
    const-string v0, "media"

    const-string v1, "zest_di_p_media_summary"

    const-string v2, "plugin_media_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string v0, "notification"

    const-string v1, "zest_di_p_notif_summary"

    const-string v2, "plugin_notification_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v0, "lock_screen"

    const-string v1, "zest_di_lock_plugin_summary"

    const-string v2, "plugin_lock_screen_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string v0, "battery"

    const-string v1, "zest_di_p_battery_summary"

    const-string v2, "plugin_battery_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    const-string v0, "call"

    const-string v1, "zest_di_p_call_summary"

    const-string v2, "plugin_call_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    const-string v0, "clock"

    const-string v1, "zest_di_p_clock_summary"

    const-string v2, "plugin_clock_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    const-string v0, "bluetooth"

    const-string v1, "zest_di_p_bt_summary"

    const-string v2, "plugin_bluetooth_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const-string v0, "flashlight"

    const-string v1, "zest_di_p_flash_summary"

    const-string v2, "plugin_flashlight_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string v0, "hotspot"

    const-string v1, "zest_di_p_hotspot_summary"

    const-string v2, "plugin_hotspot_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v0, "dnd"

    const-string v1, "zest_di_p_dnd_summary"

    const-string v2, "plugin_dnd_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v0, "screen_record"

    const-string v1, "zest_di_p_rec_summary"

    const-string v2, "plugin_screen_record_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    const-string v0, "download"

    const-string v1, "zest_di_p_dl_summary"

    const-string v2, "plugin_download_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string v0, "navigation"

    const-string v1, "zest_di_p_nav_summary"

    const-string v2, "plugin_navigation_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const-string v0, "transit"

    const-string v1, "zest_di_p_transit_summary"

    const-string v2, "plugin_transit_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string v0, "uber"

    const-string v1, "zest_di_p_uber_summary"

    const-string v2, "plugin_uber_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-string v0, "sports"

    const-string v1, "zest_di_p_sports_summary"

    const-string v2, "plugin_sports_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    const-string v0, "custom"

    const-string v1, "zest_di_p_custom_summary"

    const-string v2, "plugin_custom_enabled"

    invoke-direct {p0, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "zest_di_reset_defaults"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_zest_no_reset

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$ResetListener;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$ResetListener;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    :cond_zest_no_reset
    .line 184
    return-void
.end method

.method public resetDefaults()V
    .registers 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->writePrefs(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_reset_done

    const-string v1, "Dynamic Island reset to default"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_reset_done
    return-void
.end method

.method private bindBool(Ljava/lang/String;Z)V
    .registers 5

    .line 213
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 214
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 215
    :cond_9
    check-cast v0, Landroidx/preference/TwoStatePreference;

    .line 216
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 217
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 226
    return-void
.end method

.method private bindList(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 12

    .line 254
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    .line 255
    if-nez v5, :cond_7

    return-void

    .line 256
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 257
    nop

    .line 258
    const/4 v1, 0x0

    move v2, v1

    :goto_12
    array-length v3, p4

    if-ge v2, v3, :cond_23

    .line 259
    aget-object v3, p4, v2

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 260
    nop

    .line 261
    move v1, v2

    goto :goto_23

    .line 258
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 264
    :cond_23
    :goto_23
    aget-object v0, p3, v1

    invoke-virtual {v5, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 265
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroidx/preference/Preference;[Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 293
    return-void
.end method

.method private bindMaster()V
    .registers 5

    .line 187
    const-string v0, "unica_dynamic_island"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 188
    instance-of v2, v1, Landroidx/preference/TwoStatePreference;

    if-nez v2, :cond_b

    return-void

    .line 189
    :cond_b
    check-cast v1, Landroidx/preference/TwoStatePreference;

    .line 190
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 191
    nop

    .line 192
    const/4 v3, 0x1

    if-eqz v2, :cond_22

    .line 193
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_22

    :cond_20
    const/4 v0, 0x0

    move v3, v0

    .line 195
    :cond_22
    :goto_22
    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 196
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)V

    invoke-virtual {v1, v0}, Landroidx/preference/TwoStatePreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 210
    return-void
.end method

.method private bindPlugin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 296
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    .line 297
    if-nez v2, :cond_7

    return-void

    .line 298
    :cond_7
    invoke-direct {p0, v2, p1, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->updatePluginSummary(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 306
    return-void
.end method

.method private bindSeek(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 229
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 230
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 231
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 232
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    .line 233
    if-ge p4, p2, :cond_16

    move p4, p2

    .line 234
    :cond_16
    if-le p4, p3, :cond_19

    move p4, p3

    .line 235
    :cond_19
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setPersistent(Z)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 236
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 237
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 239
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 240
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;

    invoke-direct {p2, p0, v0, p5, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/SeekBarPreference;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 251
    return-void
.end method

.method private putBool(Ljava/lang/String;Z)V
    .registers 4

    .line 86
    :try_start_0
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v0

    .line 87
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 88
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->writePrefs(Lorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 90
    goto :goto_c

    .line 89
    :catchall_b
    move-exception p1

    .line 91
    :goto_c
    return-void
.end method

.method private putInt(Ljava/lang/String;I)V
    .registers 4

    .line 95
    :try_start_0
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v0

    .line 96
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 97
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->writePrefs(Lorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 99
    goto :goto_c

    .line 98
    :catchall_b
    move-exception p1

    .line 100
    :goto_c
    return-void
.end method

.method private putString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 104
    :try_start_0
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v0

    .line 105
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 106
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->writePrefs(Lorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 108
    goto :goto_c

    .line 107
    :catchall_b
    move-exception p1

    .line 109
    :goto_c
    return-void
.end method

.method private readPrefs()Lorg/json/JSONObject;
    .registers 3

    .line 62
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 63
    if-nez v0, :cond_c

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0

    .line 65
    :cond_c
    :try_start_c
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamicx_prefs"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    .line 67
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_25

    return-object v1

    .line 70
    :cond_24
    goto :goto_26

    .line 69
    :catchall_25
    move-exception v0

    .line 71
    :goto_26
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private showPluginDialog(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 316
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 317
    if-nez v1, :cond_7

    return-void

    .line 318
    :cond_7
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 319
    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 321
    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 322
    move v3, v2

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 323
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 324
    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v0, v4

    float-to-int v0, v0

    invoke-virtual {v2, v3, v0, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 325
    invoke-virtual {v9, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 328
    new-instance v6, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;

    invoke-direct {v6, p0, p1, p2, p4}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Enable Plugin"

    const/4 v5, 0x1

    move-object v0, p0

    move-object v4, p2

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 336
    const-string p2, "media"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string p4, "Compact Width"

    if-eqz p2, :cond_b7

    .line 337
    const-string p2, "zest_di_media_bg_title"

    const-string p3, "Expanded Background"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p2, "Classic"

    const-string p3, "Dynamic Glow"

    filled-new-array {p2, p3}, [Ljava/lang/String;

    move-result-object v6

    const-string p2, "classic"

    const-string p3, "dynamic_glow"

    filled-new-array {p2, p3}, [Ljava/lang/String;

    move-result-object v7

    const-string v4, "media_background_style"

    const-string v5, "classic"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogRadio(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 341
    const-string p2, "zest_di_media_grad_title"

    const-string p3, "Album Gradient"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v4, "media_gradient_enabled"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 342
    const-string p2, "zest_di_media_glow_title"

    const-string p3, "Bottom Glow"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "media_glow_enabled"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 343
    const-string p2, "zest_di_media_close_title"

    const-string p3, "Close after stop"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "media_auto_close_enabled"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 344
    const-string p2, "zest_di_media_delay_title"

    const-string p3, "Close delay"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xf

    const-string v8, " s"

    const-string v4, "media_auto_close_sec"

    const/4 v5, 0x0

    const/16 v6, 0x3c

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 345
    const-string p2, "zest_di_media_w_title"

    invoke-direct {p0, p2, p4}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xa0

    const-string v8, " dp"

    const-string v4, "media_compact_width"

    const/16 v5, 0x64

    const/16 v6, 0x104

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    goto/16 :goto_209

    .line 346
    :cond_b7
    const-string p2, "notification"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_11d

    .line 347
    const-string p2, "zest_di_notif_fg_title"

    const-string p3, "Show in Foreground"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v4, "notification_foreground"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 348
    const-string p2, "zest_di_notif_priv_title"

    const-string p3, "Lock Screen Privacy"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const-string v4, "notification_lock_privacy"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 349
    const-string p2, "zest_di_notif_collapse_title"

    const-string p3, "Collapse Long Messages"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    const-string v4, "notification_collapse_long"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 350
    const-string p2, "zest_di_notif_autoexp_title"

    const-string p3, "Auto Expand on Dock"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const-string v4, "notification_dock_auto_expand"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 351
    const-string p2, "zest_di_notif_dur_title"

    const-string p3, "Display Duration"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x5

    const-string v8, " s"

    const-string v4, "notification_duration_sec"

    const/4 v5, 0x1

    const/16 v6, 0xf

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 352
    const/16 v7, 0xa0

    const-string v8, " dp"

    const-string v3, "Compact Width"

    const-string v4, "notification_compact_width"

    const/16 v5, 0x64

    const/16 v6, 0x104

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    goto/16 :goto_209

    .line 353
    :cond_11d
    const-string p2, "lock_screen"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_177

    .line 354
    const-string p2, "zest_di_lock_auth_title"

    const-string p3, "Lock Screen Auth"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p2, "Face ID Compact"

    const-string p3, "Fingerprint"

    const-string v0, "Auto (Fingerprint / Face ID)"

    const-string v4, "Face ID"

    filled-new-array {v0, v4, p2, p3}, [Ljava/lang/String;

    move-result-object v6

    const-string p2, "face_id_compact"

    const-string p3, "fingerprint"

    const-string v0, "auto"

    const-string v4, "face_id"

    filled-new-array {v0, v4, p2, p3}, [Ljava/lang/String;

    move-result-object v7

    const-string v4, "lock_auth_mode"

    const-string v5, "auto"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogRadio(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 358
    const-string p2, "zest_di_lock_width_title"

    invoke-direct {p0, p2, p4}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0x7e

    const-string v8, " dp"

    const-string v4, "lock_screen_compact_width"

    const/16 v5, 0x5a

    const/16 v6, 0xdc

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 359
    const-string p2, "zest_di_lock_fp_size_title"

    const-string p3, "Fingerprint Icon Size"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0x1c

    const-string v8, " dp"

    const-string v4, "lock_fingerprint_size_dp"

    const/16 v5, 0x10

    const/16 v6, 0x30

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    goto/16 :goto_209

    .line 360
    :cond_177
    const-string p2, "battery"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1e8

    .line 361
    const-string p2, "zest_di_bat_chg_title"

    const-string p3, "Show Charging"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v4, "battery_show_charging"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 362
    const-string p2, "zest_di_bat_norm_title"

    const-string p3, "Show Ringer Normal"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "battery_show_ringer_normal"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 363
    const-string p2, "zest_di_bat_vib_title"

    const-string p3, "Show Ringer Vibrate"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "battery_show_ringer_vibrate"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 364
    const-string p2, "zest_di_bat_sil_title"

    const-string p3, "Show Ringer Silent"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "battery_show_ringer_silent"

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSwitch(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 365
    const-string p2, "zest_di_bat_chg_dur_title"

    const-string p3, "Charging Duration"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    const-string v8, " s"

    const-string v4, "battery_charging_duration_sec"

    const/16 v6, 0xa

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 366
    const-string p2, "zest_di_bat_ring_dur_title"

    const-string p3, "Ringer Duration"

    invoke-direct {p0, p2, p3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x3

    const-string v8, " s"

    const-string v4, "battery_ringer_duration_sec"

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 367
    const/16 v7, 0x96

    const-string v8, " dp"

    const-string v3, "Compact Width"

    const-string v4, "battery_compact_width"

    const/16 v5, 0x64

    const/16 v6, 0x104

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    goto :goto_209

    .line 369
    :cond_1e8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "_compact_width"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xa0

    const-string v8, " dp"

    const-string v3, "Compact Width"

    const/16 v5, 0x64

    const/16 v6, 0x104

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->addDialogSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 372
    :goto_209
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 373
    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 374
    invoke-virtual {p1, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 375
    const p2, 0x104000a

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 376
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 377
    return-void
.end method

.method private strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 112
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 113
    if-nez v0, :cond_7

    return-object p2

    .line 114
    :cond_7
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 115
    if-eqz p1, :cond_1b

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_1b
    return-object p2
.end method

.method private updatePluginSummary(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 309
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    .line 310
    if-eqz p2, :cond_e

    const-string p2, "ON"

    goto :goto_10

    :cond_e
    const-string p2, "OFF"

    .line 311
    :goto_10
    const-string v0, ""

    invoke-direct {p0, p3, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->strRes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 312
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_34

    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u2022 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_34
    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 313
    return-void
.end method

.method private writePrefs(Lorg/json/JSONObject;)V
    .registers 5

    .line 75
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 76
    if-nez v0, :cond_7

    return-void

    .line 78
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_dynamicx_prefs"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 79
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_1f

    .line 81
    goto :goto_20

    .line 80
    :catchall_1f
    move-exception p1

    .line 82
    :goto_20
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 33
    const-string v0, "ZestDynamicIslandFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 38
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 43
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 44
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 45
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_dynamic_island_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 50
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 51
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    .line 52
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 56
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 57
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 58
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    .line 59
    return-void
.end method
