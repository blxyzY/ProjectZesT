.class final Ldev/colorcc/SpringStep;
.super Ljava/lang/Object;
.source "SpringStep.java"


# static fields
.field private static final SUB_STEP:F = 0.004166667f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static step([FFFFF)V
    .locals 7

    :goto_0
    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    if-lez v0, :cond_0

    const v0, 0x3b888889

    .line 11
    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x1

    .line 12
    aget v2, p0, v1

    const/4 v3, 0x0

    aget v4, p0, v3

    sub-float v5, p1, v4

    mul-float/2addr v5, p2

    mul-float v6, v2, p3

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v2, v5

    aput v2, p0, v1

    mul-float/2addr v2, v0

    add-float/2addr v4, v2

    .line 13
    aput v4, p0, v3

    sub-float/2addr p4, v0

    goto :goto_0

    :cond_0
    return-void
.end method
