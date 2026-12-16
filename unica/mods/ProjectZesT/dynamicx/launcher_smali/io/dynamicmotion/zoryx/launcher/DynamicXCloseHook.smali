.class public final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# static fields
.field private static volatile sActivePkgs:[Ljava/lang/String;

.field private static volatile sIslandRect:[F

.field private static volatile sLastBounceMs:J

.field private static volatile sLastCheckMs:J

.field private static volatile sMasterEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 18
    const-wide/16 v0, 0x0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 19
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J

    .line 20
    const/4 v0, 0x1

    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 21
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 22
    const/4 v0, 0x0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 264
    nop

    .line 265
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 267
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 268
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 269
    return-object v1

    .line 272
    :catchall_14
    move-exception p0

    .line 273
    return-object v0

    .line 270
    :catch_16
    move-exception v0

    .line 271
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 274
    goto :goto_1

    .line 276
    :cond_1c
    return-object v0
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 259
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 260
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

    .line 199
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 200
    if-eqz v1, :cond_24

    .line 201
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 202
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_24

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 203
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    return-object p0

    .line 207
    :cond_24
    goto :goto_26

    .line 206
    :catchall_25
    move-exception p0

    .line 209
    :goto_26
    const/4 p0, 0x0

    :try_start_27
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 210
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 211
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_42

    check-cast v0, Landroid/content/Context;
    :try_end_41
    .catchall {:try_start_27 .. :try_end_41} :catchall_43

    return-object v0

    .line 213
    :cond_42
    goto :goto_44

    .line 212
    :catchall_43
    move-exception v0

    .line 214
    :goto_44
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 227
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 228
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 230
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 231
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 232
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 235
    :catchall_18
    move-exception p0

    .line 236
    return-object v1

    .line 233
    :catch_1a
    move-exception v1

    .line 234
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 237
    goto :goto_4

    .line 239
    :cond_20
    return-object v1
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 9

    .line 175
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 176
    const-string v1, "targets"

    invoke-static {p1, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 177
    const-string v1, "targetView"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 178
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_3f

    aget-object v4, p2, v3

    .line 179
    if-eqz v4, :cond_3c

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_28

    goto :goto_3c

    .line 180
    :cond_28
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3a

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3a

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 181
    :cond_3a
    const/4 p0, 0x1

    return p0

    .line 178
    :cond_3c
    :goto_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 184
    :cond_3f
    return v2
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 21

    .line 27
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    const-string v7, "cornerRadius"

    const-string v8, "alpha"

    if-eqz v0, :cond_1f0

    if-nez v6, :cond_e

    goto/16 :goto_1f0

    .line 29
    :cond_e
    :try_start_e
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v9

    .line 30
    if-nez v9, :cond_15

    return-void

    .line 31
    :cond_15
    invoke-static {v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshStateIfNeeded(Landroid/content/Context;)V

    .line 32
    sget-boolean v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v1, :cond_1ed

    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v1, v1

    if-nez v1, :cond_23

    goto/16 :goto_1ed

    .line 34
    :cond_23
    const-string v1, "isMultiTargets"

    const/4 v10, 0x0

    invoke-static {v0, v1, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2d

    return-void

    .line 36
    :cond_2d
    const-string v1, "inputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 37
    if-nez v11, :cond_36

    return-void

    .line 38
    :cond_36
    const-string v1, "isForward"

    const/4 v2, 0x1

    invoke-static {v11, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_40

    return-void

    .line 39
    :cond_40
    const-string v1, "isRecents"

    invoke-static {v11, v1, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_49

    return-void

    .line 41
    :cond_49
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    invoke-static {v0, v11, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_52

    return-void

    .line 43
    :cond_52
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 44
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 45
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 46
    const-string v5, "screenSize"

    invoke-static {v11, v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 47
    instance-of v12, v5, Landroid/graphics/Point;

    if-eqz v12, :cond_8a

    check-cast v5, Landroid/graphics/Point;

    iget v12, v5, Landroid/graphics/Point;->x:I

    if-lez v12, :cond_8a

    iget v12, v5, Landroid/graphics/Point;->y:I

    if-lez v12, :cond_8a

    .line 48
    iget v3, v5, Landroid/graphics/Point;->x:I

    .line 49
    iget v4, v5, Landroid/graphics/Point;->y:I

    move v12, v4

    goto :goto_8b

    .line 53
    :cond_8a
    move v12, v4

    :goto_8b
    sget-object v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 54
    const/high16 v13, 0x3f000000    # 0.5f

    if-eqz v4, :cond_b0

    array-length v5, v4

    const/4 v14, 0x4

    if-ne v5, v14, :cond_b0

    const/4 v5, 0x2

    aget v14, v4, v5

    aget v15, v4, v10

    cmpl-float v14, v14, v15

    if-lez v14, :cond_b0

    const/4 v14, 0x3

    aget v15, v4, v14

    aget v16, v4, v2

    cmpl-float v15, v15, v16

    if-lez v15, :cond_b0

    .line 55
    aget v3, v4, v10

    .line 56
    aget v2, v4, v2

    .line 57
    aget v5, v4, v5

    .line 58
    aget v4, v4, v14

    goto :goto_c3

    .line 60
    :cond_b0
    const/high16 v2, 0x42fc0000    # 126.0f

    mul-float/2addr v2, v1

    .line 61
    const/high16 v4, 0x42100000    # 36.0f

    mul-float/2addr v4, v1

    .line 62
    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v5, v1

    .line 63
    int-to-float v3, v3

    sub-float/2addr v3, v2

    mul-float/2addr v3, v13

    .line 64
    add-float/2addr v2, v3

    .line 65
    add-float/2addr v4, v5

    move/from16 v18, v5

    move v5, v2

    move/from16 v2, v18

    .line 67
    :goto_c3
    sub-float v14, v5, v3

    .line 68
    sub-float v15, v4, v2

    .line 72
    const v16, 0x3f59999a    # 0.85f

    mul-float v14, v14, v16

    const/high16 v16, 0x42a80000    # 84.0f

    move/from16 v17, v13

    mul-float v13, v1, v16

    invoke-static {v14, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    .line 73
    const v14, 0x3fb33333    # 1.4f

    mul-float/2addr v14, v15

    const/high16 v16, 0x42800000    # 64.0f

    mul-float v10, v1, v16

    invoke-static {v14, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 74
    add-float/2addr v3, v5

    mul-float v3, v3, v17

    .line 75
    add-float/2addr v2, v4

    mul-float v2, v2, v17

    .line 76
    mul-float v4, v13, v17

    sub-float/2addr v3, v4

    .line 77
    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v1, v4

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v10

    sub-float/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 78
    add-float v4, v3, v13

    .line 79
    add-float v5, v1, v10

    .line 82
    move v2, v3

    move v3, v1

    const-string v1, "finalEndRect"

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 83
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v10, "getEndRect"

    invoke-static {v1, v10}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 84
    if-eqz v1, :cond_138

    .line 85
    const/4 v10, 0x0

    new-array v13, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v11, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 86
    instance-of v10, v1, Landroid/graphics/RectF;

    if-eqz v10, :cond_11f

    check-cast v1, Landroid/graphics/RectF;

    .line 87
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_138

    .line 88
    :cond_11f
    instance-of v10, v1, Landroid/graphics/Rect;

    if-eqz v10, :cond_138

    check-cast v1, Landroid/graphics/Rect;

    .line 89
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 94
    :cond_138
    :goto_138
    const-string v1, "outputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 95
    if-eqz v0, :cond_1ec

    if-lez v12, :cond_1ec

    .line 96
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCurrentRectF"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 97
    if-eqz v1, :cond_1ec

    .line 98
    const/4 v10, 0x0

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 99
    instance-of v1, v0, Landroid/graphics/RectF;

    if-eqz v1, :cond_1ec

    check-cast v0, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1ec

    .line 100
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    int-to-float v1, v12

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v3, v1, v0

    .line 103
    const v0, 0x3f3851ec    # 0.72f

    cmpl-float v0, v3, v0

    if-ltz v0, :cond_196

    .line 104
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 105
    sget-wide v10, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J

    sub-long v10, v4, v10

    const-wide/16 v12, 0x1f4

    cmp-long v0, v10, v12

    if-lez v0, :cond_196

    .line 106
    sput-wide v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J
    :try_end_18b
    .catchall {:try_start_e .. :try_end_18b} :catchall_1ee

    .line 108
    :try_start_18b
    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v9, "unica_dynamicx_bounce"

    invoke-static {v0, v9, v4, v5}, Landroid/provider/Settings$Secure;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z
    :try_end_194
    .catchall {:try_start_18b .. :try_end_194} :catchall_195

    .line 110
    goto :goto_196

    .line 109
    :catchall_195
    move-exception v0

    .line 115
    :cond_196
    :goto_196
    :try_start_196
    invoke-static {v6, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 116
    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_1be

    .line 118
    const v0, 0x3f666666    # 0.9f

    cmpg-float v4, v3, v0

    if-gez v4, :cond_1a7

    .line 119
    move v0, v1

    goto :goto_1b7

    .line 121
    :cond_1a7
    sub-float v0, v3, v0

    const v4, 0x3dcccccd    # 0.1f

    div-float/2addr v0, v4

    .line 122
    sub-float v0, v1, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 124
    :goto_1b7
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v6, v8, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 128
    :cond_1be
    invoke-static {v6, v7}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 129
    instance-of v2, v0, Ljava/lang/Float;

    if-eqz v2, :cond_1ec

    check-cast v0, Ljava/lang/Float;

    .line 130
    mul-float v15, v15, v17

    .line 131
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v15, v4

    const v4, 0x3f866666    # 1.05f

    mul-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v15, v1

    add-float/2addr v2, v15

    .line 132
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_1ec

    .line 133
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v6, v7, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1ec
    .catchall {:try_start_196 .. :try_end_1ec} :catchall_1ee

    .line 140
    :cond_1ec
    goto :goto_1ef

    .line 32
    :cond_1ed
    :goto_1ed
    return-void

    .line 139
    :catchall_1ee
    move-exception v0

    .line 141
    :goto_1ef
    return-void

    .line 27
    :cond_1f0
    :goto_1f0
    return-void
.end method

.method private static refreshStateIfNeeded(Landroid/content/Context;)V
    .registers 9

    .line 144
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 145
    sget-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 146
    :cond_f
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 148
    nop

    .line 149
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 148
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

    .line 150
    nop

    .line 151
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "unica_dynamicx_exit_pkg"

    .line 150
    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_87

    .line 152
    const-string v3, ","

    if-eqz v0, :cond_41

    :try_start_34
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    .line 153
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    goto :goto_45

    .line 155
    :cond_41
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 157
    :goto_45
    nop

    .line 158
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_island_rect"

    .line 157
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 159
    if-eqz p0, :cond_86

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_86

    .line 160
    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 161
    array-length v0, p0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_86

    .line 162
    aget-object v0, p0, v1

    .line 163
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aget-object v4, p0, v2

    .line 164
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x2

    aget-object v6, p0, v5

    .line 165
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x3

    aget-object p0, p0, v7

    .line 166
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

    .line 171
    :cond_86
    goto :goto_88

    .line 170
    :catchall_87
    move-exception p0

    .line 172
    :goto_88
    return-void
.end method

.method private static safeToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 188
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 190
    :cond_5
    :try_start_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 191
    if-eqz p0, :cond_c

    move-object v0, p0

    :cond_c
    return-object v0

    .line 192
    :catchall_d
    move-exception p0

    .line 193
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 243
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 244
    :goto_4
    if-eqz v0, :cond_1e

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_1e

    .line 246
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 247
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 248
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_18
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 249
    return-void

    .line 252
    :catchall_16
    move-exception p0

    .line 253
    return-void

    .line 250
    :catch_18
    move-exception v1

    .line 251
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 254
    goto :goto_4

    .line 256
    :cond_1e
    return-void
.end method

.method private static setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V
    .registers 6

    .line 218
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 219
    instance-of p1, p0, Landroid/graphics/RectF;

    if-eqz p1, :cond_e

    check-cast p0, Landroid/graphics/RectF;

    .line 220
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_27

    .line 221
    :cond_e
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_27

    check-cast p0, Landroid/graphics/Rect;

    .line 222
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 224
    :cond_27
    :goto_27
    return-void
.end method
