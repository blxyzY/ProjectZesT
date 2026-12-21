.class final Ldev/flexy/controlcenter/PopNotif;
.super Ljava/lang/Object;
.source "PopNotif.java"


# static fields
.field private static final ACCEL:Landroid/view/animation/PathInterpolator;

.field private static final ARGS:[Ljava/lang/Object;

.field static final BAND_PAD:F = 20.0f

.field private static final BASE:[F

.field private static final CARD:[F

.field private static final COL:[F

.field private static final DECEL:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_MS:J = 0x1ccL

.field private static final EXIT_MS:J = 0xe6L

.field private static final G_DRAG:I = 0x1

.field private static final G_IGNORE:I = 0x3

.field private static final G_NONE:I = 0x0

.field private static final G_OTHER:I = 0x2

.field private static final HELPER:Ljava/lang/String; = "com.android.systemui.shade.SecTabletHorizontalPanelPositionHelper"

.field private static final OFF_PAD:F = 48.0f

.field private static final PLACE:Ljava/lang/Runnable;

.field private static final READ:[F

.field private static final SETTLE_MS:J = 0x140L

.field private static final SHADE:I = 0x1

.field private static final SLOC:[I

.field private static final WINDOW:Ljava/lang/String; = "com.android.systemui.shade.NotificationShadeWindowView"

.field private static active:Z

.field private static actualLooked:Z

.field private static anim:Landroid/animation/ValueAnimator;

.field private static baseKnown:Z

.field private static baseLogged:Z

.field private static calling:Z

.field private static cardKnown:Z

.field private static columnLogged:Z

.field private static density:F

.field private static downX:F

.field private static downY:F

.field private static exiting:Z

.field private static fActual:Ljava/lang/reflect/Field;

.field private static fCenter:Ljava/lang/reflect/Field;

.field private static fCtl:Ljava/lang/reflect/Field;

.field private static fLeft:Ljava/lang/reflect/Field;

.field private static fStack:Ljava/lang/reflect/Field;

.field private static fState:Ljava/lang/reflect/Field;

.field private static failed:Z

.field private static gesture:I

.field private static grabX:F

.field private static helper:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static in:F

.field private static mSet:Ljava/lang/reflect/Method;

.field private static moving:Z

.field private static own:Z

.field private static placePosted:Z

.field private static ready:Z

.field private static resetting:Z

.field private static slop:F

.field private static velocity:Landroid/view/VelocityTracker;

.field private static x:F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x4

    const/4 v4, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    .line 95
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e23d70a    # 0.16f

    const v2, 0x3e99999a    # 0.3f

    invoke-direct {v0, v1, v3, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->DECEL:Landroid/view/animation/PathInterpolator;

    .line 96
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v3, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->ACCEL:Landroid/view/animation/PathInterpolator;

    .line 98
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    .line 118
    sput v3, Ldev/flexy/controlcenter/PopNotif;->in:F

    .line 124
    new-array v0, v5, [F

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    .line 125
    new-array v0, v5, [F

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->READ:[F

    .line 132
    new-array v0, v4, [F

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    .line 137
    new-array v0, v5, [F

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->COL:[F

    .line 138
    new-array v0, v4, [I

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    .line 158
    const/high16 v0, 0x41c00000    # 24.0f

    sput v0, Ldev/flexy/controlcenter/PopNotif;->slop:F

    .line 159
    const v0, 0x40266666    # 2.6f

    sput v0, Ldev/flexy/controlcenter/PopNotif;->density:F

    .line 162
    new-array v0, v4, [Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    .line 503
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->PLACE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .prologue
    .line 79
    sput-boolean p0, Ldev/flexy/controlcenter/PopNotif;->resetting:Z

    return p0
.end method

.method static synthetic access$100()Z
    .locals 1

    .prologue
    .line 79
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->active:Z

    return v0
.end method

.method static synthetic access$200()Z
    .locals 1

    .prologue
    .line 79
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .prologue
    .line 79
    sput-boolean p0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    return p0
.end method

.method static synthetic access$302(F)F
    .locals 0

    .prologue
    .line 79
    sput p0, Ldev/flexy/controlcenter/PopNotif;->x:F

    return p0
.end method

.method static synthetic access$400()F
    .locals 1

    .prologue
    .line 79
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v0

    return v0
.end method

.method static synthetic access$500()V
    .locals 0

    .prologue
    .line 79
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->push()V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .prologue
    .line 79
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PopNotif;->fail(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$700()Landroid/animation/ValueAnimator;
    .locals 1

    .prologue
    .line 79
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;

    return-object v0
.end method

.method static synthetic access$702(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .prologue
    .line 79
    sput-object p0, Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$802(F)F
    .locals 0

    .prologue
    .line 79
    sput p0, Ldev/flexy/controlcenter/PopNotif;->in:F

    return p0
.end method

.method static synthetic access$900()V
    .locals 0

    .prologue
    .line 79
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->backToControlCenter()V

    return-void
.end method

.method private static animate(FFFFJLandroid/view/animation/PathInterpolator;Z)V
    .locals 2

    .prologue
    .line 418
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    .line 419
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    .line 420
    sput-boolean p7, Ldev/flexy/controlcenter/PopNotif;->exiting:Z

    .line 421
    sput p0, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 422
    sput p2, Ldev/flexy/controlcenter/PopNotif;->in:F

    .line 423
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->push()V

    .line 424
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 425
    invoke-virtual {v0, p4, p5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 426
    invoke-virtual {v0, p6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 427
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->lambdaFactory$(FFFF)Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 434
    new-instance v1, Ldev/flexy/controlcenter/PopNotif$2;

    invoke-direct {v1, p1, p3, p7}, Ldev/flexy/controlcenter/PopNotif$2;-><init>(FFZ)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 457
    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;

    .line 458
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 459
    return-void

    .line 424
    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static backToControlCenter()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 475
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 479
    :goto_0
    if-nez v0, :cond_1

    .line 481
    sget v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v1

    sget v2, Ldev/flexy/controlcenter/PopNotif;->in:F

    const/high16 v3, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x140

    sget-object v6, Ldev/flexy/controlcenter/PopNotif;->DECEL:Landroid/view/animation/PathInterpolator;

    invoke-static/range {v0 .. v7}, Ldev/flexy/controlcenter/PopNotif;->animate(FFFFJLandroid/view/animation/PathInterpolator;Z)V

    .line 487
    :cond_0
    :goto_1
    return-void

    .line 476
    :catch_0
    move-exception v0

    .line 477
    const-string v1, "pop-over notifications: back"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v7

    goto :goto_0

    .line 484
    :cond_1
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    .line 485
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v0

    .line 486
    instance-of v1, v0, Ldev/flexy/controlcenter/CCView;

    if-eqz v1, :cond_0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->enterFromSide()V

    goto :goto_1
.end method

.method private static column([F)Z
    .locals 14

    .prologue
    .line 687
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stack()Landroid/view/View;

    move-result-object v1

    .line 688
    instance-of v0, v1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 689
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-gtz v0, :cond_1

    .line 690
    :cond_0
    const/4 v0, 0x0

    .line 729
    :goto_0
    return v0

    :cond_1
    move-object v0, v1

    .line 692
    check-cast v0, Landroid/view/ViewGroup;

    .line 693
    const v6, 0x7f7fffff    # Float.MAX_VALUE

    .line 694
    const v5, 0x7f7fffff    # Float.MAX_VALUE

    .line 695
    const v4, -0x800001

    .line 696
    const v3, -0x800001

    .line 697
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v8

    .line 698
    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    move v7, v2

    :goto_1
    if-ge v7, v9, :cond_6

    .line 699
    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 700
    if-eqz v10, :cond_b

    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_b

    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_b

    .line 701
    invoke-virtual {v10}, Landroid/view/View;->getAlpha()F

    move-result v2

    const/4 v11, 0x0

    cmpg-float v2, v2, v11

    if-gtz v2, :cond_2

    move v2, v3

    .line 698
    :goto_2
    add-int/lit8 v7, v7, 0x1

    move v3, v2

    goto :goto_1

    .line 704
    :cond_2
    invoke-static {v10}, Ldev/flexy/controlcenter/PopNotif;->drawnHeight(Landroid/view/View;)I

    move-result v2

    .line 705
    if-gtz v2, :cond_3

    move v2, v3

    goto :goto_2

    .line 706
    :cond_3
    invoke-virtual {v10}, Landroid/view/View;->getLeft()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v10}, Landroid/view/View;->getTranslationX()F

    move-result v12

    add-float/2addr v11, v12

    .line 707
    invoke-virtual {v10}, Landroid/view/View;->getTop()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v10}, Landroid/view/View;->getTranslationY()F

    move-result v13

    add-float/2addr v12, v13

    .line 708
    int-to-float v2, v2

    add-float/2addr v2, v12

    .line 709
    const/4 v13, 0x0

    cmpg-float v13, v2, v13

    if-lez v13, :cond_b

    if-lez v8, :cond_4

    int-to-float v13, v8

    cmpl-float v13, v12, v13

    if-ltz v13, :cond_4

    move v2, v3

    goto :goto_2

    .line 710
    :cond_4
    invoke-static {v6, v11}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 711
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v11

    invoke-static {v4, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 712
    const/4 v10, 0x0

    invoke-static {v10, v12}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-static {v5, v10}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 713
    if-lez v8, :cond_5

    int-to-float v10, v8

    invoke-static {v2, v10}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :cond_5
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_2

    .line 715
    :cond_6
    cmpg-float v0, v4, v6

    if-lez v0, :cond_7

    cmpg-float v0, v3, v5

    if-gtz v0, :cond_8

    :cond_7
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 716
    :cond_8
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 717
    const/4 v0, 0x0

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    add-float/2addr v1, v6

    aput v1, p0, v0

    .line 718
    const/4 v0, 0x1

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    add-float/2addr v1, v5

    aput v1, p0, v0

    .line 719
    const/4 v0, 0x2

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    add-float/2addr v1, v4

    aput v1, p0, v0

    .line 720
    const/4 v0, 0x3

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    add-float/2addr v1, v3

    aput v1, p0, v0

    .line 721
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->columnLogged:Z

    if-nez v0, :cond_9

    .line 722
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->columnLogged:Z

    .line 723
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pop-over notifications: column "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    aget v1, p0, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    aget v1, p0, v1

    .line 724
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    aget v1, p0, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x3

    aget v1, p0, v1

    .line 725
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readCard()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 727
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ", card "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    .line 725
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    .line 726
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v3, 0x3

    aget v2, v2, v3

    .line 727
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 723
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 729
    :cond_9
    const/4 v0, 0x1

    goto/16 :goto_0

    .line 727
    :cond_a
    const-string v0, ", no card"

    goto :goto_3

    :cond_b
    move v2, v3

    goto/16 :goto_2
.end method

.method static columnRight()F
    .locals 3

    .prologue
    .line 493
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    if-eqz v0, :cond_2

    sget v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 494
    :goto_0
    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->baseKnown:Z

    if-nez v1, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readBase()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 495
    :cond_0
    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->active:Z

    if-eqz v1, :cond_1

    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    if-nez v1, :cond_1

    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->placeLater(F)V

    .line 496
    :cond_1
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    add-float/2addr v0, v1

    .line 499
    :goto_1
    return v0

    .line 493
    :cond_2
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v0

    goto :goto_0

    .line 498
    :cond_3
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readCard()Z

    move-result v1

    if-nez v1, :cond_4

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_1

    .line 499
    :cond_4
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    add-float/2addr v0, v1

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    add-float/2addr v0, v1

    goto :goto_1
.end method

.method private static drag(F)V
    .locals 3

    .prologue
    .line 767
    sget v0, Ldev/flexy/controlcenter/PopNotif;->grabX:F

    sub-float v1, p0, v0

    .line 768
    const/4 v0, 0x0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_1

    .line 769
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v0

    .line 770
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    .line 772
    :goto_1
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v1

    add-float/2addr v0, v1

    sput v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 773
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Ldev/flexy/controlcenter/PopNotif;->in:F

    .line 774
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->push()V

    .line 775
    return-void

    .line 770
    :cond_0
    const/16 v0, 0x7d0

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method private static drawnHeight(Landroid/view/View;)I
    .locals 4

    .prologue
    const/4 v1, 0x1

    .line 734
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->actualLooked:Z

    if-nez v0, :cond_1

    .line 735
    sput-boolean v1, Ldev/flexy/controlcenter/PopNotif;->actualLooked:Z

    .line 736
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    .line 739
    :try_start_0
    const-string v1, "mActualHeight"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 740
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v2, v3, :cond_0

    .line 741
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 742
    sput-object v1, Ldev/flexy/controlcenter/PopNotif;->fActual:Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    .line 752
    :cond_0
    :goto_1
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fActual:Ljava/lang/reflect/Field;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->actualLooked:Z

    .line 754
    :cond_1
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fActual:Ljava/lang/reflect/Field;

    .line 755
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 757
    :try_start_1
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v0

    .line 762
    :goto_2
    return v0

    .line 745
    :catch_0
    move-exception v1

    .line 737
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 758
    :catch_1
    move-exception v0

    .line 762
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    goto :goto_2

    .line 747
    :catch_2
    move-exception v0

    goto :goto_1
.end method

.method private static endGesture()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 797
    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->own:Z

    .line 798
    sput v0, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    .line 799
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 800
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 801
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    .line 803
    :cond_0
    return-void
.end method

.method private static enter()V
    .locals 8

    .prologue
    .line 408
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v1

    .line 409
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->offLeft()F

    move-result v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x1cc

    sget-object v6, Ldev/flexy/controlcenter/PopNotif;->DECEL:Landroid/view/animation/PathInterpolator;

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Ldev/flexy/controlcenter/PopNotif;->animate(FFFFJLandroid/view/animation/PathInterpolator;Z)V

    .line 410
    return-void
.end method

.method private static fail(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .prologue
    .line 808
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->failed:Z

    if-eqz v0, :cond_0

    .line 812
    :goto_0
    return-void

    .line 809
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->failed:Z

    .line 810
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pop-over notifications: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (left as One UI places them)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 811
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    goto :goto_0
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .prologue
    .line 816
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 817
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 820
    :goto_0
    return-object v0

    .line 819
    :catch_0
    move-exception v0

    .line 820
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static in()F
    .locals 1

    .prologue
    .line 265
    sget v0, Ldev/flexy/controlcenter/PopNotif;->in:F

    return v0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .locals 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 170
    :try_start_0
    const-string v0, "com.android.systemui.shade.SecTabletHorizontalPanelPositionHelper"

    const/4 v3, 0x0

    invoke-static {v0, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 176
    :try_start_1
    const-string v3, "leftMost"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/PopNotif;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/PopNotif;->fLeft:Ljava/lang/reflect/Field;

    .line 177
    const-string v3, "panelCenter"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/PopNotif;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/PopNotif;->fCenter:Ljava/lang/reflect/Field;

    .line 178
    const-string v3, "isQsSTATE"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/PopNotif;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/PopNotif;->fState:Ljava/lang/reflect/Field;

    .line 179
    const-string v3, "setHorizontalPanelTranslation"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/PopNotif;->mSet:Ljava/lang/reflect/Method;

    .line 181
    sget-object v3, Ldev/flexy/controlcenter/PopNotif;->mSet:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 182
    const-string v3, "notificationStackScrollLayoutController"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/PopNotif;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/PopNotif;->fCtl:Ljava/lang/reflect/Field;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 187
    sget-object v3, Ldev/flexy/controlcenter/PopNotif;->fLeft:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_0

    sget-object v3, Ldev/flexy/controlcenter/PopNotif;->fCenter:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_0

    sget-object v3, Ldev/flexy/controlcenter/PopNotif;->fState:Ljava/lang/reflect/Field;

    if-nez v3, :cond_4

    .line 188
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pop-over notifications: leftMost "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fLeft:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", panelCenter "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fCenter:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_2

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", isQsSTATE "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Ldev/flexy/controlcenter/PopNotif;->fState:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_3

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (left as One UI places them)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 238
    :goto_3
    return-void

    .line 171
    :catch_0
    move-exception v0

    .line 172
    const-string v0, "pop-over notifications: no com.android.systemui.shade.SecTabletHorizontalPanelPositionHelper (left as One UI places them)"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_3

    .line 183
    :catch_1
    move-exception v0

    .line 184
    const-string v1, "pop-over notifications: members"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_1
    move v0, v2

    .line 188
    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    move v1, v2

    goto :goto_2

    .line 195
    :cond_4
    :try_start_2
    const-string v1, "com.android.systemui.shade.NotificationShadeWindowView"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_3

    move-result-object v1

    .line 201
    :try_start_3
    const-string v2, "pop-over position helper"

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 203
    const-string v2, "setHorizontalPanelTranslation"

    const-string v3, "pop-over notifications place"

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v4

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 207
    const-string v2, "resetHorizontalPanelPosition"

    new-instance v3, Ldev/flexy/controlcenter/PopNotif$1;

    invoke-direct {v3}, Ldev/flexy/controlcenter/PopNotif$1;-><init>()V

    invoke-static {v0, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 226
    const-string v0, "dispatchTouchEvent"

    const-string v2, "pop-over notifications touch"

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 233
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->ready:Z

    .line 234
    const-string v0, "pop-over notifications: hooked"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    .line 235
    :catch_2
    move-exception v0

    .line 236
    const-string v1, "pop-over notifications: hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 196
    :catch_3
    move-exception v0

    .line 197
    const-string v0, "pop-over notifications: no com.android.systemui.shade.NotificationShadeWindowView (left as One UI places them)"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_3
.end method

.method static synthetic lambda$animate$3(FFFFLandroid/animation/ValueAnimator;)V
    .locals 2

    .prologue
    .line 428
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;

    if-eq v0, p4, :cond_0

    .line 433
    :goto_0
    return-void

    .line 429
    :cond_0
    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 430
    sub-float v1, p1, p0

    mul-float/2addr v1, v0

    add-float/2addr v1, p0

    sput v1, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 431
    sub-float v1, p3, p2

    mul-float/2addr v0, v1

    add-float/2addr v0, p2

    sput v0, Ldev/flexy/controlcenter/PopNotif;->in:F

    .line 432
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->push()V

    goto :goto_0
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 202
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 204
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/PopNotif;->steer(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installHooks$2(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 228
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    instance-of v0, v0, Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v2

    check-cast v1, Landroid/view/MotionEvent;

    .line 229
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/PopNotif;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 232
    :cond_0
    return-void
.end method

.method static synthetic lambda$static$4()V
    .locals 1

    .prologue
    .line 504
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->placePosted:Z

    .line 505
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->place()V

    .line 506
    return-void
.end method

.method private static leftEnd()F
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 310
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readBase()Z

    move-result v0

    if-nez v0, :cond_1

    .line 341
    :cond_0
    :goto_0
    return v2

    .line 311
    :cond_1
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v1

    .line 313
    instance-of v0, v1, Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_4

    move-object v0, v1

    .line 314
    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 315
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->tablet()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_4

    .line 316
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->safeInsets()Landroid/graphics/Rect;

    move-result-object v3

    .line 317
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->gridRightGap()F

    move-result v4

    iget v5, v3, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, v3, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    .line 319
    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    mul-float/2addr v0, v5

    add-float/2addr v0, v3

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 320
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40400000    # 3.0f

    div-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 323
    :cond_2
    :goto_1
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_0

    .line 324
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    aget v1, v1, v6

    sub-float v2, v0, v1

    .line 325
    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->baseLogged:Z

    if-nez v1, :cond_0

    .line 326
    sput-boolean v7, Ldev/flexy/controlcenter/PopNotif;->baseLogged:Z

    .line 327
    const-string v1, ""

    .line 328
    sget-object v3, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 330
    if-eqz v3, :cond_3

    .line 331
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ", One UI\'s leftMost "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Ldev/flexy/controlcenter/PopNotif;->fLeft:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", panelCenter "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Ldev/flexy/controlcenter/PopNotif;->fCenter:Ljava/lang/reflect/Field;

    .line 332
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 337
    :cond_3
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pop-over notifications: laid out "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    aget v4, v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    aget v4, v4, v7

    .line 338
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", left end "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " (translation "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 339
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 337
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 334
    :catch_0
    move-exception v3

    goto :goto_2

    :cond_4
    move v0, v2

    goto/16 :goto_1
.end method

.method private static offLeft()F
    .locals 4

    .prologue
    const/high16 v3, 0x42400000    # 48.0f

    .line 401
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readBase()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    neg-float v0, v0

    sub-float/2addr v0, v3

    .line 404
    :goto_0
    return v0

    .line 402
    :cond_0
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readCard()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    add-float/2addr v0, v1

    neg-float v0, v0

    sub-float/2addr v0, v3

    goto :goto_0

    .line 403
    :cond_1
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v0

    .line 404
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    :goto_1
    int-to-float v0, v0

    sub-float v0, v1, v0

    goto :goto_0

    :cond_2
    const/16 v0, 0x7d0

    goto :goto_1
.end method

.method static onSplitState(II)V
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 273
    if-eq p1, v0, :cond_1

    .line 274
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    .line 279
    :cond_0
    :goto_0
    return-void

    .line 277
    :cond_1
    if-eq p0, v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->possible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 278
    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const v1, 0x3f7d70a4    # 0.99f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->active:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->enter()V

    goto :goto_0
.end method

.method private static outside(FF)Z
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 636
    const/high16 v2, 0x41400000    # 12.0f

    sget v3, Ldev/flexy/controlcenter/PopNotif;->density:F

    mul-float/2addr v3, v2

    .line 637
    const/high16 v2, 0x42600000    # 56.0f

    sget v4, Ldev/flexy/controlcenter/PopNotif;->density:F

    mul-float/2addr v4, v2

    .line 638
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->readCard()Z

    move-result v5

    .line 639
    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->COL:[F

    invoke-static {v2}, Ldev/flexy/controlcenter/PopNotif;->column([F)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 640
    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->COL:[F

    aget v2, v2, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 641
    if-eqz v5, :cond_0

    sget-object v4, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    aget v4, v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 642
    :cond_0
    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    .line 650
    :cond_1
    :goto_0
    return v0

    .line 644
    :cond_2
    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->COL:[F

    aget v2, v2, v0

    sub-float/2addr v2, v3

    cmpg-float v2, p0, v2

    if-ltz v2, :cond_3

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->COL:[F

    aget v2, v2, v6

    add-float/2addr v2, v3

    cmpl-float v2, p0, v2

    if-lez v2, :cond_1

    :cond_3
    move v0, v1

    goto :goto_0

    .line 646
    :cond_4
    if-eqz v5, :cond_1

    .line 647
    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    aget v5, v2, v0

    sget-boolean v2, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    if-eqz v2, :cond_6

    sget v2, Ldev/flexy/controlcenter/PopNotif;->x:F

    :goto_1
    add-float/2addr v2, v5

    .line 648
    sget-object v5, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    aget v5, v5, v6

    add-float/2addr v5, v2

    .line 649
    sget-object v6, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    aget v6, v6, v1

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    cmpg-float v4, p1, v4

    if-ltz v4, :cond_1

    .line 650
    sub-float/2addr v2, v3

    cmpg-float v2, p0, v2

    if-ltz v2, :cond_5

    add-float v2, v5, v3

    cmpl-float v2, p0, v2

    if-lez v2, :cond_1

    :cond_5
    move v0, v1

    goto :goto_0

    .line 647
    :cond_6
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v2

    goto :goto_1
.end method

.method private static place()V
    .locals 3

    .prologue
    .line 524
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->active:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->failed:Z

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->calling:Z

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->resetting:Z

    if-nez v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_0

    .line 525
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->possible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 540
    :cond_0
    :goto_0
    return-void

    .line 528
    :cond_1
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 529
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stack()Landroid/view/View;

    move-result-object v1

    .line 530
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 532
    :try_start_0
    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->fState:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 536
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v0

    .line 537
    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_0

    .line 538
    sput v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 539
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->push()V

    goto :goto_0

    .line 533
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static placeLater(F)V
    .locals 2

    .prologue
    .line 513
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->placePosted:Z

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->failed:Z

    if-eqz v0, :cond_1

    .line 520
    :cond_0
    :goto_0
    return-void

    .line 514
    :cond_1
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stack()Landroid/view/View;

    move-result-object v0

    .line 515
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    sub-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 516
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v0

    .line 517
    if-eqz v0, :cond_0

    .line 518
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/PopNotif;->placePosted:Z

    .line 519
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->PLACE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method static possible()Z
    .locals 2

    .prologue
    .line 244
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->ready:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->failed:Z

    if-nez v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/PopOver;->on()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->hosted()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-nez v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 246
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 244
    :goto_0
    return v0

    .line 246
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static push()V
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 381
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 382
    if-eqz v0, :cond_0

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->mSet:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->failed:Z

    if-nez v1, :cond_0

    .line 383
    sput-boolean v2, Ldev/flexy/controlcenter/PopNotif;->calling:Z

    .line 385
    :try_start_0
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    const/4 v2, 0x0

    sget v3, Ldev/flexy/controlcenter/PopNotif;->x:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    .line 386
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    const/4 v2, 0x1

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v1, v2

    .line 387
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->mSet:Ljava/lang/reflect/Method;

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 391
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    aput-object v5, v0, v4

    .line 392
    sput-boolean v4, Ldev/flexy/controlcenter/PopNotif;->calling:Z

    .line 395
    :cond_0
    :goto_0
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v0

    .line 396
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 397
    :cond_1
    return-void

    .line 388
    :catch_0
    move-exception v0

    .line 389
    :try_start_1
    const-string v1, "setHorizontalPanelTranslation"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/PopNotif;->fail(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 391
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    aput-object v5, v0, v4

    .line 392
    sput-boolean v4, Ldev/flexy/controlcenter/PopNotif;->calling:Z

    goto :goto_0

    .line 391
    :catchall_0
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->ARGS:[Ljava/lang/Object;

    aput-object v5, v1, v4

    .line 392
    sput-boolean v4, Ldev/flexy/controlcenter/PopNotif;->calling:Z

    .line 393
    throw v0
.end method

.method private static readBase()Z
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v5, 0x0

    .line 346
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stack()Landroid/view/View;

    move-result-object v1

    .line 347
    instance-of v0, v1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_3

    move-object v0, v1

    .line 348
    check-cast v0, Landroid/view/ViewGroup;

    .line 349
    const v3, 0x7f7fffff    # Float.MAX_VALUE

    .line 350
    const v2, -0x800001

    .line 351
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    move v4, v5

    :goto_0
    if-ge v4, v6, :cond_2

    .line 352
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 353
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v8

    if-gtz v8, :cond_1

    .line 351
    :cond_0
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 354
    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v8

    int-to-float v8, v8

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 355
    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v7

    int-to-float v7, v7

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_1

    .line 357
    :cond_2
    cmpl-float v0, v2, v3

    if-lez v0, :cond_3

    .line 358
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 359
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->SLOC:[I

    aget v0, v0, v5

    int-to-float v0, v0

    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 360
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    add-float/2addr v3, v0

    aput v3, v1, v5

    .line 361
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    add-float/2addr v0, v2

    aput v0, v1, v9

    .line 362
    sput-boolean v9, Ldev/flexy/controlcenter/PopNotif;->baseKnown:Z

    .line 365
    :cond_3
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->baseKnown:Z

    return v0
.end method

.method private static readCard()Z
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 544
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->READ:[F

    invoke-static {v0}, Ldev/flexy/controlcenter/PopOver;->card([F)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->READ:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 545
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->READ:[F

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v2, 0x4

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 546
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PopNotif;->cardKnown:Z

    .line 548
    :cond_0
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->cardKnown:Z

    return v0
.end method

.method private static release(Z)V
    .locals 12

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v7, 0x1

    const/4 v11, 0x0

    .line 779
    .line 780
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_5

    .line 781
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 782
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 784
    :goto_0
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v5

    .line 785
    sget v1, Ldev/flexy/controlcenter/PopNotif;->x:F

    sub-float v4, v1, v5

    .line 786
    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->baseKnown:Z

    if-eqz v1, :cond_1

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    aget v1, v1, v7

    sget-object v6, Ldev/flexy/controlcenter/PopNotif;->BASE:[F

    aget v6, v6, v11

    sub-float/2addr v1, v6

    .line 787
    :goto_1
    if-nez p0, :cond_3

    const/high16 v6, -0x3fc00000    # -3.0f

    sget v8, Ldev/flexy/controlcenter/PopNotif;->slop:F

    mul-float/2addr v6, v8

    cmpg-float v6, v4, v6

    if-gez v6, :cond_3

    neg-float v4, v4

    const/high16 v6, 0x40400000    # 3.0f

    div-float/2addr v1, v6

    cmpl-float v1, v4, v1

    if-gtz v1, :cond_0

    const v1, -0x3bdd8000    # -650.0f

    sget v4, Ldev/flexy/controlcenter/PopNotif;->density:F

    mul-float/2addr v1, v4

    cmpg-float v1, v0, v1

    if-gez v1, :cond_3

    :cond_0
    const/high16 v1, 0x43480000    # 200.0f

    sget v4, Ldev/flexy/controlcenter/PopNotif;->density:F

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 788
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canJump()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v7

    .line 789
    :goto_2
    if-eqz v0, :cond_4

    .line 790
    sget v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->offLeft()F

    move-result v1

    const-wide/16 v4, 0xe6

    sget-object v6, Ldev/flexy/controlcenter/PopNotif;->ACCEL:Landroid/view/animation/PathInterpolator;

    invoke-static/range {v0 .. v7}, Ldev/flexy/controlcenter/PopNotif;->animate(FFFFJLandroid/view/animation/PathInterpolator;Z)V

    .line 794
    :goto_3
    return-void

    .line 786
    :cond_1
    sget-boolean v1, Ldev/flexy/controlcenter/PopNotif;->cardKnown:Z

    if-eqz v1, :cond_2

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->CARD:[F

    const/4 v6, 0x2

    aget v1, v1, v6

    goto :goto_1

    :cond_2
    const/high16 v1, 0x44610000    # 900.0f

    goto :goto_1

    :cond_3
    move v0, v11

    .line 788
    goto :goto_2

    .line 792
    :cond_4
    sget v4, Ldev/flexy/controlcenter/PopNotif;->x:F

    sget v6, Ldev/flexy/controlcenter/PopNotif;->in:F

    const-wide/16 v8, 0x140

    sget-object v10, Ldev/flexy/controlcenter/PopNotif;->DECEL:Landroid/view/animation/PathInterpolator;

    move v7, v2

    invoke-static/range {v4 .. v11}, Ldev/flexy/controlcenter/PopNotif;->animate(FFFFJLandroid/view/animation/PathInterpolator;Z)V

    goto :goto_3

    :cond_5
    move v0, v3

    goto :goto_0
.end method

.method static setActive(Z)V
    .locals 1

    .prologue
    .line 257
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->active:Z

    if-ne p0, v0, :cond_1

    .line 261
    :cond_0
    :goto_0
    return-void

    .line 258
    :cond_1
    sput-boolean p0, Ldev/flexy/controlcenter/PopNotif;->active:Z

    .line 260
    if-nez p0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    goto :goto_0
.end method

.method private static stack()Landroid/view/View;
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 655
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 656
    if-eqz v0, :cond_0

    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->fCtl:Ljava/lang/reflect/Field;

    if-nez v2, :cond_1

    .line 677
    :cond_0
    :goto_0
    return-object v1

    .line 658
    :cond_1
    :try_start_0
    sget-object v2, Ldev/flexy/controlcenter/PopNotif;->fCtl:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 659
    if-eqz v2, :cond_0

    .line 660
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fStack:Ljava/lang/reflect/Field;

    if-nez v0, :cond_3

    .line 661
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_2

    const-class v3, Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    if-eq v0, v3, :cond_2

    .line 664
    :try_start_1
    const-string v3, "mView"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 665
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 666
    sput-object v3, Ldev/flexy/controlcenter/PopNotif;->fStack:Ljava/lang/reflect/Field;
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 672
    :cond_2
    :try_start_2
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fStack:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    .line 674
    :cond_3
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fStack:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 675
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_4

    check-cast v0, Landroid/view/View;

    :goto_2
    move-object v1, v0

    goto :goto_0

    .line 668
    :catch_0
    move-exception v3

    .line 662
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v0

    goto :goto_1

    :cond_4
    move-object v0, v1

    .line 675
    goto :goto_2

    .line 676
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private static steer(Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    .line 285
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    .line 286
    :cond_0
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->calling:Z

    if-nez v0, :cond_1

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->resetting:Z

    if-nez v0, :cond_1

    array-length v0, p1

    if-lt v0, v2, :cond_1

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_1

    .line 287
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->possible()Z

    move-result v0

    if-nez v0, :cond_2

    .line 292
    :cond_1
    :goto_0
    return-void

    .line 290
    :cond_2
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fState:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 291
    const/4 v1, 0x0

    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    if-eqz v0, :cond_3

    sget v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    :goto_1
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, p1, v1

    goto :goto_0

    :cond_3
    invoke-static {p0}, Ldev/flexy/controlcenter/PopNotif;->target(Ljava/lang/Object;)F

    move-result v0

    goto :goto_1
.end method

.method private static stop()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 463
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;

    .line 464
    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;

    .line 465
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 466
    :cond_0
    sput-boolean v2, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    .line 467
    sput-boolean v2, Ldev/flexy/controlcenter/PopNotif;->exiting:Z

    .line 468
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Ldev/flexy/controlcenter/PopNotif;->in:F

    .line 469
    return-void
.end method

.method private static target()F
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 369
    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 370
    if-nez v1, :cond_0

    .line 375
    :goto_0
    return v0

    .line 372
    :cond_0
    :try_start_0
    invoke-static {v1}, Ldev/flexy/controlcenter/PopNotif;->target(Ljava/lang/Object;)F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto :goto_0

    .line 373
    :catch_0
    move-exception v1

    .line 374
    const-string v2, "leftMost"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/PopNotif;->fail(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method private static target(Ljava/lang/Object;)F
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 299
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->leftEnd()F

    move-result v0

    .line 300
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_1

    .line 302
    :cond_0
    :goto_0
    return v0

    .line 301
    :cond_1
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->fLeft:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    sget-object v1, Ldev/flexy/controlcenter/PopNotif;->fCenter:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sub-float/2addr v0, v1

    .line 302
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .prologue
    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 558
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 559
    if-nez v3, :cond_3

    .line 560
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->endGesture()V

    .line 561
    sget-boolean v3, Ldev/flexy/controlcenter/PopNotif;->active:Z

    if-nez v3, :cond_1

    .line 625
    :cond_0
    :goto_0
    return v1

    .line 562
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    .line 563
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    .line 565
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v5

    int-to-float v5, v5

    sput v5, Ldev/flexy/controlcenter/PopNotif;->slop:F

    .line 566
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    sput v5, Ldev/flexy/controlcenter/PopNotif;->density:F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 570
    :goto_1
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/PopNotif;->outside(FF)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 571
    sput-boolean v2, Ldev/flexy/controlcenter/PopNotif;->own:Z

    .line 572
    sget-boolean v5, Ldev/flexy/controlcenter/PopNotif;->exiting:Z

    if-eqz v5, :cond_2

    :goto_2
    sput v0, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    .line 573
    sput v3, Ldev/flexy/controlcenter/PopNotif;->downX:F

    .line 574
    sput v4, Ldev/flexy/controlcenter/PopNotif;->downY:F

    .line 575
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    .line 576
    sget-object v0, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    move v1, v2

    .line 577
    goto :goto_0

    :cond_2
    move v0, v1

    .line 572
    goto :goto_2

    .line 579
    :cond_3
    sget-boolean v4, Ldev/flexy/controlcenter/PopNotif;->own:Z

    if-eqz v4, :cond_0

    .line 580
    sget-object v4, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    if-eqz v4, :cond_4

    sget-object v4, Ldev/flexy/controlcenter/PopNotif;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v4, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 581
    :cond_4
    sget-boolean v4, Ldev/flexy/controlcenter/PopNotif;->active:Z

    if-nez v4, :cond_6

    sget v4, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-eq v4, v0, :cond_6

    .line 583
    sget v4, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-ne v4, v2, :cond_5

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    .line 584
    :cond_5
    sput v0, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    .line 586
    :cond_6
    sget v4, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-ne v4, v0, :cond_9

    .line 587
    if-eq v3, v2, :cond_7

    if-ne v3, v0, :cond_8

    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->endGesture()V

    :cond_8
    move v1, v2

    .line 588
    goto :goto_0

    .line 590
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    .line 591
    sget v0, Ldev/flexy/controlcenter/PopNotif;->downX:F

    sub-float v0, v4, v0

    .line 592
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    sget v6, Ldev/flexy/controlcenter/PopNotif;->downY:F

    sub-float/2addr v5, v6

    .line 593
    packed-switch v3, :pswitch_data_0

    move v1, v2

    .line 625
    goto/16 :goto_0

    .line 595
    :pswitch_0
    sget v1, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-nez v1, :cond_a

    .line 596
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sget v3, Ldev/flexy/controlcenter/PopNotif;->slop:F

    cmpl-float v1, v1, v3

    if-lez v1, :cond_d

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v6, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v6

    cmpl-float v1, v1, v3

    if-lez v1, :cond_d

    .line 597
    sput v2, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    .line 598
    sget v1, Ldev/flexy/controlcenter/PopNotif;->downX:F

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    sget v3, Ldev/flexy/controlcenter/PopNotif;->slop:F

    mul-float/2addr v0, v3

    add-float/2addr v0, v1

    sput v0, Ldev/flexy/controlcenter/PopNotif;->grabX:F

    .line 599
    sget-boolean v0, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    if-eqz v0, :cond_c

    sget v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 600
    :goto_3
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->stop()V

    .line 601
    sput-boolean v2, Ldev/flexy/controlcenter/PopNotif;->moving:Z

    .line 602
    sget v1, Ldev/flexy/controlcenter/PopNotif;->grabX:F

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v3

    sub-float v3, v0, v3

    sub-float/2addr v1, v3

    sput v1, Ldev/flexy/controlcenter/PopNotif;->grabX:F

    .line 603
    sput v0, Ldev/flexy/controlcenter/PopNotif;->x:F

    .line 608
    :cond_a
    :goto_4
    sget v0, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-ne v0, v2, :cond_b

    invoke-static {v4}, Ldev/flexy/controlcenter/PopNotif;->drag(F)V

    :cond_b
    move v1, v2

    .line 609
    goto/16 :goto_0

    .line 599
    :cond_c
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->target()F

    move-result v0

    goto :goto_3

    .line 604
    :cond_d
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sget v1, Ldev/flexy/controlcenter/PopNotif;->slop:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_e

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sget v1, Ldev/flexy/controlcenter/PopNotif;->slop:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    .line 605
    :cond_e
    const/4 v0, 0x2

    sput v0, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    goto :goto_4

    .line 611
    :pswitch_1
    sget v3, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-ne v3, v2, :cond_10

    .line 612
    invoke-static {v1}, Ldev/flexy/controlcenter/PopNotif;->release(Z)V

    .line 618
    :cond_f
    :goto_5
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->endGesture()V

    move v1, v2

    .line 619
    goto/16 :goto_0

    .line 613
    :cond_10
    sget v1, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-eqz v1, :cond_11

    const/high16 v1, -0x3f800000    # -4.0f

    sget v3, Ldev/flexy/controlcenter/PopNotif;->slop:F

    mul-float/2addr v1, v3

    cmpg-float v1, v5, v1

    if-gez v1, :cond_f

    neg-float v1, v5

    .line 614
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_f

    .line 616
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    goto :goto_5

    .line 621
    :pswitch_2
    sget v0, Ldev/flexy/controlcenter/PopNotif;->gesture:I

    if-ne v0, v2, :cond_12

    invoke-static {v2}, Ldev/flexy/controlcenter/PopNotif;->release(Z)V

    .line 622
    :cond_12
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->endGesture()V

    move v1, v2

    .line 623
    goto/16 :goto_0

    .line 567
    :catch_0
    move-exception v5

    goto/16 :goto_1

    .line 593
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method static wanted()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 251
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->possible()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-ne v1, v0, :cond_0

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 252
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v1

    if-nez v1, :cond_0

    .line 251
    :goto_0
    return v0

    .line 252
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
