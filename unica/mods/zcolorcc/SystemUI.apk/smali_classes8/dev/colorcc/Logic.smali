.class final Ldev/colorcc/Logic;
.super Ljava/lang/Object;
.source "Logic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/colorcc/Logic$Spring;
    }
.end annotation


# static fields
.field static final BLUETOOTH:I = 0x2

.field static final CASCADE_S:F = 0.25f

.field static final COMPONENTS:Ljava/lang/String; = "wbmlvsd"

.field static final DATA_GREEN:I = -0xe050ab

.field private static final DROP_MARGIN:F = 0.3f

.field private static final FULLY_OPEN:F = 0.99f

.field static final FX_BOB:I = 0x9

.field static final FX_DROP:I = 0x4

.field static final FX_FILL:I = 0xb

.field static final FX_FLICKER:I = 0x1

.field static final FX_FLIP:I = 0x8

.field static final FX_FLY:I = 0x2

.field static final FX_GROW:I = 0x7

.field static final FX_JUMP:I = 0xe

.field static final FX_POP:I = 0x0

.field static final FX_PULSE:I = 0x6

.field static final FX_SHAKE:I = 0xd

.field static final FX_SHUTTER:I = 0xc

.field static final FX_SPIN:I = 0x3

.field static final FX_SWING:I = 0x5

.field static final FX_TURN:I = 0xa

.field private static final MAX_PACE:F = 1.5f

.field static final MENU_BLUETOOTH:I = 0x2

.field static final MENU_DATA:I = 0x3

.field static final MENU_DND:I = 0x5

.field static final MENU_HOTSPOT:I = 0x4

.field static final MENU_NONE:I = 0x0

.field static final MENU_OUTPUT:I = 0x7

.field static final MENU_TORCH:I = 0x6

.field static final MENU_WIFI:I = 0x1

.field static final MENU_WORDS:[Ljava/lang/String;

.field static final MOBILE_DATA:I = 0x3

.field static final OTHER:I = 0x0

.field static final OWNER_PAGER:I = 0x1

.field static final OWNER_SHADE:I = 0x2

.field static final OWNER_UNDECIDED:I = 0x0

.field static final PIN:C = 'p'

.field private static final STAGGER_MAX_ORDER:I = 0x15

.field private static final STAGGER_SPAN:F = 0.16f

.field private static final STAGGER_STEP:F = 0.038f

.field static final TILES:C = 'g'

.field private static final TONE_PEAK:F = 140.0f

.field private static final TURN:F = 0.03f

.field static final WIFI:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 16
    const-string v6, "torch"

    const-string v7, "media_output"

    const-string v0, ""

    const-string v1, "wifi"

    const-string v2, "bluetooth"

    const-string v3, "mobile_data"

    const-string v4, "hotspot"

    const-string v5, "dnd"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/colorcc/Logic;->MENU_WORDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 937
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accent(Ljava/lang/String;I)I
    .locals 7

    if-nez p0, :cond_0

    goto :goto_0

    .line 779
    :cond_0
    invoke-static {p0}, Ldev/colorcc/Logic;->kind(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const p0, -0xe050ab

    return p0

    .line 780
    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 781
    const-string v5, "sleep"

    const-string v6, "bedtime"

    const-string v0, "flashlight"

    const-string v1, "torch"

    const-string v2, "dnd"

    const-string v3, "disturb"

    const-string v4, "zen"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p0, -0xb1c904

    return p0

    .line 782
    :cond_2
    const-string v0, "aeroplane"

    const-string v1, "flight"

    const-string v2, "airplane"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p0, -0x18b00

    return p0

    .line 783
    :cond_3
    const-string v0, "mute"

    const-string v1, "record"

    const-string v2, "rotat"

    const-string v3, "sound"

    const-string v4, "vibrat"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const p0, -0x22e4f1

    return p0

    .line 784
    :cond_4
    const-string v0, "eye"

    const-string v1, "bluelight"

    const-string v2, "power"

    const-string v3, "battery"

    const-string v4, "saver"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    const p0, -0xe4bf2

    return p0

    :cond_5
    :goto_0
    return p1
.end method

.method static alphaBounds([BIII)[I
    .locals 9

    const/4 v0, -0x1

    const/4 v1, 0x0

    move v4, p2

    move v5, p3

    move v2, v0

    move v3, v1

    :goto_0
    if-ge v3, p3, :cond_2

    move v6, v1

    :goto_1
    if-ge v6, p2, :cond_1

    mul-int v7, v3, p1

    add-int/2addr v7, v6

    .line 46
    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    const/16 v8, 0x10

    if-le v7, v8, :cond_0

    .line 47
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 48
    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 49
    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 50
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-gez v0, :cond_3

    const/4 p0, 0x0

    return-object p0

    :cond_3
    const/4 p0, 0x4

    .line 54
    new-array p0, p0, [I

    aput v4, p0, v1

    const/4 p1, 0x1

    aput v5, p0, p1

    const/4 p2, 0x2

    add-int/2addr v0, p1

    aput v0, p0, p2

    const/4 p2, 0x3

    add-int/2addr v2, p1

    aput v2, p0, p2

    return-object p0
.end method

.method static artTones([II)[I
    .locals 16

    move/from16 v0, p1

    const/4 v1, 0x6

    .line 803
    new-array v1, v1, [J

    const/4 v2, 0x2

    .line 804
    new-array v3, v2, [I

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v0, :cond_2

    move v7, v4

    :goto_1
    if-ge v7, v0, :cond_1

    mul-int v8, v5, v0

    add-int/2addr v8, v7

    .line 807
    aget v8, p0, v8

    add-int v9, v7, v5

    if-ge v9, v0, :cond_0

    move v9, v4

    goto :goto_2

    :cond_0
    move v9, v6

    :goto_2
    mul-int/lit8 v10, v9, 0x3

    .line 809
    aget-wide v11, v1, v10

    shr-int/lit8 v13, v8, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-long v13, v13

    add-long/2addr v11, v13

    aput-wide v11, v1, v10

    add-int/lit8 v11, v10, 0x1

    .line 810
    aget-wide v12, v1, v11

    shr-int/lit8 v14, v8, 0x8

    and-int/lit16 v14, v14, 0xff

    int-to-long v14, v14

    add-long/2addr v12, v14

    aput-wide v12, v1, v11

    add-int/2addr v10, v2

    .line 811
    aget-wide v11, v1, v10

    and-int/lit16 v8, v8, 0xff

    int-to-long v13, v8

    add-long/2addr v11, v13

    aput-wide v11, v1, v10

    .line 812
    aget v8, v3, v9

    add-int/2addr v8, v6

    aput v8, v3, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 815
    :cond_2
    new-array v0, v2, [I

    :goto_3
    if-ge v4, v2, :cond_3

    .line 817
    aget v5, v3, v4

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    mul-int/lit8 v7, v4, 0x3

    .line 818
    aget-wide v8, v1, v7

    long-to-float v8, v8

    int-to-float v5, v5

    div-float/2addr v8, v5

    add-int/lit8 v9, v7, 0x1

    aget-wide v9, v1, v9

    long-to-float v9, v9

    div-float/2addr v9, v5

    add-int/2addr v7, v2

    aget-wide v10, v1, v7

    long-to-float v7, v10

    div-float/2addr v7, v5

    invoke-static {v8, v9, v7}, Ldev/colorcc/Logic;->tone(FFF)I

    move-result v5

    aput v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    return-object v0
.end method

.method static beam(FF)I
    .locals 14

    const v0, 0x3ed70a3d    # 0.42f

    cmpg-float v1, p1, v0

    const v2, 0x3e19999a    # 0.15f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    div-float v0, p1, v0

    sub-float v0, v4, v0

    .line 584
    invoke-static {v0}, Ldev/colorcc/Logic;->cube(F)F

    move-result v0

    sub-float v0, v4, v0

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    goto :goto_0

    :cond_0
    sub-float v0, p1, v0

    const v1, 0x3f147ae2    # 0.58000004f

    div-float/2addr v0, v1

    .line 585
    invoke-static {v0}, Ldev/colorcc/Logic;->sq(F)F

    move-result v0

    sub-float v0, v4, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    :goto_0
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    goto :goto_1

    .line 586
    :cond_1
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    div-float v0, v1, v0

    :goto_1
    const v1, 0x3e4ccccd    # 0.2f

    const v5, 0x3f666666    # 0.9f

    .line 588
    invoke-static {v1, v5, p1}, Ldev/colorcc/Logic;->smooth(FFF)F

    move-result v1

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v6

    add-float/2addr v1, v2

    sub-float v1, v4, v1

    .line 589
    invoke-static {v1, v4, v0}, Ldev/colorcc/Logic;->smooth(FFF)F

    move-result v1

    sub-float v1, v4, v1

    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr v1, v2

    const v6, 0x3dcccccd    # 0.1f

    sub-float v7, p1, v6

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3ec28f5c    # 0.38f

    div-float/2addr v7, v8

    invoke-static {v7}, Ldev/colorcc/Logic;->sq(F)F

    move-result v7

    neg-float v7, v7

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v1, v7

    const/high16 v7, 0x3f400000    # 0.75f

    div-float v7, p0, v7

    .line 591
    invoke-static {v7}, Ldev/colorcc/Logic;->sq(F)F

    move-result v7

    const v8, 0x3da3d70a    # 0.08f

    sub-float v8, p1, v8

    const v9, 0x3e6147ae    # 0.22f

    div-float/2addr v8, v9

    invoke-static {v8}, Ldev/colorcc/Logic;->sq(F)F

    move-result v8

    add-float/2addr v7, v8

    neg-float v7, v7

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    double-to-float v7, v7

    const v8, 0x3f4ccccd    # 0.8f

    const v10, 0x3f866666    # 1.05f

    invoke-static {v8, v10, v0}, Ldev/colorcc/Logic;->smooth(FFF)F

    move-result v8

    sub-float v8, v4, v8

    mul-float/2addr v7, v8

    sub-float/2addr v0, v2

    const v2, 0x3e23d70a    # 0.16f

    div-float/2addr v0, v2

    cmpg-float v2, v0, v3

    if-lez v2, :cond_3

    cmpl-float v2, v0, v4

    if-ltz v2, :cond_2

    goto :goto_2

    :cond_2
    const-wide v10, 0x400921fb54442d18L    # Math.PI

    float-to-double v12, v0

    mul-double/2addr v12, v10

    .line 595
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v2, v10

    const v8, 0x3cf5c28f    # 0.03f

    invoke-static {v8, v6, p1}, Ldev/colorcc/Logic;->smooth(FFF)F

    move-result v6

    mul-float/2addr v2, v6

    const v6, 0x3ecccccd    # 0.4f

    invoke-static {v9, v6, p1}, Ldev/colorcc/Logic;->smooth(FFF)F

    move-result v6

    sub-float v6, v4, v6

    mul-float/2addr v2, v6

    sub-float v6, v4, v7

    mul-float/2addr v2, v6

    goto :goto_3

    :cond_3
    :goto_2
    move v2, v3

    .line 596
    :goto_3
    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v6, 0x3f0ccccd    # 0.55f

    mul-float v8, v2, v6

    invoke-static {v1, v8}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v8, 0x3b03126f    # 0.002f

    cmpg-float v8, v1, v8

    const/4 v9, 0x0

    if-gtz v8, :cond_4

    return v9

    :cond_4
    cmpg-float p0, p0, v3

    if-gez p0, :cond_5

    const/high16 p0, 0x43020000    # 130.0f

    mul-float/2addr v0, p0

    const/high16 p0, 0x42480000    # 50.0f

    goto :goto_4

    :cond_5
    const/high16 p0, 0x42b40000    # 90.0f

    mul-float/2addr v0, p0

    const/high16 p0, 0x433e0000    # 190.0f

    :goto_4
    add-float/2addr v0, p0

    .line 598
    invoke-static {v0, v6}, Ldev/colorcc/Logic;->hue(FF)I

    move-result p0

    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v6, 0x3f000000    # 0.5f

    .line 600
    invoke-static {v0, v6, p1}, Ldev/colorcc/Logic;->smooth(FFF)F

    move-result p1

    sub-float/2addr v4, v7

    mul-float/2addr p1, v4

    const/16 v0, 0x10

    move v4, v0

    :goto_5
    const/high16 v6, 0x437f0000    # 255.0f

    if-ltz v4, :cond_8

    if-ne v4, v0, :cond_6

    move v7, v3

    goto :goto_6

    :cond_6
    const/16 v7, 0x8

    if-ne v4, v7, :cond_7

    const/high16 v7, 0x41900000    # 18.0f

    goto :goto_6

    :cond_7
    const/high16 v7, 0x42080000    # 34.0f

    :goto_6
    mul-float/2addr v7, p1

    sub-float/2addr v6, v7

    shl-int/lit8 v7, v9, 0x8

    shr-int v8, p0, v4

    and-int/lit16 v8, v8, 0xff

    int-to-float v8, v8

    sub-float/2addr v8, v6

    mul-float/2addr v8, v2

    mul-float/2addr v8, v5

    add-float/2addr v6, v8

    .line 604
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    or-int v9, v7, v6

    add-int/lit8 v4, v4, -0x8

    goto :goto_5

    :cond_8
    mul-float/2addr v1, v6

    .line 606
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v9

    return p0
.end method

.method static below([[III)[[I
    .locals 7

    .line 708
    array-length v0, p0

    new-array v0, v0, [[I

    const/4 v1, 0x0

    move v2, v1

    .line 709
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    aget-object v3, p0, v2

    const/4 v4, 0x1

    aget v5, v3, v4

    if-lt v5, p1, :cond_0

    const/4 v6, 0x2

    new-array v6, v6, [I

    aget v3, v3, v1

    aput v3, v6, v1

    add-int/2addr v5, p2

    aput v5, v6, v4

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, [I

    :goto_1
    aput-object v6, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method static cascade(FFFF)F
    .locals 1

    const v0, 0x3d088889

    .line 147
    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    mul-float/2addr p2, p3

    const/high16 p3, 0x3e800000    # 0.25f

    div-float/2addr p2, p3

    add-float/2addr p0, p2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static clamp(F)F
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 76
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private static clear([I[I[[IIII)Z
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 465
    :goto_0
    array-length v2, p2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    if-eq v1, p3, :cond_1

    .line 466
    aget-object v2, p2, v1

    if-nez v2, :cond_0

    goto :goto_1

    .line 467
    :cond_0
    aget v4, v2, v0

    aget v5, p0, v1

    add-int/2addr v5, v4

    if-ge p4, v5, :cond_1

    aget v5, p0, p3

    add-int/2addr v5, p4

    if-ge v4, v5, :cond_1

    aget v2, v2, v3

    aget v3, p1, v1

    add-int/2addr v3, v2

    if-ge p5, v3, :cond_1

    aget v3, p1, p3

    add-int/2addr v3, p5

    if-ge v2, v3, :cond_1

    return v0

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method static clock(J)Ljava/lang/String;
    .locals 8

    const-wide/16 v0, 0x0

    .line 838
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    const-wide/16 v2, 0xe10

    .line 839
    div-long v2, p0, v2

    const-wide/16 v4, 0x3c

    div-long v6, p0, v4

    rem-long/2addr v6, v4

    rem-long/2addr p0, v4

    cmp-long v0, v2, v0

    if-lez v0, :cond_0

    .line 840
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 841
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static closing(ZFF)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    const v2, 0x3cf5c28f    # 0.03f

    if-eqz p0, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p1, p0

    if-gez p0, :cond_0

    add-float/2addr p2, v2

    cmpl-float p0, p1, p2

    if-gtz p0, :cond_0

    return v1

    :cond_0
    return v0

    :cond_1
    sub-float p0, p2, v2

    cmpg-float p0, p1, p0

    if-ltz p0, :cond_3

    const/4 p0, 0x0

    cmpg-float p1, p1, p0

    if-gtz p1, :cond_2

    cmpl-float p0, p2, p0

    if-lez p0, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method static closingSequence(F)F
    .locals 1

    const/high16 v0, 0x3e800000    # 0.25f

    sub-float/2addr p0, v0

    const v0, 0x3f3851ec    # 0.72f

    div-float/2addr p0, v0

    .line 197
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    return p0
.end method

.method static controlsPage(IIZ)Z
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    const/4 p0, 0x1

    if-eqz p1, :cond_0

    if-ne p1, p0, :cond_2

    :cond_0
    if-nez p1, :cond_1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    return p2
.end method

.method private static cube(F)F
    .locals 1

    mul-float v0, p0, p0

    mul-float/2addr v0, p0

    return v0
.end method

.method static detail([II)F
    .locals 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 652
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_1

    .line 653
    rem-int v4, v3, p1

    if-nez v4, :cond_0

    goto :goto_1

    .line 654
    :cond_0
    aget v4, p0, v3

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v3, -0x1

    aget v5, p0, v5

    shr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v0, v4

    add-int/lit8 v2, v2, 0x1

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    long-to-float p0, v0

    int-to-float p1, v2

    div-float/2addr p0, p1

    return p0
.end method

.method static dropIndex(IIFFI)I
    .locals 8

    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v2, 0x0

    move v3, p1

    :goto_0
    if-ge v2, p0, :cond_2

    .line 407
    rem-int v4, v2, p4

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    sub-float/2addr v4, p2

    float-to-double v6, v4

    div-int v4, v2, p4

    int-to-float v4, v4

    add-float/2addr v4, v5

    sub-float/2addr v4, p3

    float-to-double v4, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v4, v4

    if-ne v2, p1, :cond_0

    move v0, v4

    :cond_0
    cmpg-float v5, v4, v1

    if-gez v5, :cond_1

    move v3, v2

    move v1, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    sub-float/2addr v0, v1

    const p0, 0x3e99999a    # 0.3f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_3

    return v3

    :cond_3
    return p1
.end method

.method static effect(Ljava/lang/String;)I
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 754
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 755
    const-string v1, "flashlight"

    const-string v2, "torch"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 756
    :cond_1
    const-string v1, "aeroplane"

    const-string v2, "flight"

    const-string v3, "airplane"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x2

    return p0

    .line 757
    :cond_2
    const-string v1, "rotat"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 p0, 0x3

    return p0

    .line 758
    :cond_3
    const-string v1, "location"

    const-string v2, "gps"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 p0, 0x4

    return p0

    .line 760
    :cond_4
    const-string v7, "link"

    const-string v8, "dex"

    const-string v1, "wallet"

    const-string v2, "pay"

    const-string v3, "home"

    const-string v4, "device"

    const-string v5, "multi"

    const-string v6, "font"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 p0, 0xe

    return p0

    .line 761
    :cond_5
    const-string v7, "smartview"

    const-string v8, "mirror"

    const-string v1, "hotspot"

    const-string v2, "tether"

    const-string v3, "nfc"

    const-string v4, "share"

    const-string v5, "nearby"

    const-string v6, "cast"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p0, 0x6

    return p0

    .line 762
    :cond_6
    const-string v1, "wifi"

    const-string v2, "internet"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 p0, 0x7

    return p0

    .line 763
    :cond_7
    const-string v1, "bluetooth"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "bt"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto/16 :goto_0

    .line 764
    :cond_8
    const-string v1, "data"

    const-string v2, "cell"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/16 p0, 0x9

    return p0

    .line 765
    :cond_9
    const-string v1, "invert"

    const-string v2, "sync"

    const-string v3, "dark"

    const-string v4, "uimode"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 p0, 0xa

    return p0

    .line 766
    :cond_a
    const-string v7, "sleep"

    const-string v8, "bedtime"

    const-string v1, "dnd"

    const-string v2, "disturb"

    const-string v3, "zen"

    const-string v4, "night"

    const-string v5, "bluelight"

    const-string v6, "eye"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 p0, 0x5

    return p0

    .line 767
    :cond_b
    const-string v1, "battery"

    const-string v2, "saver"

    const-string v3, "power"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/16 p0, 0xb

    return p0

    .line 768
    :cond_c
    const-string v1, "camera"

    const-string v2, "qr"

    const-string v3, "record"

    const-string v4, "screenshot"

    const-string v5, "capture"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/16 p0, 0xc

    return p0

    .line 769
    :cond_d
    const-string v1, "alarm"

    const-string v2, "ringer"

    const-string v3, "sound"

    const-string v4, "vibrat"

    const-string v5, "mute"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/colorcc/Logic;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/16 p0, 0xd

    return p0

    :cond_e
    return v0

    :cond_f
    :goto_0
    const/16 p0, 0x8

    return p0
.end method

.method static elementTarget(FI)F
    .locals 1

    const/16 v0, 0x15

    .line 114
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3d1ba5e3    # 0.038f

    mul-float/2addr p1, v0

    sub-float/2addr p0, p1

    const p1, 0x3e23d70a    # 0.16f

    div-float/2addr p0, p1

    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    return p0
.end method

.method static encode([[I[[I)Ljava/lang/String;
    .locals 6

    .line 528
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 529
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    .line 530
    aget-object v3, p0, v2

    aget v3, v3, v1

    const/16 v4, 0x24

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v3, p0, v2

    const/4 v5, 0x1

    aget v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v3, p1, v1

    aget v3, v3, v2

    .line 531
    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v3, p1, v5

    aget v3, v3, v2

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 533
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static encodePins(Ljava/util/Map;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 239
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 240
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 241
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    const/4 v5, 0x1

    aget v3, v3, v5

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 242
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    invoke-static {v1}, Ldev/colorcc/Logic;->pinSize([I)[I

    move-result-object v1

    .line 243
    aget v3, v1, v4

    if-ne v3, v5, :cond_2

    aget v3, v1, v5

    if-eq v3, v5, :cond_0

    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget v3, v1, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget v1, v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 245
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static encodeTunes([[F)Ljava/lang/String;
    .locals 9

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 273
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 274
    array-length v5, v4

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_1

    aget v7, v4, v6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-nez v8, :cond_0

    const-string v8, ""

    goto :goto_2

    :cond_0
    const-string v8, ","

    :goto_2
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 276
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fit(CII)[I
    .locals 5

    .line 553
    invoke-static {p0}, Ldev/colorcc/Logic;->limits(C)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 554
    aget v1, v0, v1

    const/4 v2, 0x1

    aget v3, v0, v2

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v1, 0x2

    aget v3, v0, v1

    const/4 v4, 0x3

    aget v0, v0, v4

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 555
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    const/16 v0, 0x6c

    if-eq p0, v0, :cond_0

    const/16 v0, 0x76

    if-ne p0, v0, :cond_1

    :cond_0
    if-ne p1, v2, :cond_1

    if-ne p2, v2, :cond_1

    goto :goto_0

    :cond_1
    move v1, p2

    .line 558
    :goto_0
    filled-new-array {p1, v1}, [I

    move-result-object p0

    return-object p0
.end method

.method static flick(F)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    div-float/2addr p0, v0

    .line 130
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    return p0
.end method

.method private static free(Ljava/util/List;IIII)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[Z>;IIII)Z"
        }
    .end annotation

    move v0, p2

    :goto_0
    add-int v1, p2, p4

    if-ge v0, v1, :cond_2

    .line 388
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    move v1, p1

    :goto_1
    add-int v2, p1, p3

    if-ge v1, v2, :cond_1

    .line 390
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static varargs has(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 792
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 793
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static hue(FF)I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x5

    :goto_0
    const/4 v2, 0x1

    if-lt v1, v2, :cond_0

    int-to-float v2, v1

    const/high16 v3, 0x42700000    # 60.0f

    div-float v3, p0, v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40c00000    # 6.0f

    rem-float/2addr v2, v3

    shl-int/lit8 v0, v0, 0x8

    const/high16 v3, 0x40800000    # 4.0f

    sub-float/2addr v3, v2

    .line 614
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, p1

    sub-float/2addr v3, v2

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    or-int/2addr v0, v2

    add-int/lit8 v1, v1, -0x2

    goto :goto_0

    :cond_0
    return v0
.end method

.method static kind(Ljava/lang/String;)I
    .locals 1

    .line 34
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "internet"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 35
    :cond_0
    const-string v0, "bt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "Bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 36
    :cond_1
    const-string v0, "cell"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "cellular"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "mobile_data"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "MobileData"

    .line 37
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x3

    return p0

    :cond_4
    :goto_1
    const/4 p0, 0x2

    return p0

    :cond_5
    :goto_2
    const/4 p0, 0x1

    return p0
.end method

.method static layout(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 307
    const-string v0, "wbmlvsd"

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x74

    .line 308
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_3

    .line 309
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 310
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_2

    aget-char v5, p0, v4

    .line 311
    const-string v6, "cCmMrRt"

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gez v5, :cond_1

    return-object v0

    .line 313
    :cond_1
    const-string v11, "ds"

    const-string v12, ""

    const-string v6, "wb"

    const-string v7, "bw"

    const-string v8, "mlv"

    const-string v9, "lvm"

    const-string v10, "sd"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    move-result-object v6

    aget-object v5, v6, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 315
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 317
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 318
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 319
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v4, p0

    :goto_1
    if-ge v2, v4, :cond_7

    aget-char v5, p0, v2

    .line 320
    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    .line 321
    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gez v7, :cond_4

    const/16 v7, 0x67

    if-ne v6, v7, :cond_5

    :cond_4
    invoke-static {v6}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_6

    :cond_5
    return-object v0

    .line 322
    :cond_6
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 323
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 325
    :cond_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static level([FIF)F
    .locals 1

    .line 715
    array-length v0, p0

    if-ge p1, v0, :cond_0

    aget p0, p0, p1

    return p0

    :cond_0
    const/4 p1, 0x1

    aget p0, p0, p1

    mul-float/2addr p0, p2

    return p0
.end method

.method static lift([[I[I)[[I
    .locals 8

    .line 488
    array-length v0, p0

    new-array v0, v0, [[I

    const/4 v1, 0x0

    move v2, v1

    .line 489
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget-object v3, p0, v2

    invoke-virtual {v3}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 490
    :cond_0
    invoke-static {p0, p1}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_1
    if-ltz v2, :cond_7

    move v4, v1

    move v5, v3

    .line 492
    :goto_2
    array-length v6, p0

    if-ge v4, v6, :cond_3

    aget-object v6, p0, v4

    aget v6, v6, v3

    if-lt v2, v6, :cond_2

    aget v7, p1, v4

    add-int/2addr v6, v7

    if-lt v2, v6, :cond_1

    goto :goto_3

    :cond_1
    move v6, v1

    goto :goto_4

    :cond_2
    :goto_3
    move v6, v3

    :goto_4
    and-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    if-nez v5, :cond_4

    goto :goto_6

    :cond_4
    move v4, v1

    .line 494
    :goto_5
    array-length v5, p0

    if-ge v4, v5, :cond_6

    .line 495
    aget-object v5, p0, v4

    aget v5, v5, v3

    if-le v5, v2, :cond_5

    aget-object v5, v0, v4

    aget v6, v5, v3

    sub-int/2addr v6, v3

    aput v6, v5, v3

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_6
    :goto_6
    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_7
    return-object v0
.end method

.method static liftWith([[I[II)[[I
    .locals 3

    .line 479
    array-length v0, p0

    add-int/lit8 v1, v0, 0x1

    .line 480
    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    .line 481
    invoke-static {p0, p1}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p2, 0x0

    filled-new-array {p2, p0}, [I

    move-result-object p0

    aput-object p0, v2, v0

    .line 483
    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    invoke-static {v2, p0}, Ldev/colorcc/Logic;->lift([[I[I)[[I

    move-result-object p0

    return-object p0
.end method

.method static limits(C)[I
    .locals 4

    .line 542
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    const/16 v0, 0x67

    const/4 v1, 0x4

    if-eq p0, v0, :cond_3

    const/16 v0, 0x73

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p0, v0, :cond_2

    const/16 v0, 0x76

    if-eq p0, v0, :cond_1

    const/16 v0, 0x6c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x6d

    if-eq p0, v0, :cond_0

    .line 547
    filled-new-array {v3, v1, v3, v2}, [I

    move-result-object p0

    return-object p0

    .line 543
    :cond_0
    filled-new-array {v2, v1, v2, v1}, [I

    move-result-object p0

    return-object p0

    .line 544
    :cond_1
    filled-new-array {v3, v1, v3, v1}, [I

    move-result-object p0

    return-object p0

    .line 545
    :cond_2
    filled-new-array {v2, v1, v3, v3}, [I

    move-result-object p0

    return-object p0

    .line 546
    :cond_3
    filled-new-array {v1, v1, v1, v1}, [I

    move-result-object p0

    return-object p0
.end method

.method static menu(Ljava/lang/String;)I
    .locals 2

    .line 20
    invoke-static {p0}, Ldev/colorcc/Logic;->kind(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    return v1

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    return v1

    .line 24
    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 25
    const-string v0, "custom("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    return v1

    .line 26
    :cond_3
    const-string v0, "hotspot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x4

    return p0

    .line 27
    :cond_4
    const-string v0, "dnd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "donotdisturb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 28
    :cond_5
    const-string v0, "flash"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "torch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_0

    :cond_6
    return v1

    :cond_7
    :goto_0
    const/4 p0, 0x6

    return p0

    :cond_8
    :goto_1
    const/4 p0, 0x5

    return p0
.end method

.method static nearest([I[I[[II[II)[I
    .locals 17

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/4 v6, 0x0

    move v0, v6

    move v7, v0

    .line 446
    :goto_0
    array-length v1, v2

    const/4 v8, 0x1

    if-ge v0, v1, :cond_1

    .line 447
    aget-object v1, v2, v0

    if-eqz v1, :cond_0

    if-eq v0, v3, :cond_0

    aget v1, v1, v8

    aget v4, p1, v0

    add-int/2addr v1, v4

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    const-wide v4, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move v1, v6

    :goto_1
    if-gt v1, v7, :cond_6

    move-object v9, v0

    move-wide v10, v4

    move v4, v6

    .line 452
    :goto_2
    aget v0, p0, v3

    add-int/2addr v0, v4

    move/from16 v12, p5

    if-gt v0, v12, :cond_5

    .line 453
    aget v0, p4, v6

    sub-int v0, v4, v0

    int-to-double v13, v0

    aget v0, p4, v8

    sub-int v0, v1, v0

    move v15, v6

    move/from16 v16, v7

    int-to-double v6, v0

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    cmpg-double v0, v6, v10

    const/4 v13, 0x2

    if-gez v0, :cond_2

    move-object/from16 v0, p0

    move v5, v1

    move-object/from16 v1, p1

    .line 454
    invoke-static/range {v0 .. v5}, Ldev/colorcc/Logic;->clear([I[I[[IIII)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 456
    new-array v9, v13, [I

    aput v4, v9, v15

    aput v5, v9, v8

    move-wide v10, v6

    goto :goto_3

    :cond_2
    move v5, v1

    .line 452
    :cond_3
    :goto_3
    aget v0, p0, p3

    if-ne v0, v13, :cond_4

    goto :goto_4

    :cond_4
    move v13, v8

    :goto_4
    add-int/2addr v4, v13

    move-object/from16 v2, p2

    move/from16 v3, p3

    move v1, v5

    move v6, v15

    move/from16 v7, v16

    goto :goto_2

    :cond_5
    move v5, v1

    move v15, v6

    move/from16 v16, v7

    add-int/lit8 v1, v5, 0x1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object v0, v9

    move-wide v4, v10

    goto :goto_1

    :cond_6
    return-object v0
.end method

.method static nextSize(CII)[I
    .locals 3

    .line 330
    invoke-static {p0}, Ldev/colorcc/Logic;->limits(C)[I

    move-result-object v0

    const/4 v1, 0x1

    .line 331
    aget v2, v0, v1

    if-ge p1, v2, :cond_0

    add-int/2addr p1, v1

    invoke-static {p0, p1, p2}, Ldev/colorcc/Logic;->fit(CII)[I

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p1, 0x0

    .line 332
    aget p1, v0, p1

    const/4 v2, 0x3

    aget v2, v0, v2

    if-ge p2, v2, :cond_1

    add-int/2addr p2, v1

    goto :goto_0

    :cond_1
    const/4 p2, 0x2

    aget p2, v0, p2

    :goto_0
    invoke-static {p0, p1, p2}, Ldev/colorcc/Logic;->fit(CII)[I

    move-result-object p0

    return-object p0
.end method

.method static onControlPage(ZZ)Z
    .locals 0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static openPace(F)F
    .locals 1

    const/high16 v0, 0x40000000    # 2.0f

    sub-float/2addr p0, v0

    const/high16 v0, 0x40c00000    # 6.0f

    div-float/2addr p0, v0

    .line 125
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p0, v0

    return p0
.end method

.method static openingSequence(F)F
    .locals 1

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 135
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static pageAfterFling(IIFI)I
    .locals 2

    int-to-double v0, p0

    int-to-double p0, p1

    div-double/2addr v0, p0

    const/4 p0, 0x0

    cmpl-float p0, p2, p0

    if-lez p0, :cond_0

    .line 71
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    :goto_0
    double-to-int p0, p0

    add-int/lit8 p3, p3, -0x1

    .line 72
    invoke-static {p3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static pages(II)I
    .locals 1

    const/4 v0, 0x1

    if-gtz p0, :cond_0

    return v0

    :cond_0
    add-int/2addr p0, p1

    sub-int/2addr p0, v0

    .line 58
    div-int/2addr p0, p1

    return p0
.end method

.method static pinSize([I)[I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz p0, :cond_0

    .line 284
    array-length v3, p0

    const/4 v4, 0x4

    if-lt v3, v4, :cond_0

    new-array v3, v1, [I

    aget v1, p0, v1

    aput v1, v3, v0

    const/4 v0, 0x3

    aget p0, p0, v0

    aput p0, v3, v2

    return-object v3

    :cond_0
    new-array p0, v1, [I

    aput v2, p0, v0

    aput v2, p0, v2

    return-object p0
.end method

.method static pins(Ljava/lang/String;)Ljava/util/LinkedHashMap;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .line 218
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    if-nez p0, :cond_0

    goto/16 :goto_5

    .line 220
    :cond_0
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_7

    aget-object v4, p0, v3

    .line 221
    const-string v5, "\t"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 222
    array-length v5, v4

    const/4 v6, 0x3

    const/4 v7, 0x5

    if-eq v5, v6, :cond_1

    array-length v5, v4

    if-ne v5, v7, :cond_6

    :cond_1
    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_4

    :cond_2
    const/4 v5, 0x1

    .line 224
    :try_start_0
    aget-object v8, v4, v5

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    aget-object v9, v4, v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 225
    array-length v10, v4

    if-ne v10, v7, :cond_3

    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    goto :goto_1

    :cond_3
    move v6, v5

    :goto_1
    array-length v10, v4

    const/4 v11, 0x4

    if-ne v10, v7, :cond_4

    aget-object v7, v4, v11

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_2

    :cond_4
    move v7, v5

    :goto_2
    const/16 v10, 0x70

    .line 226
    invoke-static {v10, v6, v7}, Ldev/colorcc/Logic;->fit(CII)[I

    move-result-object v10

    if-ltz v8, :cond_6

    add-int v12, v8, v6

    if-gt v12, v11, :cond_6

    if-ltz v9, :cond_6

    .line 227
    aget v11, v10, v2

    if-ne v11, v6, :cond_6

    aget v10, v10, v5

    if-ne v10, v7, :cond_6

    .line 228
    aget-object v4, v4, v2

    if-ne v6, v5, :cond_5

    if-ne v7, v5, :cond_5

    filled-new-array {v8, v9}, [I

    move-result-object v5

    goto :goto_3

    :cond_5
    filled-new-array {v8, v9, v6, v7}, [I

    move-result-object v5

    :goto_3
    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    :goto_5
    return-object v0
.end method

.method static place([I[II)[[I
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 368
    array-length v2, v0

    new-array v2, v2, [[I

    .line 369
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    .line 370
    :goto_0
    array-length v6, v0

    if-ge v5, v6, :cond_7

    .line 371
    aget v6, v0, v5

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    aget v8, p1, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/4 v9, 0x2

    if-ne v6, v9, :cond_0

    goto :goto_1

    :cond_0
    move v9, v7

    :goto_1
    move v10, v4

    .line 373
    :goto_2
    aget-object v11, v2, v5

    if-nez v11, :cond_6

    move v11, v4

    :goto_3
    add-int v12, v11, v6

    if-gt v12, v1, :cond_5

    .line 374
    aget-object v13, v2, v5

    if-nez v13, :cond_5

    .line 375
    invoke-static {v3, v11, v10, v6, v8}, Ldev/colorcc/Logic;->free(Ljava/util/List;IIII)Z

    move-result v13

    if-nez v13, :cond_1

    goto :goto_7

    :cond_1
    move v13, v10

    :goto_4
    add-int v14, v10, v8

    if-ge v13, v14, :cond_4

    .line 377
    :goto_5
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v14

    if-gt v14, v13, :cond_2

    new-array v14, v1, [Z

    invoke-interface {v3, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_2
    move v14, v11

    :goto_6
    if-ge v14, v12, :cond_3

    .line 378
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Z

    aput-boolean v7, v15, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 380
    :cond_4
    filled-new-array {v11, v10}, [I

    move-result-object v12

    aput-object v12, v2, v5

    :goto_7
    add-int/2addr v11, v9

    goto :goto_3

    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_7
    return-object v2
.end method

.method static revealTarget(FZ)F
    .locals 0

    if-eqz p1, :cond_0

    .line 104
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static rows([[I[I)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 720
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_0

    aget-object v2, p0, v0

    const/4 v3, 0x1

    aget v2, v2, v3

    aget v3, p1, v0

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method static rubber(FF)F
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_0

    return v0

    :cond_0
    mul-float v0, p0, p1

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    mul-float/2addr p0, v1

    add-float/2addr p1, p0

    div-float/2addr v0, p1

    return v0
.end method

.method static seekColor([I)I
    .locals 9

    .line 668
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x18

    move v3, v2

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget v4, p0, v1

    shr-int/lit8 v5, v4, 0x10

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v6, v4, 0x8

    and-int/lit16 v6, v6, 0xff

    and-int/lit16 v7, v4, 0xff

    .line 670
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v8, v5

    if-le v8, v3, :cond_0

    move v2, v4

    move v3, v8

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    const/4 p0, -0x1

    return p0

    :cond_2
    shr-int/lit8 p0, v2, 0x10

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    shr-int/lit8 v0, v2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    and-int/lit16 v1, v2, 0xff

    int-to-float v1, v1

    .line 678
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {p0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {p0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v3, v2, v3

    div-float v4, v3, v2

    const v5, 0x3f266666    # 0.65f

    .line 680
    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3ee66666    # 0.45f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float p0, v2, p0

    mul-float/2addr p0, v4

    div-float/2addr p0, v3

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float p0, v5, p0

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr p0, v6

    .line 681
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    sub-float v0, v2, v0

    mul-float/2addr v0, v4

    div-float/2addr v0, v3

    sub-float v0, v5, v0

    mul-float/2addr v0, v6

    .line 682
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-float/2addr v2, v1

    mul-float/2addr v4, v2

    div-float/2addr v4, v3

    sub-float/2addr v5, v4

    mul-float/2addr v5, v6

    .line 683
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, -0x1000000

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v2

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p0, v0

    or-int/2addr p0, v1

    return p0
.end method

.method static shove([I[I[[IIIII)[[I
    .locals 7

    .line 432
    array-length v0, p2

    new-array v3, v0, [[I

    .line 433
    filled-new-array {p4, p5}, [I

    move-result-object p4

    aput-object p4, v3, p3

    const/4 p4, 0x0

    move v4, p4

    .line 434
    :goto_0
    array-length p5, p2

    if-ge v4, p5, :cond_2

    if-eq v4, p3, :cond_0

    .line 435
    aget-object p5, p2, v4

    aget v5, p5, p4

    const/4 v0, 0x1

    aget v6, p5, v0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Ldev/colorcc/Logic;->clear([I[I[[IIII)Z

    move-result p0

    if-eqz p0, :cond_1

    aget-object p0, p2, v4

    aput-object p0, v3, v4

    goto :goto_1

    :cond_0
    move-object v1, p0

    move-object v2, p1

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    move-object p0, v1

    move-object p1, v2

    goto :goto_0

    :cond_2
    move-object v1, p0

    move-object v2, p1

    move v4, p4

    .line 437
    :goto_2
    array-length p0, p2

    if-ge v4, p0, :cond_4

    .line 438
    aget-object p0, v3, v4

    if-nez p0, :cond_3

    aget-object v5, p2, v4

    move v6, p6

    invoke-static/range {v1 .. v6}, Ldev/colorcc/Logic;->nearest([I[I[[II[II)[I

    move-result-object p0

    aput-object p0, v3, v4

    goto :goto_3

    :cond_3
    move v6, p6

    :goto_3
    add-int/lit8 v4, v4, 0x1

    move p6, v6

    goto :goto_2

    :cond_4
    return-object v3
.end method

.method static sizes(Ljava/lang/String;Ljava/lang/String;)[[I
    .locals 8

    .line 563
    invoke-static {p1}, Ldev/colorcc/Logic;->spans(Ljava/lang/String;)[[I

    move-result-object v0

    .line 564
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz p0, :cond_3

    .line 565
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v3, v1, 0x4

    if-eq v2, v3, :cond_0

    goto :goto_2

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    mul-int/lit8 v4, v3, 0x4

    add-int/lit8 v5, v4, 0x2

    .line 567
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x24

    invoke-static {v5, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/lit8 v4, v4, 0x3

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    .line 568
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v5, v4}, Ldev/colorcc/Logic;->fit(CII)[I

    move-result-object v6

    .line 569
    aget v7, v6, v2

    if-ne v7, v5, :cond_2

    const/4 v7, 0x1

    aget v6, v6, v7

    if-eq v6, v4, :cond_1

    goto :goto_1

    .line 570
    :cond_1
    aget-object v6, v0, v2

    aput v5, v6, v3

    .line 571
    aget-object v5, v0, v7

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 569
    :cond_2
    :goto_1
    invoke-static {p1}, Ldev/colorcc/Logic;->spans(Ljava/lang/String;)[[I

    move-result-object p0

    return-object p0

    :cond_3
    :goto_2
    return-object v0
.end method

.method private static smooth(FFF)F
    .locals 0

    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    .line 620
    invoke-static {p2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method static smooth([III)V
    .locals 18

    move/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, p2

    .line 630
    array-length v3, v1

    new-array v3, v3, [I

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x2

    if-ge v5, v6, :cond_7

    if-nez v5, :cond_0

    move-object v7, v1

    goto :goto_1

    :cond_0
    move-object v7, v3

    :goto_1
    if-nez v5, :cond_1

    move-object v8, v3

    goto :goto_2

    :cond_1
    move-object v8, v1

    :goto_2
    move v9, v4

    :goto_3
    if-ge v9, v2, :cond_6

    move v10, v4

    :goto_4
    if-ge v10, v0, :cond_5

    mul-int v11, v9, v0

    add-int v12, v11, v10

    if-nez v5, :cond_2

    add-int/lit8 v13, v10, -0x1

    .line 636
    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int/2addr v13, v11

    goto :goto_5

    :cond_2
    add-int/lit8 v13, v9, -0x1

    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    mul-int/2addr v13, v0

    add-int/2addr v13, v10

    :goto_5
    if-nez v5, :cond_3

    add-int/lit8 v14, v0, -0x1

    add-int/lit8 v15, v10, 0x1

    .line 637
    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    add-int/2addr v11, v14

    goto :goto_6

    :cond_3
    add-int/lit8 v11, v2, -0x1

    add-int/lit8 v14, v9, 0x1

    invoke-static {v11, v14}, Ljava/lang/Math;->min(II)I

    move-result v11

    mul-int/2addr v11, v0

    add-int/2addr v11, v10

    :goto_6
    move v14, v4

    move v15, v14

    :goto_7
    const/16 v4, 0x20

    if-ge v14, v4, :cond_4

    .line 640
    aget v4, v7, v13

    ushr-int/2addr v4, v14

    and-int/lit16 v4, v4, 0xff

    aget v16, v7, v12

    move/from16 v17, v6

    ushr-int v6, v16, v14

    and-int/lit16 v6, v6, 0xff

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v4, v6

    aget v6, v7, v11

    ushr-int/2addr v6, v14

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v4, v6

    add-int/lit8 v4, v4, 0x2

    div-int/lit8 v4, v4, 0x4

    shl-int/2addr v4, v14

    or-int/2addr v15, v4

    add-int/lit8 v14, v14, 0x8

    move/from16 v6, v17

    goto :goto_7

    :cond_4
    move/from16 v17, v6

    .line 643
    aput v15, v8, v12

    add-int/lit8 v10, v10, 0x1

    const/4 v4, 0x0

    goto :goto_4

    :cond_5
    move/from16 v17, v6

    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x0

    goto :goto_3

    :cond_6
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x0

    goto :goto_0

    :cond_7
    return-void
.end method

.method static snap(FIII)I
    .locals 2

    int-to-float v0, p3

    div-float v1, p0, v0

    .line 422
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-int/2addr v1, p3

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 p3, 0x0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p3, p1

    sub-float/2addr p0, p3

    .line 423
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr v0, p3

    const p3, 0x3e99999a    # 0.3f

    add-float/2addr v0, p3

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    return p2

    :cond_0
    return p1
.end method

.method static spanH(C)I
    .locals 1

    .line 350
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    const/16 v0, 0x67

    if-ne p0, v0, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    const/16 v0, 0x6d

    if-eq p0, v0, :cond_2

    const/16 v0, 0x6c

    if-eq p0, v0, :cond_2

    const/16 v0, 0x76

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x2

    return p0
.end method

.method static spanW(C)I
    .locals 1

    const/16 v0, 0x42

    if-eq p0, v0, :cond_1

    const/16 v0, 0x44

    if-eq p0, v0, :cond_1

    const/16 v0, 0x4d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x53

    if-eq p0, v0, :cond_0

    const/16 v0, 0x57

    if-eq p0, v0, :cond_1

    const/16 v0, 0x67

    if-eq p0, v0, :cond_0

    const/16 v0, 0x6c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x76

    if-eq p0, v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 p0, 0x4

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static spans(Ljava/lang/String;)[[I
    .locals 6

    .line 726
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x0

    aput v1, v2, v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    move v2, v0

    .line 727
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_0

    .line 728
    aget-object v4, v1, v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ldev/colorcc/Logic;->spanW(C)I

    move-result v5

    aput v5, v4, v2

    .line 729
    aget-object v4, v1, v3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ldev/colorcc/Logic;->spanH(C)I

    move-result v5

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static spots(Ljava/lang/String;Ljava/lang/String;I)[[I
    .locals 12

    .line 506
    invoke-static {p0, p1}, Ldev/colorcc/Logic;->sizes(Ljava/lang/String;Ljava/lang/String;)[[I

    move-result-object v0

    .line 507
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez p0, :cond_1

    :cond_0
    move v3, v2

    goto :goto_0

    .line 509
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit8 v4, v1, 0x4

    if-ne v3, v4, :cond_2

    const/4 v3, 0x4

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit8 v4, v1, 0x2

    if-ne v3, v4, :cond_0

    const/4 v3, 0x2

    :goto_0
    const/4 v4, 0x1

    if-nez v3, :cond_3

    .line 510
    aget-object p0, v0, v2

    aget-object p1, v0, v4

    invoke-static {p0, p1, p2}, Ldev/colorcc/Logic;->place([I[II)[[I

    move-result-object p0

    return-object p0

    .line 512
    :cond_3
    aget-object v5, v0, v4

    invoke-virtual {v5}, [I->clone()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, [I

    const/16 v5, 0x67

    .line 513
    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-ltz p1, :cond_4

    .line 514
    aput v2, v7, p1

    .line 515
    :cond_4
    new-array v8, v1, [[I

    move v9, v2

    :goto_1
    if-ge v9, v1, :cond_7

    mul-int p1, v3, v9

    .line 517
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x24

    invoke-static {v5, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v10

    add-int/2addr p1, v4

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v11

    if-ltz v10, :cond_6

    if-ltz v11, :cond_6

    .line 518
    aget-object v6, v0, v2

    aget p1, v6, v9

    add-int/2addr p1, v10

    if-gt p1, p2, :cond_6

    invoke-static/range {v6 .. v11}, Ldev/colorcc/Logic;->clear([I[I[[IIII)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_2

    .line 521
    :cond_5
    filled-new-array {v10, v11}, [I

    move-result-object p1

    aput-object p1, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 519
    :cond_6
    :goto_2
    aget-object p0, v0, v2

    aget-object p1, v0, v4

    invoke-static {p0, p1, p2}, Ldev/colorcc/Logic;->place([I[II)[[I

    move-result-object p0

    return-object p0

    :cond_7
    return-object v8
.end method

.method static springAt([FF)F
    .locals 8

    const/4 v0, 0x0

    .line 152
    aget v0, p0, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x1

    aget p0, p0, v1

    mul-float v1, p0, p0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v1, v3

    mul-float/2addr v1, v0

    neg-float v3, p0

    mul-float/2addr v3, v0

    mul-float/2addr v3, p1

    float-to-double v3, v3

    .line 153
    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr p1, v1

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float p1, v6

    mul-float/2addr p0, v0

    div-float/2addr p0, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr p0, v0

    add-float/2addr p1, p0

    mul-float/2addr v3, p1

    sub-float/2addr v2, v3

    return v2
.end method

.method static springPeak([F)F
    .locals 3

    const/4 v0, 0x0

    .line 164
    aget v0, p0, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x1

    .line 165
    aget p0, p0, v1

    mul-float/2addr p0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float p0, v1

    mul-float/2addr v0, p0

    const p0, 0x40490fdb    # (float)Math.PI

    div-float/2addr p0, v0

    return p0
.end method

.method static springSpeed([FF)F
    .locals 5

    const/4 v0, 0x0

    .line 158
    aget v1, p0, v0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/4 v2, 0x1

    aget v2, p0, v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v4, v2, v2

    sub-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v1

    neg-float v2, v2

    mul-float/2addr v2, v1

    mul-float/2addr v2, p1

    float-to-double v1, v2

    .line 159
    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float v1, v1

    aget p0, p0, v0

    mul-float/2addr v1, p0

    div-float/2addr v1, v3

    mul-float/2addr v3, p1

    float-to-double p0, v3

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    mul-float/2addr v1, p0

    return v1
.end method

.method static springTimeOf([FF)F
    .locals 5

    .line 170
    invoke-static {p0}, Ldev/colorcc/Logic;->springPeak([F)F

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x1e

    const/high16 v4, 0x40000000    # 2.0f

    if-ge v2, v3, :cond_1

    add-float v3, v1, v0

    div-float/2addr v3, v4

    .line 173
    invoke-static {p0, v3}, Ldev/colorcc/Logic;->springAt([FF)F

    move-result v4

    cmpg-float v4, v4, p1

    if-gez v4, :cond_0

    move v1, v3

    goto :goto_1

    :cond_0
    move v0, v3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    add-float/2addr v1, v0

    div-float/2addr v1, v4

    return v1
.end method

.method private static sq(F)F
    .locals 0

    mul-float/2addr p0, p0

    return p0
.end method

.method static stretch(FFF)F
    .locals 0

    .line 934
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    mul-float/2addr p0, p1

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static swipeOwner(FFFZZ)I
    .locals 1

    .line 63
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float p2, v0, p2

    if-gtz p2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 64
    :cond_0
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p1, p1, p2

    const/4 p2, 0x2

    if-ltz p1, :cond_1

    return p2

    :cond_1
    const/4 p1, 0x0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_2

    if-eqz p4, :cond_3

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_3
    return p2
.end method

.method static takesTouches(FF)Z
    .locals 1

    const v0, 0x3f7d70a4    # 0.99f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_0

    cmpl-float p0, p1, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static thumb(I)I
    .locals 2

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method static tilesRow([[I[II)I
    .locals 7

    .line 693
    invoke-static {p0, p1}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v1, 0x1

    move v2, v1

    :cond_0
    if-eqz v2, :cond_2

    move v2, v0

    move v3, v2

    .line 696
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_0

    .line 697
    aget-object v4, p0, v3

    aget v4, v4, v1

    if-ge v4, p2, :cond_1

    aget v5, p1, v3

    add-int v6, v4, v5

    if-le v6, p2, :cond_1

    add-int p2, v4, v5

    move v2, v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return p2
.end method

.method static toLinear(FFF)F
    .locals 0

    .line 85
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    sub-float/2addr p2, p1

    mul-float/2addr p0, p2

    add-float/2addr p1, p0

    return p1
.end method

.method static toSlider(FFF)F
    .locals 1

    cmpg-float v0, p2, p1

    if-gtz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    sub-float/2addr p0, p1

    sub-float/2addr p2, p1

    div-float/2addr p0, p2

    .line 89
    invoke-static {p0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    return p0
.end method

.method static tone(FFF)I
    .locals 4

    const v0, 0x3e991687    # 0.299f

    mul-float/2addr v0, p0

    const v1, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    sub-float/2addr p0, v0

    const v1, 0x3faccccd    # 1.35f

    mul-float/2addr p0, v1

    add-float/2addr p0, v0

    sub-float/2addr p1, v0

    mul-float/2addr p1, v1

    add-float/2addr p1, v0

    sub-float/2addr p2, v0

    mul-float/2addr p2, v1

    add-float/2addr v0, p2

    const/4 p2, 0x3

    .line 826
    new-array v1, p2, [F

    const/4 v2, 0x0

    aput p0, v1, v2

    const/4 p0, 0x1

    aput p1, v1, p0

    const/4 p1, 0x2

    aput v0, v1, p1

    .line 827
    aget v0, v1, v2

    aget p0, v1, p0

    aget p1, v1, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p1, 0x430c0000    # 140.0f

    div-float/2addr p1, p0

    const p0, 0x3fcccccd    # 1.6f

    .line 828
    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, -0x1000000

    :goto_0
    if-ge v2, p2, :cond_0

    .line 830
    aget v0, v1, v2

    mul-float/2addr v0, p0

    const/high16 v3, 0x437f0000    # 255.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-int/lit8 v3, v2, 0x8

    rsub-int/lit8 v3, v3, 0x10

    shl-int/2addr v0, v3

    or-int/2addr p1, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return p1
.end method

.method static tunes(Ljava/lang/String;II)[[F
    .locals 8

    const/4 v0, 0x2

    .line 253
    new-array v1, v0, [I

    const/4 v2, 0x1

    aput p2, v1, v2

    const/4 v3, 0x0

    aput p1, v1, v3

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    .line 254
    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v1, v5

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v7}, Ljava/util/Arrays;->fill([FF)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    goto :goto_2

    .line 256
    :cond_1
    const-string v4, ","

    invoke-virtual {p0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 257
    array-length v4, p0

    mul-int v5, p1, p2

    if-eq v4, v5, :cond_2

    goto :goto_2

    .line 258
    :cond_2
    new-array v0, v0, [I

    aput p2, v0, v2

    aput p1, v0, v3

    sget-object p1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    .line 260
    :goto_1
    :try_start_0
    array-length v0, p0

    if-ge v3, v0, :cond_4

    .line 261
    aget-object v0, p0, v3

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    .line 262
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    .line 263
    :cond_3
    div-int v2, v3, p2

    aget-object v2, p1, v2

    rem-int v4, v3, p2

    aput v0, v2, v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    return-object p1

    :catch_0
    :cond_5
    :goto_2
    return-object v1
.end method

.method static withTiles(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 7

    const/16 v0, 0x67

    .line 289
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_0

    filled-new-array {p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 290
    :cond_0
    invoke-static {p1, p0}, Ldev/colorcc/Logic;->sizes(Ljava/lang/String;Ljava/lang/String;)[[I

    move-result-object v1

    const/4 v2, 0x4

    .line 291
    invoke-static {p1, p0, v2}, Ldev/colorcc/Logic;->spots(Ljava/lang/String;Ljava/lang/String;I)[[I

    move-result-object p1

    .line 292
    array-length v2, p1

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    .line 293
    array-length v4, p1

    aget-object v5, v1, v3

    invoke-static {p1, v5}, Ldev/colorcc/Logic;->rows([[I[I)I

    move-result v5

    const/4 v6, 0x0

    filled-new-array {v6, v5}, [I

    move-result-object v5

    aput-object v5, v2, v4

    .line 294
    aget-object v4, v1, v6

    array-length v5, p1

    add-int/2addr v5, v3

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    aget-object v1, v1, v3

    array-length v5, p1

    add-int/2addr v5, v3

    invoke-static {v1, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    filled-new-array {v4, v1}, [[I

    move-result-object v1

    .line 295
    aget-object v4, v1, v6

    array-length v5, p1

    invoke-static {v0}, Ldev/colorcc/Logic;->spanW(C)I

    move-result v6

    aput v6, v4, v5

    .line 296
    aget-object v3, v1, v3

    array-length p1, p1

    invoke-static {v0}, Ldev/colorcc/Logic;->spanH(C)I

    move-result v4

    aput v4, v3, p1

    .line 297
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, v1}, Ldev/colorcc/Logic;->encode([[I[[I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
