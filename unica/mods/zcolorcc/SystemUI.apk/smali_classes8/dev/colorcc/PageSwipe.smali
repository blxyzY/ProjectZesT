.class final Ldev/colorcc/PageSwipe;
.super Ljava/lang/Object;
.source "PageSwipe.java"


# static fields
.field private static final FOLLOW_NS:J = 0x7270e00L

.field private static volatile controls:F = 1.0f

.field private static final matrix:Landroid/graphics/Matrix;

.field static volatile moveRows:Z

.field private static volatile reportedAt:J

.field private static final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static volatile touching:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    .line 26
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/colorcc/PageSwipe;->matrix:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    .line 34
    sput-boolean v0, Ldev/colorcc/PageSwipe;->moveRows:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static collect(Landroid/view/View;)V
    .locals 5

    .line 88
    sget-object v0, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-nez p0, :cond_0

    goto/16 :goto_3

    .line 90
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_1

    .line 91
    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    .line 92
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    const-string v3, "notification_stack_scroller"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    .line 93
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 94
    :goto_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_3

    goto :goto_3

    .line 95
    :cond_3
    check-cast p0, Landroid/view/ViewGroup;

    .line 96
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/4 v1, 0x2

    .line 97
    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 98
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 99
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 100
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    .line 101
    :cond_4
    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v4, 0x1

    .line 102
    aget v4, v1, v4

    if-gt v4, v0, :cond_5

    sget-object v4, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    return-void
.end method

.method private static end()V
    .locals 4

    .line 108
    sget-wide v0, Ldev/colorcc/PageSwipe;->reportedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-void

    .line 109
    :cond_0
    sput-wide v2, Ldev/colorcc/PageSwipe;->reportedAt:J

    .line 110
    sget-object v0, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAnimationMatrix(Landroid/graphics/Matrix;)V

    goto :goto_0

    .line 111
    :cond_1
    sget-object v0, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method static following()Z
    .locals 4

    .line 44
    sget-wide v0, Ldev/colorcc/PageSwipe;->reportedAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    .line 45
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x7270e00

    cmp-long v0, v2, v0

    if-ltz v0, :cond_0

    sget-boolean v0, Ldev/colorcc/PageSwipe;->touching:Z

    if-nez v0, :cond_0

    invoke-static {}, Ldev/colorcc/Hook;->isSliding()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method static onSlide(Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 10

    .line 55
    const-string v0, "panelTransitionState"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    .line 56
    aget-object v2, p1, v1

    instance-of v3, v2, Ljava/lang/Enum;

    if-eqz v3, :cond_0

    check-cast v2, Ljava/lang/Enum;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    .line 57
    :goto_0
    const-string v3, "LEFT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_2

    const-string v3, "RIGHT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v5

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v4

    :goto_2
    if-ne v0, v1, :cond_b

    if-eqz v2, :cond_b

    .line 59
    aget-object v0, p1, v4

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3

    goto/16 :goto_7

    .line 63
    :cond_3
    aget-object v0, p1, v5

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/4 v2, 0x3

    .line 65
    aget-object p1, p1, v2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez p1, :cond_4

    goto :goto_3

    :cond_4
    sub-float v0, v2, v0

    :goto_3
    sput v0, Ldev/colorcc/PageSwipe;->controls:F

    .line 66
    sget-wide v6, Ldev/colorcc/PageSwipe;->reportedAt:J

    const-wide/16 v8, 0x0

    cmp-long p1, v6, v8

    if-nez p1, :cond_5

    goto :goto_4

    :cond_5
    move v4, v5

    .line 67
    :goto_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 68
    sput-wide v6, Ldev/colorcc/PageSwipe;->reportedAt:J

    .line 69
    const-string p1, "shadeRootView"

    invoke-static {p0, p1}, Ldev/colorcc/PageSwipe;->view(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz v4, :cond_6

    .line 70
    sget-boolean p1, Ldev/colorcc/PageSwipe;->moveRows:Z

    if-eqz p1, :cond_6

    invoke-static {p0}, Ldev/colorcc/PageSwipe;->collect(Landroid/view/View;)V

    :cond_6
    if-eqz p0, :cond_7

    .line 73
    sget-object p1, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p1

    cmpl-float p1, p1, v1

    if-eqz p1, :cond_7

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 74
    :cond_7
    sget p1, Ldev/colorcc/PageSwipe;->controls:F

    sub-float p1, v2, p1

    .line 75
    invoke-static {}, Ldev/colorcc/Hook;->isReversed()Z

    move-result v0

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_5

    :cond_8
    const/high16 v0, -0x40800000    # -1.0f

    :goto_5
    if-nez p0, :cond_9

    move p0, v5

    goto :goto_6

    .line 76
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    .line 79
    :goto_6
    sget-object v3, Ldev/colorcc/PageSwipe;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge v5, v4, :cond_a

    .line 80
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v4

    .line 81
    sget-object v6, Ldev/colorcc/PageSwipe;->matrix:Landroid/graphics/Matrix;

    int-to-float v7, p0

    mul-float/2addr v7, v0

    sub-float v4, v2, v4

    mul-float/2addr v7, v4

    invoke-virtual {v6, v7, v1}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 82
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setAnimationMatrix(Landroid/graphics/Matrix;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_a
    return-void

    .line 60
    :cond_b
    :goto_7
    invoke-static {}, Ldev/colorcc/PageSwipe;->end()V

    return-void
.end method

.method static shown()F
    .locals 1

    .line 50
    sget v0, Ldev/colorcc/PageSwipe;->controls:F

    return v0
.end method

.method private static view(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 115
    invoke-static {p0, p1}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 p1, 0x0

    .line 116
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "getView"

    invoke-static {p0, v0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method
