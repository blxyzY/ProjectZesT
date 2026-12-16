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

    .line 273
    nop

    .line 274
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 276
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 277
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 278
    return-object v1

    .line 281
    :catchall_14
    move-exception p0

    .line 282
    return-object v0

    .line 279
    :catch_16
    move-exception v0

    .line 280
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 283
    goto :goto_1

    .line 285
    :cond_1c
    return-object v0
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 268
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 269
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

    .line 208
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 209
    if-eqz v1, :cond_24

    .line 210
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 211
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_24

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 212
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    return-object p0

    .line 216
    :cond_24
    goto :goto_26

    .line 215
    :catchall_25
    move-exception p0

    .line 218
    :goto_26
    const/4 p0, 0x0

    :try_start_27
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 219
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 220
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_42

    check-cast v0, Landroid/content/Context;
    :try_end_41
    .catchall {:try_start_27 .. :try_end_41} :catchall_43

    return-object v0

    .line 222
    :cond_42
    goto :goto_44

    .line 221
    :catchall_43
    move-exception v0

    .line 223
    :goto_44
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 236
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 237
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 239
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 240
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 241
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 244
    :catchall_18
    move-exception p0

    .line 245
    return-object v1

    .line 242
    :catch_1a
    move-exception v1

    .line 243
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 246
    goto :goto_4

    .line 248
    :cond_20
    return-object v1
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 9

    .line 184
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 185
    const-string v1, "targets"

    invoke-static {p1, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 186
    const-string v1, "targetView"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 187
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_3f

    aget-object v4, p2, v3

    .line 188
    if-eqz v4, :cond_3c

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_28

    goto :goto_3c

    .line 189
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

    .line 190
    :cond_3a
    const/4 p0, 0x1

    return p0

    .line 187
    :cond_3c
    :goto_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 193
    :cond_3f
    return v2
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 20

    .line 27
    move-object/from16 v0, p0

    const-string v7, "cornerRadius"

    const-string v8, "alpha"

    if-eqz v0, :cond_229

    if-nez p1, :cond_c

    goto/16 :goto_229

    .line 29
    :cond_c
    :try_start_c
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v9

    .line 30
    if-nez v9, :cond_13

    return-void

    .line 31
    :cond_13
    invoke-static {v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshStateIfNeeded(Landroid/content/Context;)V

    .line 32
    sget-boolean v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v1, :cond_226

    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v1, v1

    if-nez v1, :cond_21

    goto/16 :goto_226

    .line 34
    :cond_21
    const-string v1, "isMultiTargets"

    const/4 v6, 0x0

    invoke-static {v0, v1, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2b

    return-void

    .line 36
    :cond_2b
    const-string v1, "inputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 37
    if-nez v10, :cond_34

    return-void

    .line 38
    :cond_34
    const-string v1, "isForward"

    const/4 v2, 0x1

    invoke-static {v10, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3e

    return-void

    .line 39
    :cond_3e
    const-string v1, "isRecents"

    invoke-static {v10, v1, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_47

    return-void

    .line 41
    :cond_47
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    invoke-static {v0, v10, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_50

    return-void

    .line 43
    :cond_50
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

    invoke-static {v10, v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 47
    instance-of v11, v5, Landroid/graphics/Point;

    if-eqz v11, :cond_88

    check-cast v5, Landroid/graphics/Point;

    iget v11, v5, Landroid/graphics/Point;->x:I

    if-lez v11, :cond_88

    iget v11, v5, Landroid/graphics/Point;->y:I

    if-lez v11, :cond_88

    .line 48
    iget v3, v5, Landroid/graphics/Point;->x:I

    .line 49
    iget v4, v5, Landroid/graphics/Point;->y:I

    move v11, v4

    goto :goto_89

    .line 53
    :cond_88
    move v11, v4

    :goto_89
    sget-object v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 54
    const/high16 v12, 0x3f000000    # 0.5f

    if-eqz v4, :cond_b2

    array-length v5, v4

    const/4 v13, 0x4

    if-ne v5, v13, :cond_b2

    const/4 v5, 0x2

    aget v13, v4, v5

    aget v14, v4, v6

    cmpl-float v13, v13, v14

    if-lez v13, :cond_b2

    const/4 v13, 0x3

    aget v14, v4, v13

    aget v15, v4, v2

    cmpl-float v14, v14, v15

    if-lez v14, :cond_b2

    .line 55
    aget v1, v4, v6

    .line 56
    aget v2, v4, v2

    .line 57
    aget v3, v4, v5

    .line 58
    aget v4, v4, v13

    move v5, v4

    move v4, v3

    move v3, v2

    move v2, v1

    goto :goto_c4

    .line 60
    :cond_b2
    const/high16 v2, 0x42fc0000    # 126.0f

    mul-float/2addr v2, v1

    .line 61
    const/high16 v4, 0x42100000    # 36.0f

    mul-float/2addr v4, v1

    .line 62
    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v1, v5

    .line 63
    int-to-float v3, v3

    sub-float/2addr v3, v2

    mul-float/2addr v3, v12

    .line 64
    add-float/2addr v2, v3

    .line 65
    add-float/2addr v4, v1

    move v5, v4

    move v4, v2

    move v2, v3

    move v3, v1

    .line 67
    :goto_c4
    sub-float v13, v4, v2

    .line 68
    sub-float v14, v5, v3

    .line 71
    const-string v1, "finalEndRect"

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 72
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v15, "getEndRect"

    invoke-static {v1, v15}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 73
    if-eqz v1, :cond_10a

    .line 74
    new-array v15, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v10, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 75
    instance-of v10, v1, Landroid/graphics/RectF;

    if-eqz v10, :cond_eb

    check-cast v1, Landroid/graphics/RectF;

    .line 76
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    move/from16 v16, v12

    goto :goto_10c

    .line 77
    :cond_eb
    instance-of v10, v1, Landroid/graphics/Rect;

    if-eqz v10, :cond_107

    check-cast v1, Landroid/graphics/Rect;

    .line 78
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v15

    move/from16 v16, v12

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v1, v10, v15, v12, v6}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_10c

    .line 77
    :cond_107
    move/from16 v16, v12

    goto :goto_10c

    .line 73
    :cond_10a
    move/from16 v16, v12

    .line 84
    :goto_10c
    const-string v1, "outputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 85
    if-eqz v0, :cond_225

    if-lez v11, :cond_225

    .line 86
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v6, "getCurrentRectF"

    invoke-static {v1, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 87
    if-eqz v1, :cond_225

    .line 88
    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 89
    instance-of v1, v0, Landroid/graphics/RectF;

    if-eqz v1, :cond_225

    check-cast v0, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_225

    .line 90
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    int-to-float v6, v11

    div-float/2addr v1, v6

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v11, 0x0

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v12, v10, v1

    .line 93
    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move v15, v12

    float-to-double v11, v1

    move v6, v2

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    invoke-static {v11, v12, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 94
    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v11, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v11

    mul-float/2addr v6, v1

    add-float/2addr v2, v6

    .line 95
    iget v6, v0, Landroid/graphics/RectF;->top:F

    iget v11, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v11

    mul-float/2addr v3, v1

    add-float/2addr v6, v3

    .line 96
    iget v3, v0, Landroid/graphics/RectF;->right:F

    iget v11, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v11

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    .line 97
    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    iget v11, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v11

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    .line 98
    sub-float v1, v3, v2

    cmpg-float v1, v1, v13

    if-gez v1, :cond_188

    .line 99
    add-float/2addr v2, v3

    mul-float v2, v2, v16

    .line 100
    mul-float v13, v13, v16

    sub-float v1, v2, v13

    .line 101
    add-float v3, v2, v13

    move v5, v3

    move v3, v1

    goto :goto_18a

    .line 98
    :cond_188
    move v5, v3

    move v3, v2

    .line 103
    :goto_18a
    sub-float v1, v4, v6

    cmpg-float v1, v1, v14

    if-gez v1, :cond_19c

    .line 104
    add-float/2addr v6, v4

    mul-float v6, v6, v16

    .line 105
    mul-float v12, v14, v16

    sub-float v1, v6, v12

    .line 106
    add-float v4, v6, v12

    move v6, v4

    move v4, v1

    goto :goto_1a1

    .line 103
    :cond_19c
    move/from16 v17, v6

    move v6, v4

    move/from16 v4, v17

    .line 108
    :goto_1a1
    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 109
    const-string v2, "currentRectF"

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 112
    const v0, 0x3f47ae14    # 0.78f

    cmpl-float v0, v15, v0

    if-ltz v0, :cond_1cd

    .line 113
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 114
    sget-wide v4, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J

    sub-long v4, v2, v4

    const-wide/16 v11, 0x1f4

    cmp-long v0, v4, v11

    if-lez v0, :cond_1cd

    .line 115
    sput-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastBounceMs:J
    :try_end_1c2
    .catchall {:try_start_c .. :try_end_1c2} :catchall_227

    .line 117
    :try_start_1c2
    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "unica_dynamicx_bounce"

    invoke-static {v0, v4, v2, v3}, Landroid/provider/Settings$Secure;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z
    :try_end_1cb
    .catchall {:try_start_1c2 .. :try_end_1cb} :catchall_1cc

    .line 119
    goto :goto_1cd

    .line 118
    :catchall_1cc
    move-exception v0

    .line 124
    :cond_1cd
    :goto_1cd
    :try_start_1cd
    invoke-static {v1, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 125
    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_1f6

    .line 127
    const v0, 0x3f75c28f    # 0.96f

    cmpg-float v2, v15, v0

    if-gez v2, :cond_1de

    .line 128
    move v0, v10

    goto :goto_1ef

    .line 130
    :cond_1de
    sub-float v12, v15, v0

    const v0, 0x3d23d70a    # 0.04f

    div-float/2addr v12, v0

    .line 131
    sub-float v0, v10, v12

    invoke-static {v10, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 133
    :goto_1ef
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v1, v8, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 137
    :cond_1f6
    invoke-static {v1, v7}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 138
    instance-of v2, v0, Ljava/lang/Float;

    if-eqz v2, :cond_225

    check-cast v0, Ljava/lang/Float;

    .line 139
    mul-float v14, v14, v16

    .line 140
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    sub-float/2addr v14, v3

    const v3, 0x3f8ccccd    # 1.1f

    mul-float v12, v15, v3

    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v14, v3

    add-float/2addr v2, v14

    .line 141
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_225

    .line 142
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v1, v7, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_225
    .catchall {:try_start_1cd .. :try_end_225} :catchall_227

    .line 149
    :cond_225
    goto :goto_228

    .line 32
    :cond_226
    :goto_226
    return-void

    .line 148
    :catchall_227
    move-exception v0

    .line 150
    :goto_228
    return-void

    .line 27
    :cond_229
    :goto_229
    return-void
.end method

.method private static refreshStateIfNeeded(Landroid/content/Context;)V
    .registers 9

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 154
    sget-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 155
    :cond_f
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 157
    nop

    .line 158
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 157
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

    .line 159
    nop

    .line 160
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "unica_dynamicx_exit_pkg"

    .line 159
    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_87

    .line 161
    const-string v3, ","

    if-eqz v0, :cond_41

    :try_start_34
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    .line 162
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    goto :goto_45

    .line 164
    :cond_41
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 166
    :goto_45
    nop

    .line 167
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_island_rect"

    .line 166
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 168
    if-eqz p0, :cond_86

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_86

    .line 169
    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 170
    array-length v0, p0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_86

    .line 171
    aget-object v0, p0, v1

    .line 172
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aget-object v4, p0, v2

    .line 173
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x2

    aget-object v6, p0, v5

    .line 174
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x3

    aget-object p0, p0, v7

    .line 175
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

    .line 180
    :cond_86
    goto :goto_88

    .line 179
    :catchall_87
    move-exception p0

    .line 181
    :goto_88
    return-void
.end method

.method private static safeToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 197
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 199
    :cond_5
    :try_start_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 200
    if-eqz p0, :cond_c

    move-object v0, p0

    :cond_c
    return-object v0

    .line 201
    :catchall_d
    move-exception p0

    .line 202
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 252
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 253
    :goto_4
    if-eqz v0, :cond_1e

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_1e

    .line 255
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 256
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 257
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_18
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 258
    return-void

    .line 261
    :catchall_16
    move-exception p0

    .line 262
    return-void

    .line 259
    :catch_18
    move-exception v1

    .line 260
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 263
    goto :goto_4

    .line 265
    :cond_1e
    return-void
.end method

.method private static setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V
    .registers 6

    .line 227
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 228
    instance-of p1, p0, Landroid/graphics/RectF;

    if-eqz p1, :cond_e

    check-cast p0, Landroid/graphics/RectF;

    .line 229
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_27

    .line 230
    :cond_e
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_27

    check-cast p0, Landroid/graphics/Rect;

    .line 231
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 233
    :cond_27
    :goto_27
    return-void
.end method
