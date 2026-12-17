.class public final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;,
        Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;
    }
.end annotation


# static fields
.field private static final ACTION_ISLAND_BOUNCE:Ljava/lang/String; = "com.zest.DYNAMICX_ISLAND_BOUNCE"

.field private static final FLOAT_DURATION_MS:F = 340.0f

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

.field private static volatile sIslandRect:[F

.field private static volatile sLastCheckMs:J

.field private static volatile sMasterEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    const-wide/16 v0, 0x0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 28
    const/4 v0, 0x1

    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 29
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 30
    const/4 v0, 0x0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 73
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    .line 74
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 5

    .line 431
    if-nez p1, :cond_3

    return-void

    .line 432
    :cond_3
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 433
    const-string v0, "taskInfo"

    invoke-static {p1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 434
    if-eqz v0, :cond_5c

    .line 435
    const-string v2, "topActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 436
    const-string v2, "baseActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 437
    const-string v2, "realActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 438
    const-string v2, "baseIntent"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 440
    :cond_5c
    const-string v0, "componentName"

    invoke-static {p1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 441
    if-eqz p1, :cond_6f

    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 442
    :cond_6f
    return-void
.end method

.method private static appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 5

    .line 417
    if-nez p1, :cond_3

    return-void

    .line 419
    :cond_3
    :try_start_3
    instance-of v0, p1, [Ljava/lang/Object;

    if-eqz v0, :cond_15

    check-cast p1, [Ljava/lang/Object;

    .line 420
    array-length v0, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_30

    aget-object v2, p1, v1

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 421
    :cond_15
    instance-of v0, p1, Ljava/lang/Iterable;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Iterable;

    .line 422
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

    .line 424
    :cond_2d
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_31

    .line 427
    :cond_30
    goto :goto_32

    .line 426
    :catchall_31
    move-exception p0

    .line 428
    :goto_32
    return-void
.end method

.method private static clamp(FFF)F
    .registers 4

    .line 343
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

    .line 332
    const/4 v0, 0x0

    if-gtz p1, :cond_4

    return v0

    .line 333
    :cond_4
    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->readCurrentRectF(Ljava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    .line 334
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_20

    .line 335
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

    .line 334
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

    .line 538
    nop

    .line 539
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 541
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 542
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 543
    return-object v1

    .line 546
    :catchall_14
    move-exception p0

    .line 547
    return-object v0

    .line 544
    :catch_16
    move-exception v0

    .line 545
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 548
    goto :goto_1

    .line 550
    :cond_1c
    return-object v0
.end method

.method private static fireIslandBounce(Landroid/content/Context;)V
    .registers 4

    .line 289
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.zest.DYNAMICX_ISLAND_BOUNCE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 290
    const-string v1, "com.android.systemui"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 293
    goto :goto_11

    .line 292
    :catchall_10
    move-exception v0

    .line 295
    :goto_11
    nop

    .line 296
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_bounce"

    .line 298
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 295
    invoke-static {p0, v0, v1, v2}, Landroid/provider/Settings$Secure;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z
    :try_end_1f
    .catchall {:try_start_12 .. :try_end_1f} :catchall_20

    .line 300
    goto :goto_21

    .line 299
    :catchall_20
    move-exception p0

    .line 301
    :goto_21
    return-void
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 533
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 534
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

    .line 455
    const-string v0, "context"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 456
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_d

    check-cast v0, Landroid/content/Context;

    return-object v0

    .line 458
    :cond_d
    const/4 v0, 0x0

    :try_start_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 459
    if-eqz v1, :cond_31

    .line 460
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 461
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_31

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 462
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_e .. :try_end_30} :catchall_32

    return-object p0

    .line 466
    :cond_31
    goto :goto_33

    .line 465
    :catchall_32
    move-exception p0

    .line 468
    :goto_33
    const/4 p0, 0x0

    :try_start_34
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 469
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 470
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_4f

    check-cast v0, Landroid/content/Context;
    :try_end_4e
    .catchall {:try_start_34 .. :try_end_4e} :catchall_50

    return-object v0

    .line 472
    :cond_4f
    goto :goto_51

    .line 471
    :catchall_50
    move-exception v0

    .line 473
    :goto_51
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 501
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 502
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 504
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 505
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 506
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 509
    :catchall_18
    move-exception p0

    .line 510
    return-object v1

    .line 507
    :catch_1a
    move-exception v1

    .line 508
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 511
    goto :goto_4

    .line 513
    :cond_20
    return-object v1
.end method

.method private static getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F
    .registers 3

    .line 487
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 488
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

    .line 482
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 483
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

    .line 477
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 478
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

    .line 407
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 409
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 410
    if-eqz p1, :cond_16

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_17

    return-object p0

    .line 412
    :cond_16
    goto :goto_18

    .line 411
    :catchall_17
    move-exception p0

    .line 413
    :goto_18
    return-object v0
.end method

.method private static lerp(FFF)F
    .registers 3

    .line 339
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 8

    .line 381
    const/4 v0, 0x0

    if-eqz p2, :cond_96

    array-length v1, p2

    if-nez v1, :cond_8

    goto/16 :goto_96

    .line 382
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x200

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 383
    const-string v2, "finalRemoteTargets"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 384
    const/16 v3, 0x20

    if-eqz v2, :cond_48

    .line 385
    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 386
    const-string v4, "getApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 387
    const-string v4, "getUnfilteredApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 388
    const-string v4, "apps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 389
    const-string v4, "unfilteredApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 391
    :cond_48
    const-string v2, "originalView"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 392
    const-string v2, "id"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 393
    if-eqz p1, :cond_77

    .line 394
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 396
    :cond_77
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 397
    array-length p1, p2

    move v1, v0

    :goto_7d
    if-ge v1, p1, :cond_95

    aget-object v2, p2, v1

    .line 398
    if-eqz v2, :cond_92

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8a

    goto :goto_92

    .line 399
    :cond_8a
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_92

    .line 400
    const/4 p0, 0x1

    return p0

    .line 397
    :cond_92
    :goto_92
    add-int/lit8 v1, v1, 0x1

    goto :goto_7d

    .line 403
    :cond_95
    return v0

    .line 381
    :cond_96
    :goto_96
    return v0
.end method

.method public static onAsMatrix(Ljava/lang/Object;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;
    .registers 5

    .line 79
    if-eqz p0, :cond_2b

    if-nez p1, :cond_5

    goto :goto_2b

    .line 81
    :cond_5
    :try_start_5
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;

    .line 82
    if-eqz v0, :cond_28

    iget-object v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->updateInfo:Ljava/lang/Object;

    if-eq v1, p0, :cond_14

    goto :goto_28

    .line 83
    :cond_14
    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    .line 84
    iget v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scale:F

    iget v2, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scale:F

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 85
    iget v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->tx:F

    iget v0, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->ty:F

    invoke-virtual {p0, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_29

    .line 86
    return-object p0

    .line 82
    :cond_28
    :goto_28
    return-object p1

    .line 87
    :catchall_29
    move-exception p0

    .line 88
    return-object p1

    .line 79
    :cond_2b
    :goto_2b
    return-object p1
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 33

    .line 93
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    if-eqz v0, :cond_401

    if-nez v6, :cond_a

    goto/16 :goto_401

    .line 95
    :cond_a
    :try_start_a
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v7

    .line 96
    if-nez v7, :cond_11

    return-void

    .line 98
    :cond_11
    const-string v1, "isMultiTargets"

    const/4 v8, 0x0

    invoke-static {v0, v1, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-void

    .line 99
    :cond_1b
    const-string v1, "isForward"

    const/4 v9, 0x1

    invoke-static {v0, v1, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_25

    return-void

    .line 101
    :cond_25
    const-string v1, "inputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 102
    if-eqz v10, :cond_36

    const-string v1, "isForward"

    invoke-static {v10, v1, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_36

    return-void

    .line 105
    :cond_36
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v1
    :try_end_39
    .catchall {:try_start_a .. :try_end_39} :catchall_3ff

    .line 106
    :try_start_39
    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    .line 107
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_39 .. :try_end_42} :catchall_3fc

    .line 109
    :try_start_42
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v11, v1, Landroid/util/DisplayMetrics;->density:F

    .line 110
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 111
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 112
    const-string v4, "screenSize"

    invoke-static {v0, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 113
    instance-of v5, v4, [I

    const/4 v12, 0x2

    if-eqz v5, :cond_7e

    move-object v5, v4

    check-cast v5, [I

    array-length v13, v5

    if-lt v13, v12, :cond_7e

    aget v13, v5, v8

    if-lez v13, :cond_7e

    aget v13, v5, v9

    if-lez v13, :cond_7e

    .line 114
    aget v1, v5, v8

    .line 115
    aget v3, v5, v9

    goto :goto_90

    .line 116
    :cond_7e
    instance-of v5, v4, Landroid/graphics/Point;

    if-eqz v5, :cond_90

    check-cast v4, Landroid/graphics/Point;

    iget v5, v4, Landroid/graphics/Point;->x:I

    if-lez v5, :cond_90

    iget v5, v4, Landroid/graphics/Point;->y:I

    if-lez v5, :cond_90

    .line 117
    iget v1, v4, Landroid/graphics/Point;->x:I

    .line 118
    iget v3, v4, Landroid/graphics/Point;->y:I

    .line 121
    :cond_90
    :goto_90
    const/high16 v13, 0x40000000    # 2.0f

    const/4 v14, 0x3

    const/high16 v15, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f800000    # 1.0f

    if-nez v2, :cond_22e

    .line 123
    invoke-static {v7}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshState(Landroid/content/Context;)V

    .line 124
    sget-boolean v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v2, :cond_af

    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v2, v2

    if-lez v2, :cond_af

    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 126
    invoke-static {v0, v10, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_af

    move v2, v9

    goto :goto_b0

    :cond_af
    move v2, v8

    .line 127
    :goto_b0
    if-nez v2, :cond_d1

    .line 128
    sget-object v14, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v14
    :try_end_b5
    .catchall {:try_start_42 .. :try_end_b5} :catchall_3ff

    .line 129
    :try_start_b5
    sget-object v15, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    move v11, v1

    new-instance v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v2, 0x0

    move v12, v3

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v1 .. v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;-><init>(ZJFFFFIIIIF)V

    invoke-virtual {v15, v0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    monitor-exit v14

    .line 131
    return-void

    .line 130
    :catchall_ce
    move-exception v0

    monitor-exit v14
    :try_end_d0
    .catchall {:try_start_b5 .. :try_end_d0} :catchall_ce

    :try_start_d0
    throw v0

    .line 134
    :cond_d1
    move v2, v3

    const-string v3, "crop"

    invoke-static {v6, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getRectField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object v3

    .line 135
    const/16 v5, 0xa

    if-eqz v3, :cond_e9

    move/from16 v16, v12

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v12

    if-le v12, v5, :cond_eb

    iget v12, v3, Landroid/graphics/Rect;->left:I

    move/from16 v25, v12

    goto :goto_ed

    :cond_e9
    move/from16 v16, v12

    :cond_eb
    move/from16 v25, v8

    .line 136
    :goto_ed
    if-eqz v3, :cond_fa

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v12

    if-le v12, v5, :cond_fa

    iget v12, v3, Landroid/graphics/Rect;->top:I

    move/from16 v26, v12

    goto :goto_fc

    :cond_fa
    move/from16 v26, v8

    .line 137
    :goto_fc
    if-eqz v3, :cond_109

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v12

    if-le v12, v5, :cond_109

    iget v12, v3, Landroid/graphics/Rect;->right:I

    move/from16 v27, v12

    goto :goto_10b

    :cond_109
    move/from16 v27, v1

    .line 138
    :goto_10b
    if-eqz v3, :cond_118

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v12

    if-le v12, v5, :cond_118

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    move/from16 v28, v3

    goto :goto_11a

    :cond_118
    move/from16 v28, v2

    .line 140
    :goto_11a
    const-string v3, "scale"

    invoke-static {v6, v3, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v3

    .line 141
    const v5, 0x3ca3d70a    # 0.02f

    cmpg-float v5, v3, v5

    if-lez v5, :cond_12f

    cmpl-float v5, v3, v13

    if-lez v5, :cond_12c

    goto :goto_12f

    :cond_12c
    move/from16 v23, v3

    goto :goto_131

    :cond_12f
    :goto_12f
    move/from16 v23, v4

    .line 142
    :goto_131
    const-string v3, "cornerRadius"

    const/high16 v5, 0x41e00000    # 28.0f

    mul-float/2addr v5, v11

    invoke-static {v6, v3, v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v24

    .line 144
    const-string v3, "point"

    invoke-static {v6, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getPointFField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object v3

    .line 146
    if-eqz v3, :cond_159

    .line 147
    iget v12, v3, Landroid/graphics/PointF;->x:F

    add-int v4, v25, v27

    int-to-float v4, v4

    mul-float/2addr v4, v15

    mul-float v4, v4, v23

    add-float/2addr v12, v4

    .line 148
    iget v3, v3, Landroid/graphics/PointF;->y:F

    add-int v4, v26, v28

    int-to-float v4, v4

    mul-float/2addr v4, v15

    mul-float v4, v4, v23

    add-float/2addr v3, v4

    move/from16 v22, v3

    move/from16 v21, v12

    goto :goto_17b

    .line 150
    :cond_159
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->readCurrentRectF(Ljava/lang/Object;)Landroid/graphics/RectF;

    move-result-object v3

    .line 151
    if-eqz v3, :cond_172

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_172

    .line 152
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    .line 153
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    move/from16 v22, v3

    move/from16 v21, v12

    goto :goto_17b

    .line 155
    :cond_172
    int-to-float v3, v1

    mul-float v12, v3, v15

    .line 156
    int-to-float v3, v2

    mul-float/2addr v3, v15

    move/from16 v22, v3

    move/from16 v21, v12

    .line 160
    :goto_17b
    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->computeSpringProgress(Ljava/lang/Object;I)F

    move-result v29

    .line 161
    new-instance v17, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;

    .line 163
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v19

    const/16 v18, 0x1

    invoke-direct/range {v17 .. v29}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;-><init>(ZJFFFFIIIIF)V

    move-object/from16 v12, v17

    .line 170
    sget-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    monitor-enter v3
    :try_end_18f
    .catchall {:try_start_d0 .. :try_end_18f} :catchall_3ff

    .line 171
    :try_start_18f
    sget-object v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sAnimStates:Ljava/util/WeakHashMap;

    invoke-virtual {v4, v0, v12}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    monitor-exit v3
    :try_end_195
    .catchall {:try_start_18f .. :try_end_195} :catchall_22b

    .line 175
    :try_start_195
    invoke-static {v1, v2, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->resolveIslandPill(IIF)[F

    move-result-object v3

    .line 176
    aget v4, v3, v8

    aget v17, v3, v16

    add-float v4, v4, v17

    mul-float/2addr v4, v15

    .line 177
    aget v17, v3, v9

    aget v18, v3, v14

    add-float v17, v17, v18

    mul-float v17, v17, v15

    .line 178
    aget v18, v3, v16

    aget v19, v3, v8

    sub-float v18, v18, v19

    const v19, 0x3f0ccccd    # 0.55f

    move/from16 v20, v13

    mul-float v13, v18, v19

    const/high16 v18, 0x42680000    # 58.0f

    move/from16 v19, v14

    mul-float v14, v11, v18

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v13

    .line 179
    aget v14, v3, v19

    aget v3, v3, v9

    sub-float/2addr v14, v3

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v14, v3

    invoke-static {v14, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 180
    mul-float v5, v13, v15

    sub-float/2addr v4, v5

    .line 181
    mul-float v5, v11, v20

    mul-float v14, v3, v15

    sub-float v14, v17, v14

    invoke-static {v5, v14}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 182
    move v14, v1

    const-string v1, "finalEndRect"

    add-float/2addr v13, v4

    add-float/2addr v3, v5

    move/from16 v17, v5

    move v5, v3

    move/from16 v3, v17

    move/from16 v17, v15

    move v15, v2

    move v2, v4

    move v4, v13

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 183
    if-eqz v10, :cond_227

    .line 184
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    move/from16 v18, v9

    const-string v9, "getEndRect"

    invoke-static {v1, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 185
    if-eqz v1, :cond_229

    .line 186
    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v10, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 187
    instance-of v9, v1, Landroid/graphics/RectF;

    if-eqz v9, :cond_20d

    check-cast v1, Landroid/graphics/RectF;

    .line 188
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_229

    .line 189
    :cond_20d
    instance-of v9, v1, Landroid/graphics/Rect;

    if-eqz v9, :cond_229

    check-cast v1, Landroid/graphics/Rect;

    .line 190
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;->set(IIII)V
    :try_end_226
    .catchall {:try_start_195 .. :try_end_226} :catchall_3ff

    goto :goto_229

    .line 183
    :cond_227
    move/from16 v18, v9

    .line 196
    :cond_229
    :goto_229
    move-object v2, v12

    goto :goto_23b

    .line 172
    :catchall_22b
    move-exception v0

    :try_start_22c
    monitor-exit v3
    :try_end_22d
    .catchall {:try_start_22c .. :try_end_22d} :catchall_22b

    :try_start_22d
    throw v0

    .line 121
    :cond_22e
    move/from16 v18, v9

    move/from16 v16, v12

    move/from16 v20, v13

    move/from16 v19, v14

    move/from16 v17, v15

    move v14, v1

    move v15, v3

    move v13, v4

    .line 196
    :goto_23b
    iget-boolean v1, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->matched:Z

    if-nez v1, :cond_240

    return-void

    .line 198
    :cond_240
    invoke-static {v14, v15, v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->resolveIslandPill(IIF)[F

    move-result-object v1

    .line 199
    aget v3, v1, v16

    aget v4, v1, v8

    sub-float/2addr v3, v4

    .line 200
    aget v4, v1, v19

    aget v5, v1, v18

    sub-float/2addr v4, v5

    .line 201
    aget v5, v1, v8

    aget v8, v1, v16

    add-float/2addr v5, v8

    mul-float v5, v5, v17

    .line 202
    aget v8, v1, v18

    aget v1, v1, v19

    add-float/2addr v8, v1

    mul-float v8, v8, v17

    .line 205
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iget-wide v13, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startMs:J

    sub-long/2addr v9, v13

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    long-to-float v1, v9

    .line 206
    const/high16 v9, 0x43aa0000    # 340.0f

    div-float/2addr v1, v9

    const/4 v9, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v1, v9, v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v1

    .line 207
    invoke-static {v0, v15}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->computeSpringProgress(Ljava/lang/Object;I)F

    move-result v0

    .line 208
    iget v10, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startSpringProg:F

    sub-float/2addr v0, v10

    iget v10, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startSpringProg:F

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v10, v13, v10

    .line 209
    const v12, 0x3e3851ec    # 0.18f

    invoke-static {v12, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    div-float/2addr v0, v10

    .line 208
    invoke-static {v0, v9, v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v0

    .line 210
    const v10, 0x3f47ae14    # 0.78f

    mul-float v14, v1, v10

    const v15, 0x3e6147ae    # 0.22f

    mul-float/2addr v0, v15

    add-float/2addr v14, v0

    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v0

    invoke-static {v14, v1, v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v1

    .line 213
    sub-float v14, v13, v1

    .line 214
    mul-float v15, v14, v14

    mul-float v16, v15, v14

    move/from16 p0, v10

    sub-float v10, v13, v16

    .line 215
    cmpg-float v16, v1, v17

    if-gez v16, :cond_2b1

    .line 216
    mul-float v14, v1, v20

    mul-float/2addr v14, v1

    goto :goto_2b7

    .line 217
    :cond_2b1
    mul-float v16, v14, v20

    mul-float v16, v16, v14

    sub-float v14, v13, v16

    .line 218
    :goto_2b7
    move/from16 v16, v12

    float-to-double v12, v1

    const-wide v19, 0x400921fb54442d18L    # Math.PI

    mul-double v12, v12, v19

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 220
    iget v13, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    sub-float v13, v5, v13

    .line 221
    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const/high16 v19, 0x41f00000    # 30.0f

    mul-float v19, v19, v11

    cmpg-float v13, v13, v19

    if-gez v13, :cond_2db

    const/high16 v13, 0x41600000    # 14.0f

    mul-float/2addr v13, v11

    mul-float/2addr v13, v12

    goto :goto_2dc

    :cond_2db
    move v13, v9

    .line 222
    :goto_2dc
    iget v9, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    invoke-static {v9, v5, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v5

    add-float/2addr v5, v13

    .line 223
    iget v9, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCy:F

    invoke-static {v9, v8, v14}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v8

    const/high16 v9, 0x41d00000    # 26.0f

    mul-float/2addr v11, v9

    mul-float/2addr v11, v12

    sub-float/2addr v8, v11

    .line 226
    iget v9, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropR:I

    iget v10, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropL:I

    sub-int/2addr v9, v10

    int-to-float v9, v9

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 227
    iget v10, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    iget v11, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    sub-int/2addr v10, v11

    int-to-float v10, v10

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 228
    mul-float v11, v3, p0

    div-float/2addr v11, v9

    const v12, 0x3ee66666    # 0.45f

    const v14, 0x3d4ccccd    # 0.05f

    invoke-static {v11, v14, v12}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v11

    .line 229
    sub-float v12, v13, v15

    .line 230
    iget v15, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startScale:F

    invoke-static {v15, v11, v12}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v11

    .line 232
    invoke-static {v13, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float v3, v4, v3

    const v12, 0x3f970a3d    # 1.18f

    mul-float/2addr v3, v12

    const v12, 0x3e8f5c29    # 0.28f

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 233
    mul-float/2addr v3, v9

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 234
    const v12, 0x3dcccccd    # 0.1f

    const v13, 0x3f6147ae    # 0.88f

    invoke-static {v12, v13, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v12

    .line 235
    invoke-static {v10, v3, v12}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v3

    .line 236
    iget v10, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    iget v12, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    add-int/2addr v10, v12

    int-to-float v10, v10

    mul-float v10, v10, v17

    .line 237
    iget v12, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropL:I

    .line 238
    iget v13, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropR:I

    .line 239
    mul-float v15, v3, v17

    sub-float v20, v10, v15

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v20

    .line 240
    add-float/2addr v10, v15

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 241
    add-int/lit8 v15, v20, 0x4

    if-gt v10, v15, :cond_364

    .line 242
    iget v10, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    .line 243
    iget v15, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    move/from16 v30, v15

    move v15, v10

    move/from16 v10, v30

    goto :goto_366

    .line 241
    :cond_364
    move/from16 v15, v20

    .line 246
    :goto_366
    const-string v0, "crop"

    invoke-static {v6, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getRectField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object v0

    .line 247
    if-eqz v0, :cond_371

    .line 248
    invoke-virtual {v0, v12, v15, v13, v10}, Landroid/graphics/Rect;->set(IIII)V

    .line 251
    :cond_371
    add-int/2addr v12, v13

    int-to-float v0, v12

    mul-float v0, v0, v17

    .line 252
    add-int/2addr v15, v10

    int-to-float v10, v15

    mul-float v10, v10, v17

    .line 253
    mul-float/2addr v0, v11

    sub-float/2addr v5, v0

    .line 254
    mul-float/2addr v10, v11

    sub-float/2addr v8, v10

    .line 256
    const-string v0, "point"

    invoke-static {v6, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getPointFField(Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object v0

    .line 257
    if-eqz v0, :cond_388

    .line 258
    invoke-virtual {v0, v5, v8}, Landroid/graphics/PointF;->set(FF)V

    .line 260
    :cond_388
    const-string v0, "scale"

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static {v6, v0, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 261
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    new-instance v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;

    invoke-direct {v10, v6, v11, v5, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;-><init>(Ljava/lang/Object;FFF)V

    invoke-virtual {v0, v10}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 264
    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, v3

    .line 265
    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v3

    const v3, 0x3da3d70a    # 0.08f

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v4, v3

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 266
    iget v3, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCorner:F

    const v4, 0x3f59999a    # 0.85f

    invoke-static {v14, v4, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->smoothstep(FFF)F

    move-result v4

    invoke-static {v3, v0, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->lerp(FFF)F

    move-result v0

    .line 267
    const-string v3, "cornerRadius"

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v6, v3, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 271
    const v0, 0x3f51eb85    # 0.82f

    cmpg-float v3, v1, v0

    if-gez v3, :cond_3d3

    .line 272
    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_3e0

    .line 274
    :cond_3d3
    sub-float v0, v1, v0

    div-float v0, v0, v16

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v4, v13, v0

    const/4 v0, 0x0

    invoke-static {v4, v0, v13}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->clamp(FFF)F

    move-result v4

    .line 276
    :goto_3e0
    const-string v0, "alpha"

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v6, v0, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 279
    iget-boolean v0, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->bounceSent:Z

    if-nez v0, :cond_3fb

    const v0, 0x3f1eb852    # 0.62f

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_3fb

    .line 280
    move/from16 v0, v18

    iput-boolean v0, v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->bounceSent:Z

    .line 281
    invoke-static {v7}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->fireIslandBounce(Landroid/content/Context;)V
    :try_end_3fb
    .catchall {:try_start_22d .. :try_end_3fb} :catchall_3ff

    .line 284
    :cond_3fb
    goto :goto_400

    .line 107
    :catchall_3fc
    move-exception v0

    :try_start_3fd
    monitor-exit v1
    :try_end_3fe
    .catchall {:try_start_3fd .. :try_end_3fe} :catchall_3fc

    :try_start_3fe
    throw v0
    :try_end_3ff
    .catchall {:try_start_3fe .. :try_end_3ff} :catchall_3ff

    .line 283
    :catchall_3ff
    move-exception v0

    .line 285
    :goto_400
    return-void

    .line 93
    :cond_401
    :goto_401
    return-void
.end method

.method private static readCurrentRectF(Ljava/lang/Object;)Landroid/graphics/RectF;
    .registers 4

    .line 320
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "outputData"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 321
    if-nez p0, :cond_a

    return-object v0

    .line 322
    :cond_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCurrentRectF"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 323
    if-nez v1, :cond_17

    return-object v0

    .line 324
    :cond_17
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 325
    instance-of v1, p0, Landroid/graphics/RectF;

    if-eqz v1, :cond_25

    check-cast p0, Landroid/graphics/RectF;
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_26

    move-object v0, p0

    :cond_25
    return-object v0

    .line 326
    :catchall_26
    move-exception p0

    .line 327
    return-object v0
.end method

.method private static refreshState(Landroid/content/Context;)V
    .registers 9

    .line 352
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 354
    nop

    .line 355
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 354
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

    .line 356
    nop

    .line 357
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "unica_dynamicx_exit_pkg"

    .line 356
    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catchall {:try_start_7 .. :try_end_25} :catchall_7c

    .line 358
    const-string v3, ","

    if-eqz v0, :cond_36

    :try_start_29
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_36

    .line 359
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    goto :goto_3a

    .line 361
    :cond_36
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 363
    :goto_3a
    nop

    .line 364
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_island_rect"

    .line 363
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 365
    if-eqz p0, :cond_7b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7b

    .line 366
    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 367
    array-length v0, p0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_7b

    .line 368
    aget-object v0, p0, v1

    .line 369
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aget-object v4, p0, v2

    .line 370
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x2

    aget-object v6, p0, v5

    .line 371
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x3

    aget-object p0, p0, v7

    .line 372
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    new-array v3, v3, [F

    aput v0, v3, v1

    aput v4, v3, v2

    aput v6, v3, v5

    aput p0, v3, v7

    sput-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F
    :try_end_7b
    .catchall {:try_start_29 .. :try_end_7b} :catchall_7c

    .line 377
    :cond_7b
    goto :goto_7d

    .line 376
    :catchall_7c
    move-exception p0

    .line 378
    :goto_7d
    return-void
.end method

.method private static resolveIslandPill(IIF)[F
    .registers 11

    .line 304
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 305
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

    .line 309
    return-object v0

    .line 311
    :cond_35
    const/high16 p1, 0x42fc0000    # 126.0f

    mul-float/2addr p1, p2

    .line 312
    const/high16 v0, 0x42100000    # 36.0f

    mul-float/2addr v0, p2

    .line 313
    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr p2, v6

    .line 314
    int-to-float p0, p0

    sub-float/2addr p0, p1

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr p0, v6

    .line 315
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

    .line 445
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 447
    :cond_5
    :try_start_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 448
    if-eqz p0, :cond_c

    move-object v0, p0

    :cond_c
    return-object v0

    .line 449
    :catchall_d
    move-exception p0

    .line 450
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 517
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 518
    :goto_4
    if-eqz v0, :cond_1e

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_1e

    .line 520
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 521
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 522
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_18
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 523
    return-void

    .line 526
    :catchall_16
    move-exception p0

    .line 527
    return-void

    .line 524
    :catch_18
    move-exception v1

    .line 525
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 528
    goto :goto_4

    .line 530
    :cond_1e
    return-void
.end method

.method private static setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V
    .registers 6

    .line 492
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 493
    instance-of p1, p0, Landroid/graphics/RectF;

    if-eqz p1, :cond_e

    check-cast p0, Landroid/graphics/RectF;

    .line 494
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_27

    .line 495
    :cond_e
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_27

    check-cast p0, Landroid/graphics/Rect;

    .line 496
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 498
    :cond_27
    :goto_27
    return-void
.end method

.method private static smoothstep(FFF)F
    .registers 4

    .line 347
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

    .line 348
    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method
