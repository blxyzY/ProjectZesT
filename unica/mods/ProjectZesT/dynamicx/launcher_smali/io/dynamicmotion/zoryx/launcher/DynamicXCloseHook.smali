.class public final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;,
        Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;
    }
.end annotation


# static fields
.field private static final ACTION_ISLAND_BOUNCE:Ljava/lang/String; = "com.zest.DYNAMICX_ISLAND_BOUNCE"

.field private static final STATE_STALE_MS:J = 0x104L

.field private static final STYLE_FLOAT:I = 0x1

.field private static final STYLE_FLUID:I = 0x0

.field private static final STYLE_VORTEX:I = 0x2

.field private static final sActiveFrame:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sActivePkgs:[Ljava/lang/String;

.field private static final sAnimStates:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCloseStyle:I

.field private static volatile sIslandRect:[F

.field private static volatile sLastCheckMs:J

.field private static volatile sMasterEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    const-wide/16 v0, 0x0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 33
    const/4 v0, 0x1

    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 34
    const/4 v0, 0x0

    sput v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sCloseStyle:I

    .line 35
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 36
    const/4 v0, 0x0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 85
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    .line 86
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 5

    .line 590
    if-nez p1, :cond_3

    return-void

    .line 591
    :cond_3
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 592
    const-string v0, "taskInfo"

    invoke-static {p1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 593
    if-eqz v0, :cond_5c

    .line 594
    const-string v2, "topActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 595
    const-string v2, "baseActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 596
    const-string v2, "realActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 597
    const-string v2, "baseIntent"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 599
    :cond_5c
    const-string v0, "componentName"

    invoke-static {p1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 600
    if-eqz p1, :cond_6f

    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 601
    :cond_6f
    return-void
.end method

.method private static appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 5

    .line 576
    if-nez p1, :cond_3

    return-void

    .line 578
    :cond_3
    :try_start_3
    instance-of v0, p1, [Ljava/lang/Object;

    if-eqz v0, :cond_15

    check-cast p1, [Ljava/lang/Object;

    .line 579
    array-length v0, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_30

    aget-object v2, p1, v1

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 580
    :cond_15
    instance-of v0, p1, Ljava/lang/Iterable;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Iterable;

    .line 581
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    goto :goto_1f

    .line 583
    :cond_2d
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_31

    .line 586
    :cond_30
    goto :goto_32

    .line 585
    :catchall_31
    move-exception p0

    .line 587
    :goto_32
    return-void
.end method

.method private static clamp(FFF)F
    .registers 4

    .line 489
    cmpg-float v0, p0, p1

    if-gez v0, :cond_6

    move p0, p1

    goto :goto_b

    :cond_6
    cmpl-float p1, p0, p2

    if-lez p1, :cond_b

    move p0, p2

    :cond_b
    :goto_b
    return p0
.end method

.method private static computeSpringProgress(Ljava/lang/Object;I)F
    .registers 4

    .line 478
    const/4 v0, 0x0

    if-gtz p1, :cond_4

    return v0

    .line 479
    :cond_4
    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->readCurrentRectF(Ljava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    .line 480
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_20

    .line 481
    :cond_11
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    int-to-float p1, p1

    div-float/2addr p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float p0, p1, p0

    invoke-static {p0, v0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result p0

    return p0

    .line 480
    :cond_20
    :goto_20
    return v0
.end method

.method private static findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 697
    nop

    .line 698
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 700
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 701
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 702
    return-object v1

    .line 705
    :catchall_14
    move-exception p0

    .line 706
    return-object v0

    .line 703
    :catch_16
    move-exception v0

    .line 704
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 707
    goto :goto_1

    .line 709
    :cond_1c
    return-object v0
.end method

.method private static fireIslandBounce(Landroid/content/Context;IF)V
    .registers 5

    .line 433
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.zest.DYNAMICX_ISLAND_BOUNCE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 434
    const-string v1, "com.android.systemui"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 435
    const-string v1, "style"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 436
    const-string p1, "normX"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 437
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    .line 439
    goto :goto_1b

    .line 438
    :catchall_1a
    move-exception p1

    .line 441
    :goto_1b
    nop

    .line 442
    :try_start_1c
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "unica_dynamicx_bounce"

    .line 444
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 441
    invoke-static {p0, p1, v0, v1}, Landroid/provider/Settings$Secure;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z
    :try_end_29
    .catchall {:try_start_1c .. :try_end_29} :catchall_2a

    .line 446
    goto :goto_2b

    .line 445
    :catchall_2a
    move-exception p0

    .line 447
    :goto_2b
    return-void
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 692
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 693
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_e

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    :cond_e
    return p2
.end method

.method private static getContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 5

    .line 614
    const-string v0, "context"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 615
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_d

    check-cast v0, Landroid/content/Context;

    return-object v0

    .line 617
    :cond_d
    const/4 v0, 0x0

    :try_start_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 618
    if-eqz v1, :cond_31

    .line 619
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 620
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_31

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 621
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_e .. :try_end_30} :catchall_32

    return-object p0

    .line 625
    :cond_31
    goto :goto_33

    .line 624
    :catchall_32
    move-exception p0

    .line 627
    :goto_33
    const/4 p0, 0x0

    :try_start_34
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 628
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 629
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_4f

    check-cast v0, Landroid/content/Context;
    :try_end_4e
    .catchall {:try_start_34 .. :try_end_4e} :catchall_50

    return-object v0

    .line 631
    :cond_4f
    goto :goto_51

    .line 630
    :catchall_50
    move-exception v0

    .line 632
    :goto_51
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 660
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 661
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 663
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 664
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 665
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 668
    :catchall_18
    move-exception p0

    .line 669
    return-object v1

    .line 666
    :catch_1a
    move-exception v1

    .line 667
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 670
    goto :goto_4

    .line 672
    :cond_20
    return-object v1
.end method

.method private static getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F
    .registers 3

    .line 646
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 647
    instance-of p1, p0, Ljava/lang/Float;

    if-eqz p1, :cond_e

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p2

    :cond_e
    return p2
.end method

.method private static getPointFField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/PointF;
    .registers 2

    .line 641
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 642
    instance-of p1, p0, Landroid/graphics/PointF;

    if-eqz p1, :cond_b

    check-cast p0, Landroid/graphics/PointF;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private static getRectField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Rect;
    .registers 2

    .line 636
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 637
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_b

    check-cast p0, Landroid/graphics/Rect;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private static invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 566
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 568
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 569
    if-eqz p1, :cond_16

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_17

    return-object p0

    .line 571
    :cond_16
    goto :goto_18

    .line 570
    :catchall_17
    move-exception p0

    .line 572
    :goto_18
    return-object v0
.end method

.method public static isClosingToIsland(Ljava/lang/Object;)Z
    .registers 12

    .line 95
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 97
    :cond_4
    :try_start_4
    const-string v1, "isMultiTargets"

    invoke-static {p0, v1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d

    return v0

    .line 98
    :cond_d
    const-string v1, "isForward"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_17

    return v0

    .line 99
    :cond_17
    const-string v1, "inputData"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 100
    if-eqz v1, :cond_28

    const-string v3, "isForward"

    invoke-static {v1, v3, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_28

    return v0

    .line 102
    :cond_28
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 104
    sget-object v5, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v5
    :try_end_2f
    .catchall {:try_start_4 .. :try_end_2f} :catchall_7a

    .line 105
    :try_start_2f
    sget-object v6, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v6, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    .line 106
    if-eqz v6, :cond_49

    iget-wide v7, v6, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->lastFrameMs:J

    sub-long v7, v3, v7

    const-wide/16 v9, 0x104

    cmp-long v7, v7, v9

    if-lez v7, :cond_49

    .line 107
    sget-object v6, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v6, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    const/4 v6, 0x0

    .line 110
    :cond_49
    monitor-exit v5
    :try_end_4a
    .catchall {:try_start_2f .. :try_end_4a} :catchall_77

    .line 111
    if-eqz v6, :cond_4f

    .line 112
    :try_start_4c
    iget-boolean p0, v6, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->matched:Z

    return p0

    .line 114
    :cond_4f
    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v5

    .line 115
    if-nez v5, :cond_56

    return v0

    .line 116
    :cond_56
    sget-wide v6, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    sub-long/2addr v3, v6

    const-wide/16 v6, 0x78

    cmp-long v3, v3, v6

    if-lez v3, :cond_62

    .line 117
    invoke-static {v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshState(Landroid/content/Context;)V

    .line 119
    :cond_62
    sget-boolean v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v3, :cond_75

    sget-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v3, v3

    if-lez v3, :cond_75

    sget-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 121
    invoke-static {p0, v1, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result p0
    :try_end_71
    .catchall {:try_start_4c .. :try_end_71} :catchall_7a

    if-eqz p0, :cond_75

    move v0, v2

    goto :goto_76

    :cond_75
    nop

    .line 119
    :goto_76
    return v0

    .line 110
    :catchall_77
    move-exception p0

    :try_start_78
    monitor-exit v5
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    :try_start_79
    throw p0
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_7a

    .line 122
    :catchall_7a
    move-exception p0

    .line 123
    return v0
.end method

.method private static lerp(FFF)F
    .registers 3

    .line 485
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 8

    .line 540
    const/4 v0, 0x0

    if-eqz p2, :cond_96

    array-length v1, p2

    if-nez v1, :cond_8

    goto/16 :goto_96

    .line 541
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x200

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 542
    const-string v2, "finalRemoteTargets"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 543
    const/16 v3, 0x20

    if-eqz v2, :cond_48

    .line 544
    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 545
    const-string v4, "getApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 546
    const-string v4, "getUnfilteredApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 547
    const-string v4, "apps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 548
    const-string v4, "unfilteredApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 550
    :cond_48
    const-string v2, "originalView"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 551
    const-string v2, "id"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 552
    if-eqz p1, :cond_77

    .line 553
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 555
    :cond_77
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 556
    array-length p1, p2

    move v1, v0

    :goto_7d
    if-ge v1, p1, :cond_95

    aget-object v2, p2, v1

    .line 557
    if-eqz v2, :cond_92

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8a

    goto :goto_92

    .line 558
    :cond_8a
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_92

    .line 559
    const/4 p0, 0x1

    return p0

    .line 556
    :cond_92
    :goto_92
    add-int/lit8 v1, v1, 0x1

    goto :goto_7d

    .line 562
    :cond_95
    return v0

    .line 540
    :cond_96
    :goto_96
    return v0
.end method

.method public static onAsMatrix(Ljava/lang/Object;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;
    .registers 5

    .line 128
    if-eqz p0, :cond_2b

    if-nez p1, :cond_5

    goto :goto_2b

    .line 130
    :cond_5
    :try_start_5
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;

    .line 131
    if-eqz v0, :cond_28

    iget-object v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->updateInfo:Ljava/lang/Object;

    if-eq v1, p0, :cond_14

    goto :goto_28

    .line 132
    :cond_14
    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    .line 133
    iget v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scaleX:F

    iget v2, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scaleY:F

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 134
    iget v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->tx:F

    iget v0, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->ty:F

    invoke-virtual {p0, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_29

    .line 135
    return-object p0

    .line 131
    :cond_28
    :goto_28
    return-object p1

    .line 136
    :catchall_29
    move-exception p0

    .line 137
    return-object p1

    .line 128
    :cond_2b
    :goto_2b
    return-object p1
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 43

    .line 142
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    if-eqz v0, :cond_5f6

    if-nez v6, :cond_a

    goto/16 :goto_5f6

    .line 144
    :cond_a
    :try_start_a
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v7

    .line 145
    if-nez v7, :cond_11

    return-void

    .line 147
    :cond_11
    const-string v1, "isMultiTargets"

    const/4 v8, 0x0

    invoke-static {v0, v1, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_20

    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void

    .line 148
    :cond_20
    const-string v1, "isForward"

    const/4 v9, 0x1

    invoke-static {v0, v1, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2f

    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void

    .line 150
    :cond_2f
    const-string v1, "inputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 151
    if-eqz v10, :cond_45

    const-string v1, "isForward"

    invoke-static {v10, v1, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_45

    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void

    .line 153
    :cond_45
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 155
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v1
    :try_end_4c
    .catchall {:try_start_a .. :try_end_4c} :catchall_5f4

    .line 156
    :try_start_4c
    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    .line 157
    if-eqz v2, :cond_66

    iget-wide v11, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->lastFrameMs:J

    sub-long v11, v4, v11

    const-wide/16 v13, 0x104

    cmp-long v3, v11, v13

    if-lez v3, :cond_66

    .line 158
    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    const/4 v2, 0x0

    .line 161
    :cond_66
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_4c .. :try_end_67} :catchall_5f1

    .line 163
    :try_start_67
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v11, v1, Landroid/util/DisplayMetrics;->density:F

    .line 164
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 165
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 166
    const-string v12, "screenSize"

    invoke-static {v0, v12}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 167
    instance-of v13, v12, [I

    const/4 v14, 0x2

    if-eqz v13, :cond_a5

    move-object v13, v12

    check-cast v13, [I

    array-length v15, v13

    if-lt v15, v14, :cond_a5

    aget v15, v13, v8

    if-lez v15, :cond_a5

    aget v15, v13, v9

    if-lez v15, :cond_a5

    .line 168
    aget v1, v13, v8

    .line 169
    aget v3, v13, v9

    move v12, v1

    move v13, v3

    goto :goto_bc

    .line 170
    :cond_a5
    instance-of v13, v12, Landroid/graphics/Point;

    if-eqz v13, :cond_ba

    check-cast v12, Landroid/graphics/Point;

    iget v13, v12, Landroid/graphics/Point;->x:I

    if-lez v13, :cond_ba

    iget v13, v12, Landroid/graphics/Point;->y:I

    if-lez v13, :cond_ba

    .line 171
    iget v1, v12, Landroid/graphics/Point;->x:I

    .line 172
    iget v3, v12, Landroid/graphics/Point;->y:I

    move v12, v1

    move v13, v3

    goto :goto_bc

    .line 175
    :cond_ba
    move v12, v1

    move v13, v3

    :goto_bc
    const/16 v16, 0x3

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v2, :cond_26e

    .line 177
    invoke-static {v7}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshState(Landroid/content/Context;)V

    .line 178
    sget-boolean v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v2, :cond_d8

    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v2, v2

    if-lez v2, :cond_d8

    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 180
    invoke-static {v0, v10, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d8

    move v2, v9

    goto :goto_d9

    :cond_d8
    move v2, v8

    .line 181
    :goto_d9
    if-nez v2, :cond_109

    .line 182
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 183
    sget-object v15, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v15
    :try_end_e3
    .catchall {:try_start_67 .. :try_end_e3} :catchall_5f4

    .line 184
    :try_start_e3
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    move-object v2, v1

    new-instance v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    const/4 v11, 0x0

    const/4 v14, 0x0

    move-object v3, v2

    const/4 v2, 0x0

    move-object v6, v3

    const/4 v3, 0x0

    move-object v7, v6

    const/4 v6, 0x0

    move-object v8, v7

    const/4 v7, 0x0

    move-object v9, v8

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v10, v9

    const/4 v9, 0x0

    move-object/from16 v16, v10

    const/4 v10, 0x0

    move-object/from16 v17, v16

    invoke-direct/range {v1 .. v14}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;-><init>(ZIJFFFFIIIIF)V

    move-object/from16 v2, v17

    invoke-virtual {v2, v0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    monitor-exit v15

    .line 186
    return-void

    .line 185
    :catchall_106
    move-exception v0

    monitor-exit v15
    :try_end_108
    .catchall {:try_start_e3 .. :try_end_108} :catchall_106

    :try_start_108
    throw v0

    .line 189
    :cond_109
    const-string v2, "crop"

    invoke-static {v6, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getRectField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object v2

    .line 190
    const/high16 v17, 0x3f000000    # 0.5f

    const/16 v1, 0xa

    if-eqz v2, :cond_123

    const v18, 0x3f4ccccd    # 0.8f

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    if-le v15, v1, :cond_126

    iget v15, v2, Landroid/graphics/Rect;->left:I

    move/from16 v28, v15

    goto :goto_128

    :cond_123
    const v18, 0x3f4ccccd    # 0.8f

    :cond_126
    move/from16 v28, v8

    .line 191
    :goto_128
    if-eqz v2, :cond_135

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v15

    if-le v15, v1, :cond_135

    iget v15, v2, Landroid/graphics/Rect;->top:I

    move/from16 v29, v15

    goto :goto_137

    :cond_135
    move/from16 v29, v8

    .line 192
    :goto_137
    if-eqz v2, :cond_144

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    if-le v15, v1, :cond_144

    iget v15, v2, Landroid/graphics/Rect;->right:I

    move/from16 v30, v15

    goto :goto_146

    :cond_144
    move/from16 v30, v12

    .line 193
    :goto_146
    if-eqz v2, :cond_153

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v15

    if-le v15, v1, :cond_153

    iget v1, v2, Landroid/graphics/Rect;->bottom:I

    move/from16 v31, v1

    goto :goto_155

    :cond_153
    move/from16 v31, v13

    .line 195
    :goto_155
    const-string v1, "scale"

    invoke-static {v6, v1, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v1

    .line 196
    const v2, 0x3ca3d70a    # 0.02f

    cmpg-float v2, v1, v2

    const/high16 v15, 0x40000000    # 2.0f

    if-lez v2, :cond_16c

    cmpl-float v2, v1, v15

    if-lez v2, :cond_169

    goto :goto_16c

    :cond_169
    move/from16 v26, v1

    goto :goto_16e

    :cond_16c
    :goto_16c
    move/from16 v26, v3

    .line 197
    :goto_16e
    const-string v1, "cornerRadius"

    const/high16 v2, 0x41e00000    # 28.0f

    mul-float/2addr v2, v11

    invoke-static {v6, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v27

    .line 199
    const-string v1, "point"

    invoke-static {v6, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getPointFField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object v1

    .line 201
    if-eqz v1, :cond_19a

    .line 202
    iget v3, v1, Landroid/graphics/PointF;->x:F

    move/from16 v34, v15

    add-int v15, v28, v30

    int-to-float v15, v15

    mul-float v15, v15, v17

    mul-float v15, v15, v26

    add-float/2addr v3, v15

    .line 203
    iget v1, v1, Landroid/graphics/PointF;->y:F

    add-int v15, v29, v31

    int-to-float v15, v15

    mul-float v15, v15, v17

    mul-float v15, v15, v26

    add-float/2addr v1, v15

    move/from16 v25, v1

    move/from16 v24, v3

    goto :goto_1bf

    .line 205
    :cond_19a
    move/from16 v34, v15

    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->readCurrentRectF(Ljava/lang/Object;)Landroid/graphics/RectF;

    move-result-object v1

    .line 206
    if-eqz v1, :cond_1b5

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1b5

    .line 207
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 208
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    move/from16 v25, v1

    move/from16 v24, v3

    goto :goto_1bf

    .line 210
    :cond_1b5
    int-to-float v1, v12

    mul-float v3, v1, v17

    .line 211
    int-to-float v1, v13

    mul-float v1, v1, v17

    move/from16 v25, v1

    move/from16 v24, v3

    .line 215
    :goto_1bf
    invoke-static {v0, v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->computeSpringProgress(Ljava/lang/Object;I)F

    move-result v32

    .line 216
    new-instance v19, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    sget v21, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sCloseStyle:I

    .line 219
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    const/16 v20, 0x1

    invoke-direct/range {v19 .. v32}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;-><init>(ZIJFFFFIIIIF)V

    move-object/from16 v15, v19

    .line 226
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v1
    :try_end_1d5
    .catchall {:try_start_108 .. :try_end_1d5} :catchall_5f4

    .line 227
    :try_start_1d5
    sget-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v0, v15}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    monitor-exit v1
    :try_end_1db
    .catchall {:try_start_1d5 .. :try_end_1db} :catchall_26b

    .line 231
    :try_start_1db
    invoke-static {v12, v13, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->resolveIslandPill(IIF)[F

    move-result-object v1

    .line 232
    aget v3, v1, v8

    aget v19, v1, v14

    add-float v3, v3, v19

    mul-float v3, v3, v17

    .line 233
    aget v19, v1, v9

    aget v20, v1, v16

    add-float v19, v19, v20

    mul-float v19, v19, v17

    .line 234
    aget v20, v1, v14

    aget v21, v1, v8

    sub-float v20, v20, v21

    const v21, 0x3f0ccccd    # 0.55f

    move/from16 v22, v14

    mul-float v14, v20, v21

    const/high16 v20, 0x42680000    # 58.0f

    move/from16 v21, v9

    mul-float v9, v11, v20

    invoke-static {v14, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 235
    aget v14, v1, v16

    aget v1, v1, v21

    sub-float/2addr v14, v1

    mul-float v14, v14, v18

    invoke-static {v14, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 236
    mul-float v2, v9, v17

    sub-float v2, v3, v2

    .line 237
    mul-float v3, v11, v34

    mul-float v14, v1, v17

    sub-float v14, v19, v14

    invoke-static {v3, v14}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 238
    move v14, v1

    const-string v1, "finalEndRect"

    add-float/2addr v9, v2

    add-float/2addr v14, v3

    move-object/from16 v19, v15

    move-wide/from16 v39, v4

    move v4, v9

    move v5, v14

    move/from16 v9, v17

    move-wide/from16 v14, v39

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 239
    if-eqz v10, :cond_268

    .line 240
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getEndRect"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 241
    if-eqz v0, :cond_268

    .line 242
    new-array v1, v8, [Ljava/lang/Object;

    invoke-virtual {v0, v10, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 243
    instance-of v1, v0, Landroid/graphics/RectF;

    if-eqz v1, :cond_24f

    check-cast v0, Landroid/graphics/RectF;

    .line 244
    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_268

    .line 245
    :cond_24f
    instance-of v1, v0, Landroid/graphics/Rect;

    if-eqz v1, :cond_268

    check-cast v0, Landroid/graphics/Rect;

    .line 246
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V
    :try_end_268
    .catchall {:try_start_1db .. :try_end_268} :catchall_5f4

    .line 252
    :cond_268
    :goto_268
    move-object/from16 v10, v19

    goto :goto_279

    .line 228
    :catchall_26b
    move-exception v0

    :try_start_26c
    monitor-exit v1
    :try_end_26d
    .catchall {:try_start_26c .. :try_end_26d} :catchall_26b

    :try_start_26d
    throw v0

    .line 175
    :cond_26e
    move/from16 v21, v9

    move/from16 v22, v14

    const/high16 v9, 0x3f000000    # 0.5f

    const v18, 0x3f4ccccd    # 0.8f

    move-wide v14, v4

    move-object v10, v2

    .line 252
    :goto_279
    iget-boolean v0, v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->matched:Z

    if-nez v0, :cond_285

    .line 253
    iput-wide v14, v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->lastFrameMs:J

    .line 254
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 255
    return-void

    .line 257
    :cond_285
    iput-wide v14, v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->lastFrameMs:J

    .line 259
    invoke-static {v12, v13, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->resolveIslandPill(IIF)[F

    move-result-object v0

    .line 260
    aget v1, v0, v22

    aget v2, v0, v8

    sub-float/2addr v1, v2

    .line 261
    aget v2, v0, v16

    aget v3, v0, v21

    sub-float v13, v2, v3

    .line 262
    aget v2, v0, v8

    aget v3, v0, v22

    add-float/2addr v2, v3

    mul-float/2addr v2, v9

    .line 263
    aget v3, v0, v21

    aget v0, v0, v16

    add-float/2addr v3, v0

    mul-float/2addr v3, v9

    .line 268
    iget v0, v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->style:I

    packed-switch v0, :pswitch_data_5f8

    .line 281
    nop

    .line 282
    nop

    .line 283
    goto :goto_2c1

    .line 275
    :pswitch_2aa
    nop

    .line 276
    nop

    .line 277
    nop

    .line 278
    const/high16 v0, 0x437a0000    # 250.0f

    const v8, 0x3f051eb8    # 0.52f

    move/from16 v15, v18

    goto :goto_2c9

    .line 270
    :pswitch_2b5
    nop

    .line 271
    nop

    .line 272
    nop

    .line 273
    const/high16 v0, 0x43c30000    # 390.0f

    const v8, 0x3f19999a    # 0.6f

    const v15, 0x3f570a3d    # 0.84f

    goto :goto_2c9

    .line 283
    :goto_2c1
    const/high16 v0, 0x43a00000    # 320.0f

    const v8, 0x3f0f5c29    # 0.56f

    const v15, 0x3f51eb85    # 0.82f

    .line 287
    :goto_2c9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    const v14, 0x3f51eb85    # 0.82f

    iget-wide v4, v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startMs:J

    sub-long v4, v16, v4

    move/from16 v17, v14

    move/from16 v16, v15

    const-wide/16 v14, 0x0

    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v4, v4

    .line 288
    div-float/2addr v4, v0

    const/4 v14, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v4, v14, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v15

    .line 290
    sub-float v4, v0, v15

    .line 291
    move/from16 v19, v9

    move-object/from16 v20, v10

    float-to-double v9, v15

    const-wide v23, 0x400921fb54442d18L    # Math.PI

    mul-double v9, v9, v23

    move/from16 v26, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v0, v14

    .line 299
    move-object/from16 v14, v20

    iget v5, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropR:I

    iget v15, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropL:I

    sub-int/2addr v5, v15

    int-to-float v5, v5

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v15, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 300
    iget v15, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    move/from16 v20, v0

    iget v0, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    sub-int/2addr v15, v0

    int-to-float v0, v15

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v15, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 302
    const/high16 v15, 0x42940000    # 74.0f

    mul-float/2addr v15, v11

    div-float/2addr v15, v5

    move/from16 v27, v5

    const v5, 0x3e23d70a    # 0.16f

    move/from16 v28, v8

    const v8, 0x3e99999a    # 0.3f

    invoke-static {v15, v5, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v5

    .line 303
    mul-float v8, v1, v19

    div-float v8, v8, v27

    const v15, 0x3e3851ec    # 0.18f

    move-wide/from16 v29, v9

    const v9, 0x3d75c28f    # 0.06f

    invoke-static {v8, v9, v15}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v8

    .line 305
    iget v10, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->style:I

    move/from16 v31, v9

    const v32, 0x3dcccccd    # 0.1f

    const v34, 0x3df5c28f    # 0.12f

    const v35, 0x3ea3d70a    # 0.32f

    move/from16 v9, v21

    const v36, 0x3d4ccccd    # 0.05f

    if-ne v10, v9, :cond_3c1

    .line 308
    const v9, 0x3ecccccd    # 0.4f

    move/from16 v10, v26

    const/4 v15, 0x0

    invoke-static {v15, v9, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v9

    .line 309
    move/from16 v37, v11

    const/high16 v11, 0x3f800000    # 1.0f

    const v15, 0x3f0f5c29    # 0.56f

    invoke-static {v15, v11, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v15

    .line 310
    iget v11, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startScale:F

    const v17, 0x3f91eb85    # 1.14f

    mul-float v5, v5, v17

    invoke-static {v11, v5, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    .line 311
    invoke-static {v5, v8, v15}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    .line 312
    const v8, 0x3f75c28f    # 0.96f

    const/4 v15, 0x0

    invoke-static {v15, v8, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v8

    .line 313
    mul-float v9, v4, v4

    const/high16 v33, 0x3f800000    # 1.0f

    sub-float v9, v33, v9

    .line 314
    const-wide/high16 v17, 0x3ff8000000000000L    # 1.5

    mul-double v17, v17, v29

    move v15, v12

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const/high16 v12, 0x41d00000    # 26.0f

    mul-float/2addr v11, v12

    mul-float v11, v11, v37

    mul-float/2addr v11, v4

    .line 315
    iget v4, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    invoke-static {v4, v2, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v2

    add-float/2addr v2, v11

    .line 316
    iget v4, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCy:F

    invoke-static {v4, v3, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v3

    const/high16 v4, 0x42400000    # 48.0f

    mul-float v11, v37, v4

    mul-float v11, v11, v20

    sub-float/2addr v3, v11

    .line 317
    nop

    .line 318
    nop

    .line 319
    const v4, 0x3d23d70a    # 0.04f

    const v8, 0x3eb851ec    # 0.36f

    invoke-static {v4, v8, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v4

    .line 320
    const v8, 0x3f428f5c    # 0.76f

    const v9, 0x3f7ae148    # 0.98f

    invoke-static {v8, v9, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v8

    .line 321
    move v9, v8

    move/from16 v38, v13

    move v8, v4

    move v4, v5

    goto/16 :goto_4d4

    :cond_3c1
    move/from16 v37, v11

    move v15, v12

    move/from16 v10, v26

    iget v9, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->style:I

    move/from16 v12, v22

    if-ne v9, v12, :cond_462

    .line 324
    mul-float v9, v4, v4

    mul-float/2addr v9, v4

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v9, v12, v9

    .line 325
    move/from16 v38, v13

    move/from16 v11, v19

    const v22, 0x3ec28f5c    # 0.38f

    invoke-static {v11, v12, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v13

    .line 326
    iget v11, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startScale:F

    const v12, 0x3f47ae14    # 0.78f

    mul-float/2addr v5, v12

    invoke-static {v11, v5, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    .line 327
    mul-float v8, v8, v17

    invoke-static {v5, v8, v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    .line 328
    float-to-double v8, v4

    const-wide v11, 0x4006666666666666L    # 2.8

    invoke-static {v8, v9, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    double-to-float v4, v8

    const/high16 v33, 0x3f800000    # 1.0f

    sub-float v4, v33, v4

    .line 329
    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double v8, v8, v29

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    const/high16 v9, 0x42300000    # 44.0f

    mul-float/2addr v8, v9

    mul-float v8, v8, v37

    const v9, 0x3f266666    # 0.65f

    mul-float/2addr v9, v10

    const/high16 v33, 0x3f800000    # 1.0f

    sub-float v9, v33, v9

    mul-float/2addr v8, v9

    .line 330
    iget v9, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    invoke-static {v9, v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v2

    add-float/2addr v2, v8

    .line 331
    iget v8, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCy:F

    invoke-static {v8, v3, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    mul-float v11, v37, v4

    mul-float v11, v11, v20

    sub-float/2addr v3, v11

    .line 332
    const v18, 0x3f0f5c29    # 0.56f

    sub-float v4, v10, v18

    div-float v4, v4, v22

    const/4 v8, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v4, v8, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v4

    float-to-double v8, v4

    mul-double v8, v8, v23

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v4, v8

    .line 333
    mul-float v9, v4, v32

    sub-float v8, v11, v9

    mul-float/2addr v8, v5

    .line 334
    mul-float v4, v4, v34

    add-float/2addr v4, v11

    mul-float/2addr v5, v4

    .line 335
    const v4, 0x3cf5c28f    # 0.03f

    const v9, 0x3e8f5c29    # 0.28f

    invoke-static {v4, v9, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v4

    .line 336
    const v9, 0x3f2e147b    # 0.68f

    const v11, 0x3f733333    # 0.95f

    invoke-static {v9, v11, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v9

    .line 337
    move/from16 v39, v8

    move v8, v4

    move v4, v5

    move/from16 v5, v39

    goto :goto_4d4

    .line 340
    :cond_462
    move/from16 v38, v13

    const v22, 0x3ec28f5c    # 0.38f

    const v9, 0x3ee147ae    # 0.44f

    const/4 v11, 0x0

    invoke-static {v11, v9, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v9

    .line 341
    const v11, 0x3f0f5c29    # 0.56f

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v11, v12, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v11

    .line 342
    iget v12, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startScale:F

    invoke-static {v12, v5, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    .line 343
    invoke-static {v5, v8, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    .line 344
    mul-float v8, v4, v4

    mul-float/2addr v8, v4

    const/high16 v33, 0x3f800000    # 1.0f

    sub-float v4, v33, v8

    .line 345
    nop

    .line 346
    iget v8, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    invoke-static {v8, v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v2

    .line 347
    iget v8, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCy:F

    invoke-static {v8, v3, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float v11, v37, v4

    mul-float v11, v11, v20

    sub-float/2addr v3, v11

    .line 348
    const v4, 0x3f23d70a    # 0.64f

    sub-float v4, v10, v4

    div-float v4, v4, v35

    const/4 v8, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v4, v8, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v4

    float-to-double v8, v4

    mul-double v8, v8, v23

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v4, v8

    .line 349
    mul-float v9, v4, v36

    sub-float v8, v11, v9

    mul-float/2addr v8, v5

    .line 350
    mul-float v4, v4, v31

    add-float/2addr v4, v11

    mul-float/2addr v5, v4

    .line 351
    move/from16 v4, v22

    move/from16 v9, v36

    invoke-static {v9, v4, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v4

    .line 352
    const v9, 0x3f3851ec    # 0.72f

    const v11, 0x3f75c28f    # 0.96f

    invoke-static {v9, v11, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v9

    move/from16 v39, v8

    move v8, v4

    move v4, v5

    move/from16 v5, v39

    .line 356
    :goto_4d4
    invoke-static/range {p0 .. p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->suppressContainerOverlay(Ljava/lang/Object;)V

    .line 359
    const v11, 0x3f828f5c    # 1.02f

    mul-float v11, v11, v27

    invoke-static {v0, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 360
    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float v13, v38, v1

    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr v13, v1

    move/from16 v1, v35

    invoke-static {v1, v13}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 361
    mul-float v1, v1, v27

    invoke-static {v11, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 362
    invoke-static {v0, v11, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v0

    invoke-static {v0, v1, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v11

    .line 363
    iget v0, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    iget v1, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v19, 0x3f000000    # 0.5f

    mul-float v0, v0, v19

    .line 364
    iget v1, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropL:I

    .line 365
    iget v12, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropR:I

    .line 366
    mul-float v13, v11, v19

    sub-float v17, v0, v13

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v17

    .line 367
    add-float/2addr v0, v13

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 368
    add-int/lit8 v13, v17, 0x4

    if-gt v0, v13, :cond_529

    .line 369
    iget v0, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    .line 370
    iget v13, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    move/from16 v39, v13

    move v13, v0

    move/from16 v0, v39

    goto :goto_52b

    .line 368
    :cond_529
    move/from16 v13, v17

    .line 373
    :goto_52b
    move/from16 v17, v2

    const-string v2, "crop"

    invoke-static {v6, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getRectField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object v2

    .line 374
    if-eqz v2, :cond_538

    .line 375
    invoke-virtual {v2, v1, v13, v12, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 378
    :cond_538
    add-int/2addr v1, v12

    int-to-float v1, v1

    const/high16 v19, 0x3f000000    # 0.5f

    mul-float v1, v1, v19

    .line 379
    add-int/2addr v13, v0

    int-to-float v0, v13

    mul-float v0, v0, v19

    .line 380
    mul-float/2addr v1, v5

    sub-float v2, v17, v1

    .line 381
    mul-float/2addr v0, v4

    sub-float/2addr v3, v0

    .line 383
    const-string v0, "point"

    invoke-static {v6, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getPointFField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object v0

    .line 384
    if-eqz v0, :cond_552

    .line 385
    invoke-virtual {v0, v2, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 387
    :cond_552
    const-string v0, "scale"

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v6, v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 388
    sget-object v12, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    new-instance v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;

    move v1, v4

    move v4, v2

    move v2, v5

    move v5, v3

    move v3, v1

    move-object v1, v6

    move/from16 v6, v27

    invoke-direct/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;-><init>(Ljava/lang/Object;FFFF)V

    invoke-virtual {v12, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 390
    invoke-static {v6, v11}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, v3

    .line 391
    const/high16 v3, 0x41b00000    # 22.0f

    mul-float v11, v37, v3

    move/from16 v3, v34

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v11, v3

    invoke-static {v0, v11}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 392
    const v4, 0x3f0a3d71    # 0.54f

    mul-float v13, v38, v4

    const v4, 0x3da3d70a    # 0.08f

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v13, v2

    invoke-static {v0, v13}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 393
    iget v2, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCorner:F

    invoke-static {v2, v3, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v2

    invoke-static {v2, v0, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v0

    .line 394
    const-string v2, "cornerRadius"

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 396
    cmpg-float v0, v10, v16

    if-gez v0, :cond_5af

    .line 397
    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_5c4

    .line 398
    :cond_5af
    sub-float v0, v10, v16

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float v3, v11, v16

    const v9, 0x3d4ccccd    # 0.05f

    invoke-static {v9, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v0, v2

    sub-float v3, v11, v0

    const/4 v8, 0x0

    invoke-static {v3, v8, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v3

    .line 399
    :goto_5c4
    const-string v0, "alpha"

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 401
    iget-boolean v0, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->bounceSent:Z

    if-nez v0, :cond_5f0

    cmpl-float v0, v10, v28

    if-ltz v0, :cond_5f0

    .line 402
    const/4 v9, 0x1

    iput-boolean v9, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->bounceSent:Z

    .line 403
    if-lez v15, :cond_5e9

    iget v0, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    move v12, v15

    int-to-float v1, v12

    div-float/2addr v0, v1

    const v1, 0x3f666666    # 0.9f

    move/from16 v2, v32

    invoke-static {v0, v2, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v1

    goto :goto_5eb

    :cond_5e9
    move/from16 v1, v19

    .line 404
    :goto_5eb
    iget v0, v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->style:I

    invoke-static {v7, v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->fireIslandBounce(Landroid/content/Context;IF)V
    :try_end_5f0
    .catchall {:try_start_26d .. :try_end_5f0} :catchall_5f4

    .line 407
    :cond_5f0
    goto :goto_5f5

    .line 161
    :catchall_5f1
    move-exception v0

    :try_start_5f2
    monitor-exit v1
    :try_end_5f3
    .catchall {:try_start_5f2 .. :try_end_5f3} :catchall_5f1

    :try_start_5f3
    throw v0
    :try_end_5f4
    .catchall {:try_start_5f3 .. :try_end_5f4} :catchall_5f4

    .line 406
    :catchall_5f4
    move-exception v0

    .line 408
    :goto_5f5
    return-void

    .line 142
    :cond_5f6
    :goto_5f6
    return-void

    nop

    :pswitch_data_5f8
    .packed-switch 0x1
        :pswitch_2b5
        :pswitch_2aa
    .end packed-switch
.end method

.method private static readCurrentRectF(Ljava/lang/Object;)Landroid/graphics/RectF;
    .registers 4

    .line 466
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "outputData"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 467
    if-nez p0, :cond_a

    return-object v0

    .line 468
    :cond_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCurrentRectF"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 469
    if-nez v1, :cond_17

    return-object v0

    .line 470
    :cond_17
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 471
    instance-of v1, p0, Landroid/graphics/RectF;

    if-eqz v1, :cond_25

    check-cast p0, Landroid/graphics/RectF;
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_26

    move-object v0, p0

    :cond_25
    return-object v0

    .line 472
    :catchall_26
    move-exception p0

    .line 473
    return-object v0
.end method

.method private static refreshState(Landroid/content/Context;)V
    .registers 9

    .line 498
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 500
    nop

    .line 501
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 500
    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    move v0, v2

    goto :goto_18

    :cond_17
    move v0, v1

    :goto_18
    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 502
    nop

    .line 503
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "unica_dynamicx_prefs"

    .line 502
    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 504
    const/4 v3, 0x2

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_53

    .line 505
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 506
    const-string v0, "close_anim_style"

    const-string v5, "fluid"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    const-string v4, "float"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_46

    .line 508
    sput v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sCloseStyle:I

    goto :goto_53

    .line 509
    :cond_46
    const-string v4, "vortex"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 510
    sput v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sCloseStyle:I

    goto :goto_53

    .line 512
    :cond_51
    sput v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sCloseStyle:I

    .line 515
    :cond_53
    :goto_53
    nop

    .line 516
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "unica_dynamicx_exit_pkg"

    .line 515
    invoke-static {v0, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_5e
    .catchall {:try_start_7 .. :try_end_5e} :catchall_b4

    .line 517
    const-string v4, ","

    if-eqz v0, :cond_6f

    :try_start_62
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6f

    .line 518
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    goto :goto_73

    .line 520
    :cond_6f
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 522
    :goto_73
    nop

    .line 523
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_island_rect"

    .line 522
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 524
    if-eqz p0, :cond_b3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b3

    .line 525
    invoke-virtual {p0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 526
    array-length v0, p0

    const/4 v4, 0x4

    if-ne v0, v4, :cond_b3

    .line 527
    aget-object v0, p0, v1

    .line 528
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aget-object v5, p0, v2

    .line 529
    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    aget-object v6, p0, v3

    .line 530
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x3

    aget-object p0, p0, v7

    .line 531
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    new-array v4, v4, [F

    aput v0, v4, v1

    aput v5, v4, v2

    aput v6, v4, v3

    aput p0, v4, v7

    sput-object v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F
    :try_end_b3
    .catchall {:try_start_62 .. :try_end_b3} :catchall_b4

    .line 536
    :cond_b3
    goto :goto_b5

    .line 535
    :catchall_b4
    move-exception p0

    .line 537
    :goto_b5
    return-void
.end method

.method private static resolveIslandPill(IIF)[F
    .registers 11

    .line 450
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 451
    const/4 v1, 0x1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v0, :cond_35

    array-length v6, v0

    if-ne v6, v2, :cond_35

    aget v6, v0, v4

    aget v7, v0, v5

    cmpl-float v6, v6, v7

    if-lez v6, :cond_35

    aget v6, v0, v3

    aget v7, v0, v1

    cmpl-float v6, v6, v7

    if-lez v6, :cond_35

    aget v6, v0, v5

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_35

    aget v6, v0, v4

    int-to-float v7, p0

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_35

    aget v6, v0, v3

    int-to-float p1, p1

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr p1, v7

    cmpg-float p1, v6, p1

    if-gez p1, :cond_35

    .line 455
    return-object v0

    .line 457
    :cond_35
    const/high16 p1, 0x42fc0000    # 126.0f

    mul-float/2addr p1, p2

    .line 458
    const/high16 v0, 0x42100000    # 36.0f

    mul-float/2addr v0, p2

    .line 459
    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr p2, v6

    .line 460
    int-to-float p0, p0

    sub-float/2addr p0, p1

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr p0, v6

    .line 461
    add-float/2addr p1, p0

    add-float/2addr v0, p2

    new-array v2, v2, [F

    aput p0, v2, v5

    aput p2, v2, v1

    aput p1, v2, v4

    aput v0, v2, v3

    return-object v2
.end method

.method private static safeToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 604
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 606
    :cond_5
    :try_start_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 607
    if-eqz p0, :cond_c

    move-object v0, p0

    :cond_c
    return-object v0

    .line 608
    :catchall_d
    move-exception p0

    .line 609
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 676
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 677
    :goto_4
    if-eqz v0, :cond_1e

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_1e

    .line 679
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 680
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 681
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_18
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 682
    return-void

    .line 685
    :catchall_16
    move-exception p0

    .line 686
    return-void

    .line 683
    :catch_18
    move-exception v1

    .line 684
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 687
    goto :goto_4

    .line 689
    :cond_1e
    return-void
.end method

.method private static setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V
    .registers 6

    .line 651
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 652
    instance-of p1, p0, Landroid/graphics/RectF;

    if-eqz p1, :cond_e

    check-cast p0, Landroid/graphics/RectF;

    .line 653
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_27

    .line 654
    :cond_e
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_27

    check-cast p0, Landroid/graphics/Rect;

    .line 655
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 657
    :cond_27
    :goto_27
    return-void
.end method

.method private static smoothstep(FFF)F
    .registers 4

    .line 493
    sub-float/2addr p2, p0

    const v0, 0x38d1b717    # 1.0E-4f

    sub-float/2addr p1, p0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p2, p0

    const/4 p0, 0x0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p2, p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result p0

    .line 494
    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method private static suppressContainerOverlay(Ljava/lang/Object;)V
    .registers 5

    .line 412
    :try_start_0
    const-string v0, "outputData"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 413
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 414
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 415
    const-string v3, "fgAlpha"

    invoke-static {v0, v3, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 416
    const-string v3, "bgAlpha"

    invoke-static {v0, v3, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 417
    const-string v3, "containerAlpha"

    invoke-static {v0, v3, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 419
    :cond_1c
    const-string v0, "getContainerView"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 420
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_2b

    check-cast v0, Landroid/view/View;

    .line 421
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 423
    :cond_2b
    const-string v0, "containerWidgetView"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 424
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_3a

    check-cast p0, Landroid/view/View;

    .line 425
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    .line 428
    :cond_3a
    goto :goto_3c

    .line 427
    :catchall_3b
    move-exception p0

    .line 429
    :goto_3c
    return-void
.end method
