.class final Ldev/flexy/controlcenter/SystemBlur;
.super Ljava/lang/Object;
.source "SystemBlur.java"


# static fields
.field private static final APPLY:Ljava/lang/Runnable;

.field static final BG9_AMOUNT:F = 0.65f

.field static final BG9_DEF_AMOUNT:F = 0.1f

.field static final BG9_DEF_MIN:F = 0.18f

.field static final BG9_MAX:F = 0.55f

.field static final BG9_MIN:F = 0.06f

.field private static final BG9_STEPS:I = 0x100

.field private static final BG_ARGS:[Ljava/lang/Object;

.field private static final BINDER:Ljava/lang/String; = "com.android.systemui.blur.ui.viewbinder.SecPanelWindowBlurBinder"

.field static final BLUR_SIGMA_PT:F = 6.5f

.field private static final BLUR_TYPE:Ljava/lang/String; = "com.android.systemui.blur.di.SecPanelBlurBinding$BlurType"

.field static final CURVE_BIAS:F = 6.0f

.field static final CURVE_FULL:F = 0.6f

.field static final CURVE_MAX_X:F = 255.0f

.field static final CURVE_MAX_Y:F = 140.0f

.field static final CURVE_MIN_X:F = 0.0f

.field static final CURVE_MIN_Y:F = 18.0f

.field static final CURVE_SATURATION:F = 0.4f

.field static final DIM:F = 0.5f

.field static final LEGACY:I = 0x2

.field private static final MAIN:Landroid/os/Handler;

.field private static final NO_ARGS:[Ljava/lang/Object;

.field private static final RADIUS:Ljava/lang/Runnable;

.field static final SOLID:I = 0x1

.field static final SOLID_DIM:F = 0.86f

.field static final SYSTEM:I

.field private static applied:F

.field private static background:Z

.field private static bg9Logged:Z

.field private static bgA:[Ljava/lang/Float;

.field private static bgMn:[Ljava/lang/Float;

.field private static bgMx:[Ljava/lang/Float;

.field private static bgNight:I

.field private static binder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static blocked:Z

.field private static broken:Z

.field private static chainFor:Ljava/lang/Object;

.field private static curve:Ljava/lang/Object;

.field private static epCaptures:I

.field private static epEmits:I

.field private static epShare:F

.field private static epUpdates:I

.field private static fBackground:Ljava/lang/reflect/Field;

.field private static fBias:Ljava/lang/reflect/Field;

.field private static fBlock:Ljava/lang/reflect/Field;

.field private static fCurve:Ljava/lang/reflect/Field;

.field private static fDisplayMode:Ljava/lang/reflect/Field;

.field private static fFraction:Ljava/lang/reflect/Field;

.field private static fInteractor:Ljava/lang/reflect/Field;

.field private static fMaxX:Ljava/lang/reflect/Field;

.field private static fMaxY:Ljava/lang/reflect/Field;

.field private static fMinX:Ljava/lang/reflect/Field;

.field private static fMinY:Ljava/lang/reflect/Field;

.field private static fRadius:Ljava/lang/reflect/Field;

.field private static fRepository:Ljava/lang/reflect/Field;

.field private static fSaturation:Ljava/lang/reflect/Field;

.field private static fWindowRadius:Ljava/lang/reflect/Field;

.field private static installed:Z

.field private static interactor:Ljava/lang/Object;

.field private static loader:Ljava/lang/ClassLoader;

.field private static mBgMax:Ljava/lang/reflect/Method;

.field private static mIsNight:Ljava/lang/reflect/Method;

.field private static mPopOver:Ljava/lang/reflect/Method;

.field private static mReemit:Ljava/lang/reflect/Method;

.field private static mSetBgAdjust:Ljava/lang/reflect/Method;

.field private static mValue:Ljava/lang/reflect/Method;

.field private static massive:I

.field private static mode:I

.field private static noRadius:Z

.field private static oneui9Tint:Z

.field private static pending:Z

.field private static popOver:Z

.field private static ptNow:F

.field private static radiusCheck:Z

.field private static radiusFor:I

.field private static radiusPt:F

.field private static radiusPx:F

.field private static repository:Ljava/lang/Object;

.field private static sBias:F

.field private static sMaxX:F

.field private static sMaxY:F

.field private static sMinX:F

.field private static sMinY:F

.field private static sRadius:F

.field private static sSaturation:F

.field private static sentF:F

.field private static sentS:F

.field private static snapF:F

.field private static snapFor:Ljava/lang/Object;

.field private static userLegacy:Z

.field private static why:Ljava/lang/String;

.field private static wrote:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/high16 v2, -0x40800000    # -1.0f

    .line 151
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    .line 153
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    .line 161
    const/4 v0, 0x2

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    .line 162
    const-string v0, "not installed yet"

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->why:Ljava/lang/String;

    .line 204
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->BG_ARGS:[Ljava/lang/Object;

    .line 210
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->bgNight:I

    .line 213
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    .line 251
    sput v2, Ldev/flexy/controlcenter/SystemBlur;->sentF:F

    .line 252
    sput v2, Ldev/flexy/controlcenter/SystemBlur;->sentS:F

    .line 655
    new-instance v0, Ldev/flexy/controlcenter/SystemBlur$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/SystemBlur$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->RADIUS:Ljava/lang/Runnable;

    .line 868
    new-instance v0, Ldev/flexy/controlcenter/SystemBlur$2;

    invoke-direct {v0}, Ldev/flexy/controlcenter/SystemBlur$2;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->APPLY:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .prologue
    .line 81
    sput-boolean p0, Ldev/flexy/controlcenter/SystemBlur;->radiusCheck:Z

    return p0
.end method

.method static synthetic access$100()Z
    .locals 1

    .prologue
    .line 81
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .prologue
    .line 81
    sput-boolean p0, Ldev/flexy/controlcenter/SystemBlur;->pending:Z

    return p0
.end method

.method static synthetic access$1100()F
    .locals 1

    .prologue
    .line 81
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->share()F

    move-result v0

    return v0
.end method

.method static synthetic access$1200(F)Z
    .locals 1

    .prologue
    .line 81
    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur;->same(F)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1300(F)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 81
    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur;->emit(F)V

    return-void
.end method

.method static synthetic access$200()Z
    .locals 1

    .prologue
    .line 81
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    return v0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 81
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->repository:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 81
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->curve:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$500()Ljava/lang/reflect/Field;
    .locals 1

    .prologue
    .line 81
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/reflect/Field;
    .locals 1

    .prologue
    .line 81
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fFraction:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$700()Z
    .locals 1

    .prologue
    .line 81
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z

    return v0
.end method

.method static synthetic access$702(Z)Z
    .locals 0

    .prologue
    .line 81
    sput-boolean p0, Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z

    return p0
.end method

.method static synthetic access$800()V
    .locals 0

    .prologue
    .line 81
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->decide()V

    return-void
.end method

.method static synthetic access$900(Ljava/lang/Throwable;)V
    .locals 0

    .prologue
    .line 81
    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static binderNew()Z
    .locals 2

    .prologue
    .line 645
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->userLegacy:Z

    if-nez v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->massive()Z

    move-result v0

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->popOver:Z

    if-nez v0, :cond_0

    .line 646
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->hosted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 645
    :goto_0
    return v0

    .line 646
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static buildBgCache(ZLjava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/16 v4, 0x101

    .line 793
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->mBgMax:Ljava/lang/reflect/Method;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 794
    const v0, 0x3f0ccccd    # 0.55f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 795
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->bgA:[Ljava/lang/Float;

    if-nez v0, :cond_0

    .line 796
    new-array v0, v4, [Ljava/lang/Float;

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->bgA:[Ljava/lang/Float;

    .line 797
    new-array v0, v4, [Ljava/lang/Float;

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->bgMn:[Ljava/lang/Float;

    .line 798
    new-array v0, v4, [Ljava/lang/Float;

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->bgMx:[Ljava/lang/Float;

    :cond_0
    move v0, v1

    .line 800
    :goto_0
    const/16 v4, 0x100

    if-gt v0, v4, :cond_1

    .line 801
    int-to-float v4, v0

    const/high16 v5, 0x43800000    # 256.0f

    div-float/2addr v4, v5

    .line 802
    sget-object v5, Ldev/flexy/controlcenter/SystemBlur;->bgA:[Ljava/lang/Float;

    const v6, 0x3dcccccd    # 0.1f

    const v7, 0x3f0ccccc    # 0.54999995f

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v0

    .line 803
    sget-object v5, Ldev/flexy/controlcenter/SystemBlur;->bgMn:[Ljava/lang/Float;

    const v6, 0x3e3851ec    # 0.18f

    const v7, -0x420a3d70    # -0.120000005f

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v0

    .line 804
    sget-object v5, Ldev/flexy/controlcenter/SystemBlur;->bgMx:[Ljava/lang/Float;

    sub-float v6, v3, v2

    mul-float/2addr v4, v6

    add-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v5, v0

    .line 800
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 806
    :cond_1
    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :goto_1
    sput v0, Ldev/flexy/controlcenter/SystemBlur;->bgNight:I

    .line 807
    return-void

    :cond_2
    move v0, v1

    .line 806
    goto :goto_1
.end method

.method private static chain(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    .line 573
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->chainFor:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    .line 586
    :goto_0
    return-void

    .line 574
    :cond_0
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fInteractor:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 575
    if-eqz v3, :cond_1

    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fRepository:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    .line 576
    :goto_1
    if-eqz v2, :cond_2

    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fCurve:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 577
    :goto_2
    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no tone curve in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    move-object v2, v1

    .line 575
    goto :goto_1

    :cond_2
    move-object v0, v1

    .line 576
    goto :goto_2

    .line 578
    :cond_3
    sput-object v3, Ldev/flexy/controlcenter/SystemBlur;->interactor:Ljava/lang/Object;

    .line 579
    sput-object v2, Ldev/flexy/controlcenter/SystemBlur;->repository:Ljava/lang/Object;

    .line 580
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->curve:Ljava/lang/Object;

    .line 581
    sput-object p0, Ldev/flexy/controlcenter/SystemBlur;->chainFor:Ljava/lang/Object;

    .line 582
    sput-object v1, Ldev/flexy/controlcenter/SystemBlur;->snapFor:Ljava/lang/Object;

    .line 583
    sput-boolean v4, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    .line 584
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->sentF:F

    .line 585
    sput-boolean v4, Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z

    goto :goto_0
.end method

.method private static count(Ljava/util/Set;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set",
            "<*>;)I"
        }
    .end annotation

    .prologue
    .line 435
    if-nez p0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    goto :goto_0
.end method

.method private static decide()V
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x2

    .line 502
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->userLegacy:Z

    if-eqz v0, :cond_0

    .line 504
    const-string v0, "chosen in the settings"

    .line 538
    :goto_0
    sget v2, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    if-ne v1, v2, :cond_c

    .line 539
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->why:Ljava/lang/String;

    .line 553
    :goto_1
    return-void

    .line 505
    :cond_0
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-nez v0, :cond_1

    .line 507
    const-string v0, "hooks missing"

    goto :goto_0

    .line 508
    :cond_1
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    if-eqz v0, :cond_2

    .line 510
    const-string v0, "a hook failed"

    goto :goto_0

    .line 511
    :cond_2
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    .line 513
    const-string v0, "One UI\'s blur binder not made yet"

    goto :goto_0

    .line 514
    :cond_3
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->hosted()Z

    move-result v0

    if-nez v0, :cond_4

    .line 516
    const-string v0, "the fallback host"

    goto :goto_0

    .line 517
    :cond_4
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->massive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 519
    const-string v0, "One UI\'s captured blur is in use (QUICK_PANEL_BLUR_MASSIVE)"

    goto :goto_0

    .line 520
    :cond_5
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->popOver:Z

    if-eqz v0, :cond_6

    .line 522
    const-string v0, "One UI\'s pop-over panel (no window blur)"

    goto :goto_0

    .line 523
    :cond_6
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 528
    const-string v0, "the lock screen (its wallpaper is in the shade window)"

    goto :goto_0

    .line 529
    :cond_7
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->blocked:Z

    if-nez v0, :cond_8

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->background:Z

    if-nez v0, :cond_8

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z

    if-eqz v0, :cond_b

    .line 530
    :cond_8
    const/4 v1, 0x1

    .line 531
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->blocked:Z

    if-eqz v0, :cond_9

    const-string v0, "One UI blocks its window blur"

    goto :goto_0

    :cond_9
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->background:Z

    if-eqz v0, :cond_a

    .line 532
    const-string v0, "One UI\'s panel background shows"

    goto :goto_0

    .line 533
    :cond_a
    const-string v0, "One UI\'s window blur radius is 0 with the shade open"

    goto :goto_0

    .line 536
    :cond_b
    const-string v0, "One UI\'s window blur"

    move v1, v2

    goto :goto_0

    .line 542
    :cond_c
    sget v2, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    .line 543
    sput v1, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    .line 544
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->why:Ljava/lang/String;

    .line 545
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "backdrop: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Ldev/flexy/controlcenter/SystemBlur;->name(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "), was "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->name(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 548
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V

    .line 549
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ControlCenter;->backdropModeChanged(II)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 550
    :catch_0
    move-exception v0

    .line 551
    const-string v1, "backdrop mode"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_1
.end method

.method static dimDrive(F)F
    .locals 2

    const v0, 0x3f266666    # 0.65f

    div-float v0, p0, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->easeOut(F)F

    move-result v0

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->tonePart()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private static emit(F)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 883
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 884
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->curve:Ljava/lang/Object;

    .line 885
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->chainFor:Ljava/lang/Object;

    if-ne v0, v2, :cond_0

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->snapFor:Ljava/lang/Object;

    if-eq v1, v2, :cond_1

    .line 896
    :cond_0
    :goto_0
    return-void

    .line 889
    :cond_1
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/SystemBlur;->write(Ljava/lang/Object;F)V

    .line 891
    sget v1, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_0

    .line 893
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->mReemit:Ljava/lang/reflect/Method;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 894
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->sentF:F

    .line 895
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->sentS:F

    goto :goto_0
.end method

.method private static fail(Ljava/lang/Throwable;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 900
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    if-eqz v0, :cond_0

    .line 924
    :goto_0
    return-void

    .line 901
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    .line 902
    const-string v0, "system blur: off (the screen capture instead)"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 903
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    .line 905
    :try_start_0
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->curve:Ljava/lang/Object;

    .line 906
    sget-boolean v2, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->snapFor:Ljava/lang/Object;

    if-ne v1, v2, :cond_1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SystemBlur;->write(Ljava/lang/Object;F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 910
    :cond_1
    :goto_1
    const/4 v1, 0x0

    sput-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    .line 911
    if-eqz v0, :cond_2

    sget v0, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    .line 914
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 923
    :cond_2
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$7;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 907
    :catch_0
    move-exception v1

    goto :goto_1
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .prologue
    .line 409
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 410
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 411
    return-object v0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .locals 13

    .prologue
    const/4 v12, 0x2

    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 265
    sput-object p0, Ldev/flexy/controlcenter/SystemBlur;->loader:Ljava/lang/ClassLoader;

    .line 269
    :try_start_0
    const-string v0, "com.android.systemui.blur.ui.viewbinder.SecPanelWindowBlurBinder"

    const/4 v4, 0x0

    invoke-static {v0, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 270
    const-string v0, "com.android.systemui.blur.di.SecPanelBlurBinding$BlurType"

    const/4 v4, 0x0

    invoke-static {v0, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 271
    const-string v4, "setFraction"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    aput-object v0, v6, v7

    invoke-virtual {v5, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq v4, v6, :cond_0

    .line 273
    new-instance v3, Ljava/lang/NoSuchMethodException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setFraction returns "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 398
    :catch_0
    move-exception v0

    move-object v3, v0

    move v4, v2

    .line 399
    :goto_0
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 401
    :goto_1
    if-nez v3, :cond_a

    if-lt v4, v12, :cond_a

    move v0, v1

    :goto_2
    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    .line 402
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-eqz v0, :cond_b

    const-string v0, "One UI\'s blur binder not made yet"

    :goto_3
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->why:Ljava/lang/String;

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "system blur: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-eqz v0, :cond_c

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "installed (One UI\'s window blur is the backdrop, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hooks)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 405
    :goto_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 403
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 406
    return-void

    .line 275
    :cond_0
    :try_start_1
    const-string v0, "setFraction"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/SystemBlur;->only(Ljava/lang/Class;Ljava/lang/String;)V

    .line 276
    const-string v0, "updateConfigurationChanged"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->mReemit:Ljava/lang/reflect/Method;

    .line 277
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->mReemit:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 278
    const-string v0, "secPanelWindowBlurInteractor"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fInteractor:Ljava/lang/reflect/Field;

    .line 279
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fInteractor:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    .line 281
    const-string v0, "getSemBlurInfoBuilder"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v7, 0x0

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v4, v7

    invoke-virtual {v6, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 282
    const-string v0, "android.view.SemBlurInfo$Builder"

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 283
    new-instance v0, Ljava/lang/NoSuchMethodException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSemBlurInfoBuilder returns "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 284
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 286
    :cond_1
    const-string v0, "secPanelWindowBlurRepository"

    invoke-static {v6, v0}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fRepository:Ljava/lang/reflect/Field;

    .line 287
    const-string v0, "shouldBlockWindowBlur"

    invoke-static {v6, v0}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fBlock:Ljava/lang/reflect/Field;

    .line 288
    const-string v0, "backgroundVisible"

    invoke-static {v6, v0}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fBackground:Ljava/lang/reflect/Field;

    .line 289
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fRepository:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    const-string v7, "qsColorCurve"

    invoke-static {v0, v7}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fCurve:Ljava/lang/reflect/Field;

    .line 290
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fCurve:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    .line 291
    const-string v0, "fraction"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fFraction:Ljava/lang/reflect/Field;

    .line 292
    const-string v0, "saturation"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fSaturation:Ljava/lang/reflect/Field;

    .line 293
    const-string v0, "curve"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fBias:Ljava/lang/reflect/Field;

    .line 294
    const-string v0, "minX"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMinX:Ljava/lang/reflect/Field;

    .line 295
    const-string v0, "maxX"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMaxX:Ljava/lang/reflect/Field;

    .line 296
    const-string v0, "minY"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMinY:Ljava/lang/reflect/Field;

    .line 297
    const-string v0, "maxY"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMaxY:Ljava/lang/reflect/Field;

    .line 298
    const-string v0, "radius"

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/SystemBlur;->number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fRadius:Ljava/lang/reflect/Field;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 302
    :try_start_2
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fRepository:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    const-string v8, "windowBlurRadius"

    invoke-static {v0, v8}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_3

    :goto_5
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 307
    :goto_6
    :try_start_3
    const-string v0, "kotlinx.coroutines.flow.StateFlow"

    const/4 v8, 0x0

    invoke-static {v0, v8, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v8, "getValue"

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Class;

    .line 308
    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->mValue:Ljava/lang/reflect/Method;

    .line 309
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->mValue:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v8, Ldev/flexy/controlcenter/SystemBlur;->fBlock:Ljava/lang/reflect/Field;

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->mValue:Ljava/lang/reflect/Method;

    .line 310
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v8, Ldev/flexy/controlcenter/SystemBlur;->fBackground:Ljava/lang/reflect/Field;

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 311
    :cond_2
    new-instance v0, Ljava/lang/NoSuchFieldException;

    const-string v3, "shouldBlockWindowBlur / backgroundVisible are not StateFlows"

    invoke-direct {v0, v3}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move-object v0, v3

    .line 303
    goto :goto_5

    .line 304
    :catch_1
    move-exception v0

    .line 305
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_6

    .line 316
    :cond_4
    :try_start_4
    const-string v0, "secQsUiDisplayModeInteractor"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fDisplayMode:Ljava/lang/reflect/Field;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    .line 318
    :try_start_5
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fDisplayMode:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    const-string v8, "isPopOverEnabled"

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Class;

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->mPopOver:Ljava/lang/reflect/Method;
    :try_end_5
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_4

    .line 339
    :goto_7
    :try_start_6
    const-string v0, "getBgColorAdjustmentMax"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Class;

    invoke-virtual {v7, v0, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_6
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    move-result-object v0

    .line 343
    :goto_8
    if-eqz v0, :cond_5

    :try_start_7
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    sget-object v9, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_0

    if-ne v8, v9, :cond_5

    .line 345
    :try_start_8
    const-string v8, "isNightMode"

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 346
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v8, v9, :cond_8

    .line 347
    new-instance v0, Ljava/lang/NoSuchMethodException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isNightMode returns "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 348
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_2

    .line 357
    :catch_2
    move-exception v0

    .line 358
    const/4 v4, 0x0

    :try_start_9
    sput-object v4, Ldev/flexy/controlcenter/SystemBlur;->mBgMax:Ljava/lang/reflect/Method;

    .line 359
    const/4 v4, 0x0

    sput-object v4, Ldev/flexy/controlcenter/SystemBlur;->mIsNight:Ljava/lang/reflect/Method;

    .line 360
    const/4 v4, 0x0

    sput-object v4, Ldev/flexy/controlcenter/SystemBlur;->mSetBgAdjust:Ljava/lang/reflect/Method;

    .line 361
    const/4 v4, 0x0

    sput-boolean v4, Ldev/flexy/controlcenter/SystemBlur;->oneui9Tint:Z

    .line 362
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "system blur: One UI 9 tint model but setBGColorAdjustment / isNightMode not resolvable ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "); One UI 9 tint path off (native tint under the scrim), radius still substituted"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 367
    :cond_5
    :goto_9
    const-string v0, "blur binder"

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v4

    invoke-static {v0, v4}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v0

    invoke-static {v5, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->count(Ljava/util/Set;)I
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_0

    move-result v0

    add-int v4, v2, v0

    .line 372
    :try_start_a
    const-string v0, "setFraction"

    const-string v7, "blur curve"

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v8

    .line 373
    invoke-static {v7, v8}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v7

    .line 372
    invoke-static {v5, v0, v7}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->count(Ljava/util/Set;)I
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_7

    move-result v0

    add-int/2addr v0, v4

    .line 381
    :try_start_b
    sget-boolean v4, Ldev/flexy/controlcenter/SystemBlur;->oneui9Tint:Z

    if-eqz v4, :cond_6

    .line 382
    const-string v4, "getSemBlurInfoBuilder"

    const-string v5, "blur tint 9"

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v7

    .line 383
    invoke-static {v5, v7}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v5

    .line 382
    invoke-static {v6, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v4

    invoke-static {v4}, Ldev/flexy/controlcenter/SystemBlur;->count(Ljava/util/Set;)I

    move-result v4

    .line 385
    if-lez v4, :cond_9

    .line 386
    add-int/2addr v0, v4

    .line 387
    const-string v4, "system blur: One UI 9 tint path on (getSemBlurInfoBuilder -> setBGColorAdjustment override; the six QSColorCurve tone fields are ignored for colour on 9, radius still substituted)"

    invoke-static {v4}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_6

    :cond_6
    :goto_a
    move v4, v0

    .line 400
    goto/16 :goto_1

    .line 319
    :catch_3
    move-exception v0

    .line 321
    :try_start_c
    sget-object v8, Ldev/flexy/controlcenter/SystemBlur;->fDisplayMode:Ljava/lang/reflect/Field;

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "isTablet"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Class;

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    sput-object v8, Ldev/flexy/controlcenter/SystemBlur;->mPopOver:Ljava/lang/reflect/Method;

    .line 322
    sget-object v8, Ldev/flexy/controlcenter/SystemBlur;->mPopOver:Ljava/lang/reflect/Method;

    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v8, v9, :cond_7

    throw v0
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_4

    .line 326
    :catch_4
    move-exception v0

    .line 327
    const/4 v0, 0x0

    :try_start_d
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->fDisplayMode:Ljava/lang/reflect/Field;

    .line 328
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->mPopOver:Ljava/lang/reflect/Method;
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_0

    goto/16 :goto_7

    .line 323
    :cond_7
    :try_start_e
    const-string v0, "system blur: One UI 8.0 path, SecQsUiDisplayModeInteractor.isTablet() for the pop-over panel"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_4

    goto/16 :goto_7

    .line 340
    :catch_5
    move-exception v0

    move-object v0, v3

    .line 341
    goto/16 :goto_8

    .line 350
    :cond_8
    :try_start_f
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    const-string v8, "setBGColorAdjustment"

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Class;

    const/4 v10, 0x0

    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v11, v9, v10

    const/4 v10, 0x1

    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v11, v9, v10

    const/4 v10, 0x2

    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v11, v9, v10

    invoke-virtual {v4, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 352
    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 353
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->mBgMax:Ljava/lang/reflect/Method;

    .line 354
    sput-object v7, Ldev/flexy/controlcenter/SystemBlur;->mIsNight:Ljava/lang/reflect/Method;

    .line 355
    sput-object v4, Ldev/flexy/controlcenter/SystemBlur;->mSetBgAdjust:Ljava/lang/reflect/Method;

    .line 356
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->oneui9Tint:Z
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_2

    goto/16 :goto_9

    .line 392
    :cond_9
    const/4 v4, 0x0

    :try_start_10
    sput-boolean v4, Ldev/flexy/controlcenter/SystemBlur;->oneui9Tint:Z

    .line 393
    const-string v4, "system blur: One UI 9 tint model but getSemBlurInfoBuilder not hookable; One UI 9 tint path off (native tint under the scrim), radius still substituted"

    invoke-static {v4}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_6

    goto :goto_a

    .line 398
    :catch_6
    move-exception v3

    move v4, v0

    goto/16 :goto_0

    :cond_a
    move v0, v2

    .line 401
    goto/16 :goto_2

    .line 402
    :cond_b
    const-string v0, "hooks missing"

    goto/16 :goto_3

    .line 405
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "off (the screen capture instead), "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hooks; "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    .line 398
    :catch_7
    move-exception v0

    move-object v3, v0

    goto/16 :goto_0
.end method

.method static synthetic lambda$fail$5()V
    .locals 3

    .prologue
    .line 916
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 917
    if-eqz v0, :cond_0

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->mReemit:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->mReemit:Ljava/lang/reflect/Method;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 921
    :cond_0
    :goto_0
    return-void

    .line 918
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static synthetic lambda$fail$6()V
    .locals 0

    .prologue
    .line 923
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->decide()V

    return-void
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 369
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    .line 370
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    .line 371
    return-void
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 374
    .line 376
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->onFraction(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 380
    return-void

    .line 378
    :catchall_0
    move-exception v0

    .line 379
    throw v0
.end method

.method static synthetic lambda$installHooks$2(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 384
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/SystemBlur;->onBuilder(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$refresh$4()V
    .locals 0

    .prologue
    .line 474
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    return-void
.end method

.method static synthetic lambda$setUserLegacy$3(Z)V
    .locals 0

    .prologue
    .line 458
    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur;->setUserLegacy(Z)V

    return-void
.end method

.method static live()Z
    .locals 2

    .prologue
    sget-boolean v0, Ldev/flexy/controlcenter/ZestCcExtras;->noBlur:Z

    if-eqz v0, :zest_live_norm

    const/4 v0, 0x0

    return v0

    :zest_live_norm
    .line 447
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static massive()Z
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 557
    sget v2, Ldev/flexy/controlcenter/SystemBlur;->massive:I

    if-nez v2, :cond_0

    .line 558
    sput v0, Ldev/flexy/controlcenter/SystemBlur;->massive:I

    .line 560
    :try_start_0
    const-string v2, "com.android.systemui.QpRune"

    const/4 v3, 0x0

    sget-object v4, Ldev/flexy/controlcenter/SystemBlur;->loader:Ljava/lang/ClassLoader;

    invoke-static {v2, v3, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "QUICK_PANEL_BLUR_MASSIVE"

    .line 561
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 562
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 563
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    sput v2, Ldev/flexy/controlcenter/SystemBlur;->massive:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 568
    :cond_0
    :goto_0
    sget v2, Ldev/flexy/controlcenter/SystemBlur;->massive:I

    if-ne v2, v5, :cond_1

    :goto_1
    return v0

    :cond_1
    move v0, v1

    goto :goto_1

    .line 564
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method static mode()I
    .locals 1

    .prologue
    sget-boolean v0, Ldev/flexy/controlcenter/ZestCcExtras;->noBlur:Z

    if-eqz v0, :zest_mode_norm

    const/4 v0, 0x2

    return v0

    :zest_mode_norm
    .line 442
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    return v0
.end method

.method static name(I)Ljava/lang/String;
    .locals 1

    .prologue
    .line 451
    if-nez p0, :cond_0

    const-string v0, "system blur"

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string v0, "solid (One UI\'s blur is off)"

    goto :goto_0

    .line 452
    :cond_1
    const-string v0, "screen capture"

    goto :goto_0
.end method

.method private static number(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 3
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .prologue
    .line 416
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/SystemBlur;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 417
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_0

    .line 418
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v1

    invoke-static {v1}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 419
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v1

    invoke-static {v1}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 420
    :cond_0
    new-instance v0, Ljava/lang/NoSuchFieldException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not a float field"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 422
    :cond_1
    return-object v0
.end method

.method private static onBuilder(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 9

    .prologue
    const/16 v1, 0x100

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 746
    sget-boolean v3, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-eqz v3, :cond_0

    sget-boolean v3, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    if-nez v3, :cond_0

    sget-boolean v3, Ldev/flexy/controlcenter/SystemBlur;->oneui9Tint:Z

    if-nez v3, :cond_1

    .line 781
    :cond_0
    :goto_0
    return-void

    .line 748
    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-ne v3, v4, :cond_0

    .line 749
    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->mSetBgAdjust:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_0

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->mIsNight:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_0

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->mBgMax:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_0

    .line 751
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->share()F

    move-result v4

    .line 752
    cmpg-float v3, v4, v6

    if-lez v3, :cond_0

    .line 754
    :try_start_0
    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->fRepository:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 755
    if-eqz v3, :cond_4

    sget-object v5, Ldev/flexy/controlcenter/SystemBlur;->fCurve:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 756
    :goto_1
    if-eqz v3, :cond_0

    .line 757
    sget-object v5, Ldev/flexy/controlcenter/SystemBlur;->fFraction:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v5

    .line 758
    cmpg-float v6, v5, v6

    if-lez v6, :cond_0

    .line 761
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v7, Ldev/flexy/controlcenter/SystemBlur;->mIsNight:Ljava/lang/reflect/Method;

    sget-object v8, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v7, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 762
    sget-object v7, Ldev/flexy/controlcenter/SystemBlur;->bgA:[Ljava/lang/Float;

    if-eqz v7, :cond_2

    sget v7, Ldev/flexy/controlcenter/SystemBlur;->bgNight:I

    if-eqz v6, :cond_5

    :goto_2
    if-eq v7, v2, :cond_3

    :cond_2
    invoke-static {v6, v3}, Ldev/flexy/controlcenter/SystemBlur;->buildBgCache(ZLjava/lang/Object;)V

    .line 763
    :cond_3
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f19999a    # 0.6f

    div-float v3, v5, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v4

    .line 764
    const/high16 v3, 0x43800000    # 256.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 765
    if-gez v2, :cond_6

    .line 767
    :goto_3
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->BG_ARGS:[Ljava/lang/Object;

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->bgA:[Ljava/lang/Float;

    aget-object v3, v3, v0

    aput-object v3, v1, v2

    .line 768
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->BG_ARGS:[Ljava/lang/Object;

    const/4 v2, 0x1

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->bgMn:[Ljava/lang/Float;

    aget-object v3, v3, v0

    aput-object v3, v1, v2

    .line 769
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->BG_ARGS:[Ljava/lang/Object;

    const/4 v2, 0x2

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->bgMx:[Ljava/lang/Float;

    aget-object v3, v3, v0

    aput-object v3, v1, v2

    .line 770
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->mSetBgAdjust:Ljava/lang/reflect/Method;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->BG_ARGS:[Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 771
    sget-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->bg9Logged:Z

    if-nez v1, :cond_0

    .line 772
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->bg9Logged:Z

    .line 773
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "One UI 9 tint: bgColorAdjustment amount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->bgA:[Ljava/lang/Float;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " min="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->bgMn:[Ljava/lang/Float;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " max="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->bgMx:[Ljava/lang/Float;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (night "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fraction "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", share "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "); six-field colour curve ignored on 9, radius still substituted"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 778
    :catch_0
    move-exception v0

    .line 779
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 755
    :cond_4
    const/4 v3, 0x0

    goto/16 :goto_1

    :cond_5
    move v2, v0

    .line 762
    goto/16 :goto_2

    .line 766
    :cond_6
    if-le v2, v1, :cond_7

    move v0, v1

    goto/16 :goto_3

    :cond_7
    move v0, v2

    goto/16 :goto_3
.end method

.method private static onFraction(Ljava/lang/Object;)V
    .locals 4

    .prologue
    .line 596
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    if-eqz v0, :cond_1

    .line 641
    :cond_0
    :goto_0
    return-void

    .line 598
    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 600
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    .line 601
    :cond_2
    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur;->chain(Ljava/lang/Object;)V

    .line 602
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->curve:Ljava/lang/Object;

    .line 603
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fFraction:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    .line 604
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fSaturation:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sSaturation:F

    .line 605
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fBias:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sBias:F

    .line 606
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMinX:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sMinX:F

    .line 607
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMaxX:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sMaxX:F

    .line 608
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMinY:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sMinY:F

    .line 609
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMaxY:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sMaxY:F

    .line 610
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fRadius:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/SystemBlur;->sRadius:F

    .line 611
    sput-object v0, Ldev/flexy/controlcenter/SystemBlur;->snapFor:Ljava/lang/Object;

    .line 612
    const/4 v1, 0x0

    sput-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    .line 614
    sget-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->blocked:Z

    .line 615
    sget-boolean v2, Ldev/flexy/controlcenter/SystemBlur;->background:Z

    .line 616
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->readFlows()V

    .line 617
    sget-boolean v3, Ldev/flexy/controlcenter/SystemBlur;->blocked:Z

    if-ne v3, v1, :cond_3

    sget-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->background:Z

    if-ne v1, v2, :cond_3

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->binderNew()Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->decide()V

    .line 618
    :cond_4
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->share()F

    move-result v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/SystemBlur;->write(Ljava/lang/Object;F)V

    .line 624
    sget-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    if-eqz v1, :cond_6

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_6

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_6

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sentF:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_5

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sentS:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_6

    :cond_5
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->repository:Ljava/lang/Object;

    .line 626
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->fRadius:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    float-to-int v0, v0

    if-ne v1, v0, :cond_6

    .line 627
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->mReemit:Ljava/lang/reflect/Method;

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    :cond_6
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->sentF:F

    .line 630
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->sentS:F

    .line 633
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    const v1, 0x3f7d70a4    # 0.99f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->radiusCheck:Z

    if-nez v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    if-eqz v0, :cond_7

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z

    if-eqz v0, :cond_0

    .line 635
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->radiusCheck:Z

    .line 636
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->RADIUS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 638
    :catch_0
    move-exception v0

    .line 639
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V

    goto/16 :goto_0
.end method

.method private static only(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 427
    .line 428
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    move v0, v2

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v2, v3, v1

    .line 429
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 428
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 431
    :cond_1
    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    new-instance v1, Ljava/lang/NoSuchMethodException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 432
    :cond_2
    return-void
.end method

.method private static ourRadius()F
    .locals 8

    .prologue
    const/high16 v7, 0x40d00000    # 6.5f

    const/high16 v6, 0x3f800000    # 1.0f

    const v5, 0x3f13cd36

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v0, 0x0

    .line 818
    sget v1, Ldev/flexy/controlcenter/SystemBlur;->ptNow:F

    .line 819
    cmpl-float v2, v1, v0

    if-lez v2, :cond_1

    .line 820
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->radiusPt:F

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_0

    .line 821
    sput v1, Ldev/flexy/controlcenter/SystemBlur;->radiusPt:F

    .line 822
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->radiusFor:I

    .line 823
    mul-float v0, v7, v1

    sub-float/2addr v0, v4

    div-float/2addr v0, v5

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->radiusPx:F

    .line 825
    :cond_0
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->radiusPx:F

    .line 835
    :goto_0
    return v0

    .line 827
    :cond_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    .line 828
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 829
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 830
    sget v2, Ldev/flexy/controlcenter/SystemBlur;->radiusFor:I

    if-eq v1, v2, :cond_3

    .line 831
    sput v1, Ldev/flexy/controlcenter/SystemBlur;->radiusFor:I

    .line 832
    int-to-float v2, v1

    const v3, 0x43c48000    # 393.0f

    div-float/2addr v2, v3

    .line 833
    if-lez v1, :cond_2

    mul-float v0, v7, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v5

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :cond_2
    sput v0, Ldev/flexy/controlcenter/SystemBlur;->radiusPx:F

    .line 835
    :cond_3
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->radiusPx:F

    goto :goto_0
.end method

.method static perfBegin()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 930
    sput v0, Ldev/flexy/controlcenter/SystemBlur;->epUpdates:I

    .line 931
    sput v0, Ldev/flexy/controlcenter/SystemBlur;->epEmits:I

    .line 932
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->captures()I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/SystemBlur;->epCaptures:I

    .line 933
    return-void
.end method

.method static perfNote()Ljava/lang/String;
    .locals 4

    .prologue
    .line 937
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "backdrop "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    invoke-static {v1}, Ldev/flexy/controlcenter/SystemBlur;->name(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->why:Ljava/lang/String;

    .line 938
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 939
    sget v1, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    if-nez v1, :cond_0

    .line 940
    const-string v1, "; our tone curve at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->epShare:F

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " %, "

    .line 941
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->epUpdates:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of One UI\'s updates, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->epEmits:I

    .line 942
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " emitted for the slide"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 944
    :cond_0
    const-string v1, "), captures "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->captures()I

    move-result v1

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->epCaptures:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readFlows()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 493
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->interactor:Ljava/lang/Object;

    .line 494
    if-nez v0, :cond_0

    .line 497
    :goto_0
    return-void

    .line 495
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->mValue:Ljava/lang/reflect/Method;

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->fBlock:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->blocked:Z

    .line 496
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->mValue:Ljava/lang/reflect/Method;

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->fBackground:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->background:Z

    goto :goto_0
.end method

.method static refresh()V
    .locals 4

    .prologue
    .line 473
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 474
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 489
    :goto_0
    return-void

    .line 478
    :cond_0
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->binder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 479
    sget-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-eqz v1, :cond_1

    sget-boolean v1, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    .line 480
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->chain(Ljava/lang/Object;)V

    .line 481
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->readFlows()V

    .line 482
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->mPopOver:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->mPopOver:Ljava/lang/reflect/Method;

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->fDisplayMode:Ljava/lang/reflect/Field;

    .line 483
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->NO_ARGS:[Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 482
    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    :goto_1
    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->popOver:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 488
    :cond_1
    :goto_2
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->decide()V

    goto :goto_0

    .line 482
    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    .line 485
    :catch_0
    move-exception v0

    .line 486
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V

    goto :goto_2
.end method

.method private static same(F)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 863
    sget v1, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    cmpl-float v1, p0, v1

    if-nez v1, :cond_1

    .line 865
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v1, 0x0

    cmpl-float v1, p0, v1

    if-lez v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, p0, v1

    if-gez v1, :cond_2

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    sub-float v1, p0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static setPointScale(F)V
    .locals 1

    .prologue
    .line 245
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    sput p0, Ldev/flexy/controlcenter/SystemBlur;->ptNow:F

    .line 246
    :cond_0
    return-void
.end method

.method static setUserLegacy(Z)V
    .locals 2

    .prologue
    .line 457
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 458
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$4;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 464
    :cond_0
    :goto_0
    return-void

    .line 461
    :cond_1
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->userLegacy:Z

    if-eq p0, v0, :cond_0

    .line 462
    sput-boolean p0, Ldev/flexy/controlcenter/SystemBlur;->userLegacy:Z

    .line 463
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    goto :goto_0
.end method

.method private static share()F
    .locals 2

    .prologue
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->share0()F

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->blurShare(F)F

    move-result v0

    return v0
.end method

.method private static share0()F
    .locals 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 683
    sget v2, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    if-nez v2, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v2

    if-eqz v2, :cond_0

    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 686
    :cond_0
    :goto_0
    return v0

    .line 684
    :cond_1
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v2

    .line 685
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ldev/flexy/controlcenter/CCView;->pageShare()F

    move-result v2

    .line 686
    :goto_1
    cmpg-float v3, v2, v0

    if-lez v3, :cond_0

    cmpl-float v0, v2, v1

    if-ltz v0, :cond_3

    move v0, v1

    goto :goto_0

    .line 685
    :cond_2
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    sub-float v2, v1, v2

    goto :goto_1

    :cond_3
    move v0, v2

    .line 686
    goto :goto_0
.end method

.method static tonePart()F
    .locals 2

    sget v0, Ldev/flexy/controlcenter/SystemBlur;->mode:I

    if-nez v0, :cond_0

    sget v0, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    const v1, 0x3f19999a    # 0.6f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static update(Z)V
    .locals 2

    .prologue
    .line 845
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->installed:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->broken:Z

    if-eqz v0, :cond_1

    .line 860
    :cond_0
    :goto_0
    return-void

    .line 847
    :cond_1
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->share()F

    move-result v0

    .line 848
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->same(F)Z

    move-result v1

    if-nez v1, :cond_0

    .line 849
    if-eqz p0, :cond_2

    .line 850
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->pending:Z

    if-nez v0, :cond_0

    .line 851
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->pending:Z

    .line 852
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->APPLY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 857
    :catch_0
    move-exception v0

    .line 858
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 856
    :cond_2
    :try_start_1
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->emit(F)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method private static write(Ljava/lang/Object;F)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/high16 v7, 0x437f0000    # 255.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 694
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->snapFor:Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 728
    :goto_0
    return-void

    .line 696
    :cond_0
    cmpg-float v0, p1, v6

    if-gtz v0, :cond_2

    .line 697
    sget-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    if-eqz v0, :cond_1

    .line 698
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fSaturation:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sSaturation:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 699
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fBias:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sBias:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 700
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMinX:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sMinX:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 701
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMaxX:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sMaxX:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 702
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMinY:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sMinY:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 703
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fMaxY:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sMaxY:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 704
    sget-object v0, Ldev/flexy/controlcenter/SystemBlur;->fRadius:Ljava/lang/reflect/Field;

    sget v1, Ldev/flexy/controlcenter/SystemBlur;->sRadius:F

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 705
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    .line 707
    :cond_1
    sput v6, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    goto :goto_0

    .line 715
    :cond_2
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->ourRadius()F

    move-result v2

    invoke-static {v2}, Ldev/flexy/controlcenter/GlassLook;->blur(F)F

    move-result v2

    .line 716
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->slideFallback:Z

    if-eqz v0, :cond_3

    move v0, v1

    .line 717
    :goto_1
    sget-object v3, Ldev/flexy/controlcenter/SystemBlur;->fRadius:Ljava/lang/reflect/Field;

    cmpl-float v4, v2, v6

    if-lez v4, :cond_4

    sget v4, Ldev/flexy/controlcenter/SystemBlur;->sRadius:F

    sget v5, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    mul-float/2addr v2, v5

    sget v5, Ldev/flexy/controlcenter/SystemBlur;->sRadius:F

    sub-float/2addr v2, v5

    mul-float/2addr v0, v2

    add-float/2addr v0, v4

    :goto_2
    invoke-virtual {v3, p0, v0}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 719
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->snapF:F

    const v2, 0x3f19999a    # 0.6f

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 720
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fSaturation:Ljava/lang/reflect/Field;

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sSaturation:F

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v0

    sget v4, Ldev/flexy/controlcenter/SystemBlur;->sSaturation:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 721
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fBias:Ljava/lang/reflect/Field;

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sBias:F

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v0

    sget v4, Ldev/flexy/controlcenter/SystemBlur;->sBias:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 722
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMinX:Ljava/lang/reflect/Field;

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sMinX:F

    mul-float v3, v6, v0

    sget v4, Ldev/flexy/controlcenter/SystemBlur;->sMinX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 723
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMaxX:Ljava/lang/reflect/Field;

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sMaxX:F

    mul-float v3, v6, v0

    sub-float v3, v7, v3

    sget v4, Ldev/flexy/controlcenter/SystemBlur;->sMaxX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 724
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMinY:Ljava/lang/reflect/Field;

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sMinY:F

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, v0

    sget v4, Ldev/flexy/controlcenter/SystemBlur;->sMinY:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 725
    sget-object v1, Ldev/flexy/controlcenter/SystemBlur;->fMaxY:Ljava/lang/reflect/Field;

    sget v2, Ldev/flexy/controlcenter/SystemBlur;->sMaxY:F

    const/high16 v3, 0x42e60000    # 115.0f

    mul-float/2addr v0, v3

    sub-float v0, v7, v0

    sget v3, Ldev/flexy/controlcenter/SystemBlur;->sMaxY:F

    sub-float/2addr v0, v3

    mul-float/2addr v0, p1

    add-float/2addr v0, v2

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 726
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->tone(Ljava/lang/Object;F)V

    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SystemBlur;->wrote:Z

    .line 727
    sput p1, Ldev/flexy/controlcenter/SystemBlur;->applied:F

    goto/16 :goto_0

    :cond_3
    move v0, p1

    .line 716
    goto/16 :goto_1

    .line 717
    :cond_4
    sget v0, Ldev/flexy/controlcenter/SystemBlur;->sRadius:F

    goto :goto_2
.end method
