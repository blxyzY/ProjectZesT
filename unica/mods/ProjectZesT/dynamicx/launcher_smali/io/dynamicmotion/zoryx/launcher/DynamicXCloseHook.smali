.class public final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;
    }
.end annotation


# static fields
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

.field private static volatile sIslandRect:[F

.field private static volatile sLastBounceMs:J

.field private static volatile sLastCheckMs:J

.field private static volatile sMasterEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    const-wide/16 v0, 0x0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 20
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J

    .line 21
    const/4 v0, 0x1

    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 22
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 23
    const/4 v0, 0x0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 42
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 5

    .line 293
    if-nez p1, :cond_3

    return-void

    .line 294
    :cond_3
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 295
    const-string v0, "taskInfo"

    invoke-static {p1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 296
    if-eqz v0, :cond_5c

    .line 297
    const-string v2, "topActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 298
    const-string v2, "baseActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 299
    const-string v2, "realActivity"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 300
    const-string v2, "baseIntent"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 302
    :cond_5c
    const-string v0, "componentName"

    invoke-static {p1, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 303
    if-eqz p1, :cond_6f

    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 304
    :cond_6f
    return-void
.end method

.method private static appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 5

    .line 279
    if-nez p1, :cond_3

    return-void

    .line 281
    :cond_3
    :try_start_3
    instance-of v0, p1, [Ljava/lang/Object;

    if-eqz v0, :cond_15

    check-cast p1, [Ljava/lang/Object;

    .line 282
    array-length v0, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_30

    aget-object v2, p1, v1

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 283
    :cond_15
    instance-of v0, p1, Ljava/lang/Iterable;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Iterable;

    .line 284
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

    .line 286
    :cond_2d
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendSingleTarget(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_31

    .line 289
    :cond_30
    goto :goto_32

    .line 288
    :catchall_31
    move-exception p0

    .line 290
    :goto_32
    return-void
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

    .line 385
    nop

    .line 386
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 388
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 389
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 390
    return-object v1

    .line 393
    :catchall_14
    move-exception p0

    .line 394
    return-object v0

    .line 391
    :catch_16
    move-exception v0

    .line 392
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 395
    goto :goto_1

    .line 397
    :cond_1c
    return-object v0
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 380
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 381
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

    .line 317
    const-string v0, "context"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 318
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_d

    check-cast v0, Landroid/content/Context;

    return-object v0

    .line 320
    :cond_d
    const/4 v0, 0x0

    :try_start_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 321
    if-eqz v1, :cond_31

    .line 322
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 323
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_31

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 324
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_e .. :try_end_30} :catchall_32

    return-object p0

    .line 328
    :cond_31
    goto :goto_33

    .line 327
    :catchall_32
    move-exception p0

    .line 330
    :goto_33
    const/4 p0, 0x0

    :try_start_34
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 331
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 332
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_4f

    check-cast v0, Landroid/content/Context;
    :try_end_4e
    .catchall {:try_start_34 .. :try_end_4e} :catchall_50

    return-object v0

    .line 334
    :cond_4f
    goto :goto_51

    .line 333
    :catchall_50
    move-exception v0

    .line 335
    :goto_51
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 348
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 349
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 351
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 352
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 353
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 356
    :catchall_18
    move-exception p0

    .line 357
    return-object v1

    .line 354
    :catch_1a
    move-exception v1

    .line 355
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 358
    goto :goto_4

    .line 360
    :cond_20
    return-object v1
.end method

.method private static invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 269
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 271
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 272
    if-eqz p1, :cond_16

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_17

    return-object p0

    .line 274
    :cond_16
    goto :goto_18

    .line 273
    :catchall_17
    move-exception p0

    .line 275
    :goto_18
    return-object v0
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 8

    .line 242
    const/4 v0, 0x0

    if-eqz p2, :cond_96

    array-length v1, p2

    if-nez v1, :cond_8

    goto/16 :goto_96

    .line 243
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x200

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 245
    const-string v2, "finalRemoteTargets"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 246
    const/16 v3, 0x20

    if-eqz v2, :cond_48

    .line 247
    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 248
    const-string v4, "getApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 249
    const-string v4, "getUnfilteredApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 250
    const-string v4, "apps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 251
    const-string v4, "unfilteredApps"

    invoke-static {v2, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->appendTargetsInfo(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 253
    :cond_48
    const-string v2, "originalView"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 254
    const-string v2, "id"

    invoke-static {p0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 255
    if-eqz p1, :cond_77

    .line 256
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    :cond_77
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 259
    array-length p1, p2

    move v1, v0

    :goto_7d
    if-ge v1, p1, :cond_95

    aget-object v2, p2, v1

    .line 260
    if-eqz v2, :cond_92

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8a

    goto :goto_92

    .line 261
    :cond_8a
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_92

    .line 262
    const/4 p0, 0x1

    return p0

    .line 259
    :cond_92
    :goto_92
    add-int/lit8 v1, v1, 0x1

    goto :goto_7d

    .line 265
    :cond_95
    return v0

    .line 242
    :cond_96
    :goto_96
    return v0
.end method

.method public static onAsMatrix(Ljava/lang/Object;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;
    .registers 14

    .line 45
    if-eqz p0, :cond_8e

    if-nez p1, :cond_6

    goto/16 :goto_8e

    .line 47
    :cond_6
    :try_start_6
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;

    .line 48
    if-eqz v0, :cond_8b

    iget-object v1, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->updateInfo:Ljava/lang/Object;

    if-eq v1, p0, :cond_15

    goto :goto_8b

    .line 49
    :cond_15
    sget-object p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 50
    iget p0, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->screenW:I

    if-lez p0, :cond_8a

    iget p0, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->screenH:I

    if-gtz p0, :cond_23

    goto :goto_8a

    .line 53
    :cond_23
    iget p0, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->progress:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v2, 0x0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 54
    mul-float v3, p0, p0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr p0, v4

    const/high16 v4, 0x40400000    # 3.0f

    sub-float/2addr v4, p0

    mul-float/2addr v3, v4

    .line 55
    const/16 p0, 0x9

    new-array p0, p0, [F

    .line 56
    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 57
    const/4 v4, 0x0

    aget v4, p0, v4

    .line 58
    const/4 v5, 0x4

    aget v5, p0, v5

    .line 59
    const/4 v6, 0x2

    aget v6, p0, v6

    .line 60
    const/4 v7, 0x5

    aget p0, p0, v7

    .line 62
    iget v7, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetW:F

    iget v8, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->screenW:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 63
    iget v8, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetH:F

    iget v9, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->screenH:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    .line 64
    iget v9, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetCx:F

    iget v10, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetW:F

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    .line 65
    iget v10, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetCy:F

    iget v0, v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetH:F

    mul-float/2addr v0, v11

    sub-float/2addr v10, v0

    .line 68
    const v0, 0x3f970a3d    # 1.18f

    mul-float/2addr v3, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 69
    sub-float/2addr v7, v4

    mul-float/2addr v7, v0

    add-float/2addr v4, v7

    .line 70
    sub-float/2addr v8, v5

    mul-float/2addr v8, v0

    add-float/2addr v5, v8

    .line 71
    sub-float/2addr v9, v6

    mul-float/2addr v9, v0

    add-float/2addr v6, v9

    .line 72
    sub-float/2addr v10, p0

    mul-float/2addr v10, v0

    add-float/2addr p0, v10

    .line 74
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0, p1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 75
    invoke-virtual {v0, v4, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 76
    invoke-virtual {v0, v6, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    :try_end_89
    .catchall {:try_start_6 .. :try_end_89} :catchall_8c

    .line 77
    return-object v0

    .line 50
    :cond_8a
    :goto_8a
    return-object p1

    .line 48
    :cond_8b
    :goto_8b
    return-object p1

    .line 78
    :catchall_8c
    move-exception p0

    .line 79
    return-object p1

    .line 45
    :cond_8e
    :goto_8e
    return-object p1
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 22

    .line 86
    move-object/from16 v0, p0

    const-string v9, "cornerRadius"

    const-string v10, "alpha"

    const-string v1, "isForward"

    if-eqz v0, :cond_23e

    if-nez p1, :cond_e

    goto/16 :goto_23e

    .line 90
    :cond_e
    :try_start_e
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v11

    .line 91
    if-nez v11, :cond_15

    return-void

    .line 92
    :cond_15
    invoke-static {v11}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshStateIfNeeded(Landroid/content/Context;)V

    .line 93
    sget-boolean v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v2, :cond_23b

    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v2, v2

    if-nez v2, :cond_23

    goto/16 :goto_23b

    .line 95
    :cond_23
    const-string v2, "isMultiTargets"

    const/4 v6, 0x0

    invoke-static {v0, v2, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2d

    return-void

    .line 96
    :cond_2d
    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_35

    return-void

    .line 98
    :cond_35
    const-string v3, "inputData"

    invoke-static {v0, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 99
    if-eqz v7, :cond_44

    invoke-static {v7, v1, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_44

    return-void

    .line 101
    :cond_44
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    invoke-static {v0, v7, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4d

    return-void

    .line 103
    :cond_4d
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 104
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 105
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 106
    const-string v5, "screenSize"

    invoke-static {v0, v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 107
    instance-of v8, v5, [I

    const/4 v12, 0x2

    if-eqz v8, :cond_8b

    move-object v8, v5

    check-cast v8, [I

    array-length v13, v8

    if-lt v13, v12, :cond_8b

    aget v13, v8, v6

    if-lez v13, :cond_8b

    aget v13, v8, v2

    if-lez v13, :cond_8b

    .line 108
    aget v3, v8, v6

    .line 109
    aget v4, v8, v2

    move v8, v3

    move v13, v4

    goto :goto_a2

    .line 110
    :cond_8b
    instance-of v8, v5, Landroid/graphics/Point;

    if-eqz v8, :cond_a0

    check-cast v5, Landroid/graphics/Point;

    iget v8, v5, Landroid/graphics/Point;->x:I

    if-lez v8, :cond_a0

    iget v8, v5, Landroid/graphics/Point;->y:I

    if-lez v8, :cond_a0

    .line 111
    iget v3, v5, Landroid/graphics/Point;->x:I

    .line 112
    iget v4, v5, Landroid/graphics/Point;->y:I

    move v8, v3

    move v13, v4

    goto :goto_a2

    .line 116
    :cond_a0
    move v8, v3

    move v13, v4

    :goto_a2
    sget-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 117
    const/4 v14, 0x0

    const/high16 v15, 0x3f000000    # 0.5f

    if-eqz v3, :cond_e1

    array-length v4, v3

    const/4 v5, 0x4

    if-ne v4, v5, :cond_e1

    aget v4, v3, v12

    aget v5, v3, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_e1

    const/4 v4, 0x3

    aget v5, v3, v4

    aget v16, v3, v2

    cmpl-float v5, v5, v16

    if-lez v5, :cond_e1

    aget v5, v3, v6

    cmpl-float v5, v5, v14

    if-ltz v5, :cond_e1

    aget v5, v3, v12

    move/from16 v16, v2

    int-to-float v2, v8

    cmpg-float v2, v5, v2

    if-gtz v2, :cond_e1

    aget v2, v3, v4

    int-to-float v5, v13

    const/high16 v17, 0x3e800000    # 0.25f

    mul-float v5, v5, v17

    cmpg-float v2, v2, v5

    if-gez v2, :cond_e1

    .line 121
    aget v2, v3, v6

    .line 122
    aget v5, v3, v16

    .line 123
    aget v12, v3, v12

    .line 124
    aget v3, v3, v4

    goto :goto_f2

    .line 126
    :cond_e1
    const/high16 v2, 0x42fc0000    # 126.0f

    mul-float/2addr v2, v1

    .line 127
    const/high16 v3, 0x42100000    # 36.0f

    mul-float/2addr v3, v1

    .line 128
    const/high16 v4, 0x41200000    # 10.0f

    mul-float v5, v1, v4

    .line 129
    int-to-float v4, v8

    sub-float/2addr v4, v2

    mul-float/2addr v4, v15

    .line 130
    add-float v12, v4, v2

    .line 131
    add-float/2addr v3, v5

    move v2, v4

    .line 133
    :goto_f2
    sub-float v4, v12, v2

    .line 134
    sub-float v16, v3, v5

    .line 138
    const v17, 0x3ef5c28f    # 0.48f

    mul-float v4, v4, v17

    const/high16 v17, 0x42500000    # 52.0f

    move/from16 v18, v15

    mul-float v15, v1, v17

    invoke-static {v4, v15}, Ljava/lang/Math;->min(FF)F

    move-result v15

    .line 139
    const v4, 0x3f47ae14    # 0.78f

    mul-float v4, v4, v16

    const/high16 v17, 0x41d00000    # 26.0f

    mul-float v14, v1, v17

    invoke-static {v4, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 140
    add-float/2addr v2, v12

    mul-float v12, v2, v18

    .line 141
    add-float/2addr v5, v3

    mul-float v17, v5, v18

    .line 142
    mul-float v2, v15, v18

    sub-float v2, v12, v2

    .line 143
    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v1, v3

    mul-float v3, v14, v18

    sub-float v3, v17, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 144
    add-float v4, v2, v15

    .line 145
    add-float v5, v3, v14

    .line 148
    const-string v1, "finalEndRect"

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 149
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v6, "getEndRect"

    invoke-static {v1, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 150
    if-eqz v1, :cond_169

    .line 151
    move/from16 v19, v8

    const/4 v6, 0x0

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 152
    instance-of v6, v1, Landroid/graphics/RectF;

    if-eqz v6, :cond_14f

    check-cast v1, Landroid/graphics/RectF;

    .line 153
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_16b

    .line 154
    :cond_14f
    instance-of v6, v1, Landroid/graphics/Rect;

    if-eqz v6, :cond_16b

    check-cast v1, Landroid/graphics/Rect;

    .line 155
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_16b

    .line 150
    :cond_169
    move/from16 v19, v8

    .line 160
    :cond_16b
    :goto_16b
    const-string v1, "outputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 161
    if-eqz v0, :cond_23a

    if-lez v13, :cond_23a

    .line 162
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCurrentRectF"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 163
    if-eqz v1, :cond_23a

    .line 164
    const/4 v6, 0x0

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 165
    instance-of v1, v0, Landroid/graphics/RectF;

    if-eqz v1, :cond_23a

    check-cast v0, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23a

    .line 166
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    int-to-float v1, v13

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v6, v1, v0

    .line 167
    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActiveFrame:Ljava/lang/ThreadLocal;

    move-object v2, v0

    new-instance v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;

    move v8, v13

    move v5, v14

    move v4, v15

    move/from16 v3, v17

    move/from16 v7, v19

    move-object v13, v2

    move v2, v12

    move v12, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;-><init>(Ljava/lang/Object;FFFFFII)V

    invoke-virtual {v13, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 170
    const v0, 0x3f3851ec    # 0.72f

    cmpl-float v0, v6, v0

    if-ltz v0, :cond_1e0

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 172
    sget-wide v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J

    sub-long v4, v2, v4

    const-wide/16 v7, 0x1f4

    cmp-long v0, v4, v7

    if-lez v0, :cond_1e0

    .line 173
    sput-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J
    :try_end_1d5
    .catchall {:try_start_e .. :try_end_1d5} :catchall_23c

    .line 175
    :try_start_1d5
    invoke-virtual {v11}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "unica_dynamicx_bounce"

    invoke-static {v0, v4, v2, v3}, Landroid/provider/Settings$Secure;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z
    :try_end_1de
    .catchall {:try_start_1d5 .. :try_end_1de} :catchall_1df

    .line 177
    goto :goto_1e0

    .line 176
    :catchall_1df
    move-exception v0

    .line 182
    :cond_1e0
    :goto_1e0
    :try_start_1e0
    invoke-static {v1, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 183
    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_209

    .line 185
    const v0, 0x3f666666    # 0.9f

    cmpg-float v2, v6, v0

    if-gez v2, :cond_1f1

    .line 186
    move v0, v12

    goto :goto_202

    .line 188
    :cond_1f1
    sub-float v0, v6, v0

    const v2, 0x3dcccccd    # 0.1f

    div-float/2addr v0, v2

    .line 189
    sub-float v0, v12, v0

    invoke-static {v12, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 191
    :goto_202
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v1, v10, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 195
    :cond_209
    invoke-static {v1, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 196
    instance-of v2, v0, Ljava/lang/Float;

    if-eqz v2, :cond_23a

    check-cast v0, Ljava/lang/Float;

    .line 197
    mul-float v16, v16, v18

    .line 198
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    sub-float v16, v16, v3

    const v3, 0x3f866666    # 1.05f

    mul-float/2addr v6, v3

    invoke-static {v12, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v16, v16, v3

    add-float v2, v2, v16

    .line 199
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_23a

    .line 200
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v1, v9, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_23a
    .catchall {:try_start_1e0 .. :try_end_23a} :catchall_23c

    .line 207
    :cond_23a
    goto :goto_23d

    .line 93
    :cond_23b
    :goto_23b
    return-void

    .line 206
    :catchall_23c
    move-exception v0

    .line 208
    :goto_23d
    return-void

    .line 86
    :cond_23e
    :goto_23e
    return-void
.end method

.method private static refreshStateIfNeeded(Landroid/content/Context;)V
    .registers 9

    .line 211
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 212
    sget-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 213
    :cond_f
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 215
    nop

    .line 216
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 215
    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    move v0, v2

    goto :goto_23

    :cond_22
    move v0, v1

    :goto_23
    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 217
    nop

    .line 218
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "unica_dynamicx_exit_pkg"

    .line 217
    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_87

    .line 219
    const-string v3, ","

    if-eqz v0, :cond_41

    :try_start_34
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    .line 220
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    goto :goto_45

    .line 222
    :cond_41
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 224
    :goto_45
    nop

    .line 225
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_island_rect"

    .line 224
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 226
    if-eqz p0, :cond_86

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_86

    .line 227
    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 228
    array-length v0, p0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_86

    .line 229
    aget-object v0, p0, v1

    .line 230
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aget-object v4, p0, v2

    .line 231
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x2

    aget-object v6, p0, v5

    .line 232
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x3

    aget-object p0, p0, v7

    .line 233
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    new-array v3, v3, [F

    aput v0, v3, v1

    aput v4, v3, v2

    aput v6, v3, v5

    aput p0, v3, v7

    sput-object v3, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F
    :try_end_86
    .catchall {:try_start_34 .. :try_end_86} :catchall_87

    .line 238
    :cond_86
    goto :goto_88

    .line 237
    :catchall_87
    move-exception p0

    .line 239
    :goto_88
    return-void
.end method

.method private static safeToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 307
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 309
    :cond_5
    :try_start_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 310
    if-eqz p0, :cond_c

    move-object v0, p0

    :cond_c
    return-object v0

    .line 311
    :catchall_d
    move-exception p0

    .line 312
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 364
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 365
    :goto_4
    if-eqz v0, :cond_1e

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_1e

    .line 367
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 368
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 369
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_18
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 370
    return-void

    .line 373
    :catchall_16
    move-exception p0

    .line 374
    return-void

    .line 371
    :catch_18
    move-exception v1

    .line 372
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 375
    goto :goto_4

    .line 377
    :cond_1e
    return-void
.end method

.method private static setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V
    .registers 6

    .line 339
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 340
    instance-of p1, p0, Landroid/graphics/RectF;

    if-eqz p1, :cond_e

    check-cast p0, Landroid/graphics/RectF;

    .line 341
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_27

    .line 342
    :cond_e
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_27

    check-cast p0, Landroid/graphics/Rect;

    .line 343
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 345
    :cond_27
    :goto_27
    return-void
.end method
