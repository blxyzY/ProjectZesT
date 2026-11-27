.class final Ldev/colorcc/Logic$Spring;
.super Ljava/lang/Object;
.source "Logic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Logic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Spring"
.end annotation


# static fields
.field static final BOUNCY:[F

.field static final BUZZ:[F

.field static final FLOOD:[F

.field static final JITTER:[F

.field private static final MAX_DT:F = 0.033333335f

.field static final MENU:[F

.field static final OPEN:[F

.field static final PAGE:[F

.field static final PRESS:[F

.field static final PRESS_IN:[F

.field static final PRESS_OUT:[F

.field static final PULL:[F

.field static final REVEAL:[F

.field static final SLOSH:[F

.field static final SNAPPY:[F

.field private static final SUB_STEP:F = 0.004166667f

.field static final SWING:[F

.field static final WOBBLE:[F


# instance fields
.field private damping:F

.field private stiffness:F

.field target:F

.field value:F

.field velocity:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 852
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    .line 853
    new-array v1, v0, [F

    fill-array-data v1, :array_1

    sput-object v1, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    .line 854
    new-array v1, v0, [F

    fill-array-data v1, :array_2

    sput-object v1, Ldev/colorcc/Logic$Spring;->PRESS:[F

    .line 856
    new-array v1, v0, [F

    fill-array-data v1, :array_3

    sput-object v1, Ldev/colorcc/Logic$Spring;->PRESS_IN:[F

    .line 858
    new-array v1, v0, [F

    fill-array-data v1, :array_4

    sput-object v1, Ldev/colorcc/Logic$Spring;->PRESS_OUT:[F

    .line 859
    new-array v1, v0, [F

    fill-array-data v1, :array_5

    sput-object v1, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    .line 864
    new-array v1, v0, [F

    fill-array-data v1, :array_6

    sput-object v1, Ldev/colorcc/Logic$Spring;->OPEN:[F

    const v1, 0x3ebd70a4    # 0.37f

    const v2, -0x41e66666    # -0.15f

    .line 869
    invoke-static {v1, v2}, Ldev/colorcc/Logic$Spring;->of(FF)[F

    move-result-object v1

    sput-object v1, Ldev/colorcc/Logic$Spring;->PULL:[F

    .line 874
    new-array v1, v0, [F

    fill-array-data v1, :array_7

    sput-object v1, Ldev/colorcc/Logic$Spring;->MENU:[F

    .line 882
    new-array v1, v0, [F

    fill-array-data v1, :array_8

    sput-object v1, Ldev/colorcc/Logic$Spring;->SWING:[F

    .line 884
    new-array v1, v0, [F

    fill-array-data v1, :array_9

    sput-object v1, Ldev/colorcc/Logic$Spring;->BUZZ:[F

    const v1, 0x3e8f5c29    # 0.28f

    const v2, 0x3df5c28f    # 0.12f

    .line 886
    invoke-static {v1, v2}, Ldev/colorcc/Logic$Spring;->of(FF)[F

    move-result-object v1

    sput-object v1, Ldev/colorcc/Logic$Spring;->PAGE:[F

    .line 888
    new-array v1, v0, [F

    fill-array-data v1, :array_a

    sput-object v1, Ldev/colorcc/Logic$Spring;->FLOOD:[F

    .line 890
    new-array v1, v0, [F

    fill-array-data v1, :array_b

    sput-object v1, Ldev/colorcc/Logic$Spring;->SLOSH:[F

    .line 892
    new-array v1, v0, [F

    fill-array-data v1, :array_c

    sput-object v1, Ldev/colorcc/Logic$Spring;->WOBBLE:[F

    .line 894
    new-array v0, v0, [F

    fill-array-data v0, :array_d

    sput-object v0, Ldev/colorcc/Logic$Spring;->JITTER:[F

    return-void

    :array_0
    .array-data 4
        0x43be0000    # 380.0f
        0x3f1eb852    # 0.62f
    .end array-data

    :array_1
    .array-data 4
        0x442f0000    # 700.0f
        0x3f59999a    # 0.85f
    .end array-data

    :array_2
    .array-data 4
        0x44160000    # 600.0f
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_3
    .array-data 4
        0x44610000    # 900.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x43d20000    # 420.0f
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_5
    .array-data 4
        0x43be0000    # 380.0f
        0x3f2e147b    # 0.68f
    .end array-data

    :array_6
    .array-data 4
        0x43b40000    # 360.0f
        0x3f51eb85    # 0.82f
    .end array-data

    :array_7
    .array-data 4
        0x43820000    # 260.0f
        0x3f3851ec    # 0.72f
    .end array-data

    :array_8
    .array-data 4
        0x43d20000    # 420.0f
        0x3df5c28f    # 0.12f
    .end array-data

    :array_9
    .array-data 4
        0x45160000    # 2400.0f
        0x3d8f5c29    # 0.07f
    .end array-data

    :array_a
    .array-data 4
        0x430c0000    # 140.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_b
    .array-data 4
        0x432a0000    # 170.0f
        0x3eb33333    # 0.35f
    .end array-data

    :array_c
    .array-data 4
        0x43960000    # 300.0f
        0x3e99999a    # 0.3f
    .end array-data

    :array_d
    .array-data 4
        0x44610000    # 900.0f
        0x3e19999a    # 0.15f
    .end array-data
.end method

.method constructor <init>([F)V
    .locals 0

    .line 905
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 906
    invoke-virtual {p0, p1}, Ldev/colorcc/Logic$Spring;->tune([F)V

    return-void
.end method

.method static of(FF)[F
    .locals 4

    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    double-to-float p0, v0

    mul-float/2addr p0, p0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    const/4 p1, 0x2

    .line 879
    new-array p1, p1, [F

    const/4 v1, 0x0

    aput p0, p1, v1

    const/4 p0, 0x1

    aput v0, p1, p0

    return-object p1
.end method


# virtual methods
.method step(F)Z
    .locals 5

    const v0, 0x3d088889

    .line 916
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_0
    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    const v0, 0x3b888889

    .line 918
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 919
    iget v1, p0, Ldev/colorcc/Logic$Spring;->velocity:F

    iget v2, p0, Ldev/colorcc/Logic$Spring;->stiffness:F

    iget v3, p0, Ldev/colorcc/Logic$Spring;->target:F

    iget v4, p0, Ldev/colorcc/Logic$Spring;->value:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    iget v3, p0, Ldev/colorcc/Logic$Spring;->damping:F

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    iput v1, p0, Ldev/colorcc/Logic$Spring;->velocity:F

    mul-float/2addr v1, v0

    add-float/2addr v4, v1

    .line 920
    iput v4, p0, Ldev/colorcc/Logic$Spring;->value:F

    sub-float/2addr p1, v0

    goto :goto_0

    .line 923
    :cond_0
    iget p1, p0, Ldev/colorcc/Logic$Spring;->target:F

    iget v1, p0, Ldev/colorcc/Logic$Spring;->value:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v1, 0x3ac49ba6    # 0.0015f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_1

    iget p1, p0, Ldev/colorcc/Logic$Spring;->velocity:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_1

    .line 924
    iget p1, p0, Ldev/colorcc/Logic$Spring;->target:F

    iput p1, p0, Ldev/colorcc/Logic$Spring;->value:F

    .line 925
    iput v0, p0, Ldev/colorcc/Logic$Spring;->velocity:F

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method tune([F)V
    .locals 2

    const/4 v0, 0x0

    .line 910
    aget v0, p1, v0

    iput v0, p0, Ldev/colorcc/Logic$Spring;->stiffness:F

    const/4 v1, 0x1

    .line 911
    aget p1, p1, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr p1, v0

    iput p1, p0, Ldev/colorcc/Logic$Spring;->damping:F

    return-void
.end method
