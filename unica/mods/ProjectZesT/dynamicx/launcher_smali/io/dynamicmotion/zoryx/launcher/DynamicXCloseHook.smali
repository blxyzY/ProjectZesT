.class public final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# static fields
.field private static volatile sActivePkgs:[Ljava/lang/String;

.field private static volatile sIslandRect:[F

.field private static volatile sLastCheckMs:J

.field private static volatile sMasterEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 18
    const-wide/16 v0, 0x0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 19
    const/4 v0, 0x1

    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 20
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 21
    const/4 v0, 0x0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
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

    .line 260
    nop

    .line 261
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 263
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 264
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 265
    return-object v1

    .line 268
    :catchall_14
    move-exception p0

    .line 269
    return-object v0

    .line 266
    :catch_16
    move-exception v0

    .line 267
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 270
    goto :goto_1

    .line 272
    :cond_1c
    return-object v0
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 255
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 256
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

    .line 195
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 196
    if-eqz v1, :cond_24

    .line 197
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 198
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_24

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 199
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    return-object p0

    .line 203
    :cond_24
    goto :goto_26

    .line 202
    :catchall_25
    move-exception p0

    .line 205
    :goto_26
    const/4 p0, 0x0

    :try_start_27
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 206
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 207
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_42

    check-cast v0, Landroid/content/Context;
    :try_end_41
    .catchall {:try_start_27 .. :try_end_41} :catchall_43

    return-object v0

    .line 209
    :cond_42
    goto :goto_44

    .line 208
    :catchall_43
    move-exception v0

    .line 210
    :goto_44
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 223
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 224
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 226
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 227
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 228
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 231
    :catchall_18
    move-exception p0

    .line 232
    return-object v1

    .line 229
    :catch_1a
    move-exception v1

    .line 230
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 233
    goto :goto_4

    .line 235
    :cond_20
    return-object v1
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 9

    .line 171
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 172
    const-string v1, "targets"

    invoke-static {p1, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 173
    const-string v1, "targetView"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 174
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_3f

    aget-object v4, p2, v3

    .line 175
    if-eqz v4, :cond_3c

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_28

    goto :goto_3c

    .line 176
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

    .line 177
    :cond_3a
    const/4 p0, 0x1

    return p0

    .line 174
    :cond_3c
    :goto_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 180
    :cond_3f
    return v2
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 19

    .line 26
    move-object/from16 v0, p0

    const-string v6, "cornerRadius"

    const-string v7, "alpha"

    if-eqz v0, :cond_1f2

    if-nez p1, :cond_c

    goto/16 :goto_1f2

    .line 28
    :cond_c
    :try_start_c
    invoke-static {v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v1

    .line 29
    if-nez v1, :cond_13

    return-void

    .line 30
    :cond_13
    invoke-static {v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshStateIfNeeded(Landroid/content/Context;)V

    .line 31
    sget-boolean v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v2, :cond_1ef

    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    array-length v2, v2

    if-nez v2, :cond_21

    goto/16 :goto_1ef

    .line 33
    :cond_21
    const-string v2, "isMultiTargets"

    const/4 v8, 0x0

    invoke-static {v0, v2, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2b

    return-void

    .line 35
    :cond_2b
    const-string v2, "inputData"

    invoke-static {v0, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 36
    if-nez v9, :cond_34

    return-void

    .line 37
    :cond_34
    const-string v2, "isForward"

    const/4 v3, 0x1

    invoke-static {v9, v2, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3e

    return-void

    .line 38
    :cond_3e
    const-string v2, "isRecents"

    invoke-static {v9, v2, v8}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_47

    return-void

    .line 40
    :cond_47
    sget-object v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    invoke-static {v0, v9, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_50

    return-void

    .line 42
    :cond_50
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 43
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 44
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 45
    const-string v5, "screenSize"

    invoke-static {v9, v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 46
    instance-of v10, v5, Landroid/graphics/Point;

    if-eqz v10, :cond_88

    check-cast v5, Landroid/graphics/Point;

    iget v10, v5, Landroid/graphics/Point;->x:I

    if-lez v10, :cond_88

    iget v10, v5, Landroid/graphics/Point;->y:I

    if-lez v10, :cond_88

    .line 47
    iget v4, v5, Landroid/graphics/Point;->x:I

    .line 48
    iget v1, v5, Landroid/graphics/Point;->y:I

    move v10, v1

    goto :goto_89

    .line 52
    :cond_88
    move v10, v1

    :goto_89
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sIslandRect:[F

    .line 53
    const/high16 v11, 0x3f000000    # 0.5f

    if-eqz v1, :cond_af

    array-length v5, v1

    const/4 v12, 0x4

    if-ne v5, v12, :cond_af

    const/4 v5, 0x2

    aget v12, v1, v5

    aget v13, v1, v8

    cmpl-float v12, v12, v13

    if-lez v12, :cond_af

    const/4 v12, 0x3

    aget v13, v1, v12

    aget v14, v1, v3

    cmpl-float v13, v13, v14

    if-lez v13, :cond_af

    .line 54
    aget v2, v1, v8

    .line 55
    aget v3, v1, v3

    .line 56
    aget v4, v1, v5

    .line 57
    aget v1, v1, v12

    move v5, v1

    goto :goto_c1

    .line 59
    :cond_af
    const/high16 v1, 0x42fc0000    # 126.0f

    mul-float/2addr v1, v2

    .line 60
    const/high16 v3, 0x42100000    # 36.0f

    mul-float/2addr v3, v2

    .line 61
    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v2, v5

    .line 62
    int-to-float v4, v4

    sub-float/2addr v4, v1

    mul-float/2addr v4, v11

    .line 63
    add-float/2addr v1, v4

    .line 64
    add-float/2addr v3, v2

    move v5, v3

    move v3, v2

    move v2, v4

    move v4, v1

    .line 66
    :goto_c1
    sub-float v12, v4, v2

    .line 67
    sub-float v13, v5, v3

    .line 70
    const-string v1, "finalEndRect"

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 71
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v14, "getEndRect"

    invoke-static {v1, v14}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 72
    if-eqz v1, :cond_107

    .line 73
    new-array v14, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v9, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 74
    instance-of v9, v1, Landroid/graphics/RectF;

    if-eqz v9, :cond_e8

    check-cast v1, Landroid/graphics/RectF;

    .line 75
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    move/from16 v16, v11

    goto :goto_109

    .line 76
    :cond_e8
    instance-of v9, v1, Landroid/graphics/Rect;

    if-eqz v9, :cond_104

    check-cast v1, Landroid/graphics/Rect;

    .line 77
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v15

    move/from16 v16, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v1, v9, v14, v15, v11}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_109

    .line 76
    :cond_104
    move/from16 v16, v11

    goto :goto_109

    .line 72
    :cond_107
    move/from16 v16, v11

    .line 83
    :goto_109
    const-string v1, "outputData"

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 84
    if-eqz v0, :cond_1ee

    if-lez v10, :cond_1ee

    .line 85
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v9, "getCurrentRectF"

    invoke-static {v1, v9}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 86
    if-eqz v1, :cond_1ee

    .line 87
    new-array v8, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 88
    instance-of v1, v0, Landroid/graphics/RectF;

    if-eqz v1, :cond_1ee

    check-cast v0, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1ee

    .line 89
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    int-to-float v8, v10

    div-float/2addr v1, v8

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v9, 0x0

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v10, v8, v1

    .line 91
    mul-float v1, v10, v10

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v11, v10

    const/high16 v14, 0x40400000    # 3.0f

    sub-float/2addr v14, v11

    mul-float/2addr v1, v14

    .line 92
    iget v11, v0, Landroid/graphics/RectF;->left:F

    iget v14, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v14

    mul-float/2addr v2, v1

    add-float/2addr v11, v2

    .line 93
    iget v2, v0, Landroid/graphics/RectF;->top:F

    iget v14, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v14

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    .line 94
    iget v3, v0, Landroid/graphics/RectF;->right:F

    iget v14, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v14

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    .line 95
    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    iget v14, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v14

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    .line 97
    sub-float v1, v3, v11

    cmpg-float v1, v1, v12

    if-gez v1, :cond_179

    .line 98
    add-float/2addr v11, v3

    mul-float v11, v11, v16

    .line 99
    mul-float v12, v12, v16

    sub-float v1, v11, v12

    .line 100
    add-float v3, v11, v12

    move v11, v1

    .line 102
    :cond_179
    sub-float v1, v4, v2

    cmpg-float v1, v1, v13

    if-gez v1, :cond_18a

    .line 103
    add-float/2addr v2, v4

    mul-float v2, v2, v16

    .line 104
    mul-float v1, v13, v16

    sub-float v4, v2, v1

    .line 105
    add-float/2addr v1, v2

    move v5, v1

    move v2, v4

    goto :goto_18b

    .line 102
    :cond_18a
    move v5, v4

    .line 107
    :goto_18b
    invoke-virtual {v0, v11, v2, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 108
    const-string v1, "currentRectF"

    move-object/from16 v0, p1

    move v4, v3

    move v3, v2

    move v2, v11

    invoke-static/range {v0 .. v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V

    .line 111
    invoke-static {v0, v7}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 112
    instance-of v1, v1, Ljava/lang/Float;

    if-eqz v1, :cond_1c0

    .line 114
    const v1, 0x3f666666    # 0.9f

    cmpg-float v2, v10, v1

    if-gez v2, :cond_1a9

    .line 115
    move v1, v8

    goto :goto_1b9

    .line 117
    :cond_1a9
    sub-float v1, v10, v1

    const v2, 0x3dcccccd    # 0.1f

    div-float/2addr v1, v2

    .line 118
    sub-float v1, v8, v1

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 120
    :goto_1b9
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0, v7, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 124
    :cond_1c0
    invoke-static {v0, v6}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 125
    instance-of v2, v1, Ljava/lang/Float;

    if-eqz v2, :cond_1ee

    check-cast v1, Ljava/lang/Float;

    .line 126
    mul-float v13, v13, v16

    .line 127
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v3

    sub-float/2addr v13, v3

    const v3, 0x3f8ccccd    # 1.1f

    mul-float/2addr v10, v3

    invoke-static {v8, v10}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v13, v3

    add-float/2addr v2, v13

    .line 128
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v2, v1

    if-lez v1, :cond_1ee

    .line 129
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0, v6, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1ee
    .catchall {:try_start_c .. :try_end_1ee} :catchall_1f0

    .line 136
    :cond_1ee
    goto :goto_1f1

    .line 31
    :cond_1ef
    :goto_1ef
    return-void

    .line 135
    :catchall_1f0
    move-exception v0

    .line 137
    :goto_1f1
    return-void

    .line 26
    :cond_1f2
    :goto_1f2
    return-void
.end method

.method private static refreshStateIfNeeded(Landroid/content/Context;)V
    .registers 9

    .line 140
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 141
    sget-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 142
    :cond_f
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 144
    nop

    .line 145
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 144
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

    .line 146
    nop

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "unica_dynamicx_exit_pkg"

    .line 146
    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_87

    .line 148
    const-string v3, ","

    if-eqz v0, :cond_41

    :try_start_34
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    .line 149
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    goto :goto_45

    .line 151
    :cond_41
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkgs:[Ljava/lang/String;

    .line 153
    :goto_45
    nop

    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_island_rect"

    .line 153
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 155
    if-eqz p0, :cond_86

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_86

    .line 156
    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 157
    array-length v0, p0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_86

    .line 158
    aget-object v0, p0, v1

    .line 159
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aget-object v4, p0, v2

    .line 160
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x2

    aget-object v6, p0, v5

    .line 161
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x3

    aget-object p0, p0, v7

    .line 162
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

    .line 167
    :cond_86
    goto :goto_88

    .line 166
    :catchall_87
    move-exception p0

    .line 168
    :goto_88
    return-void
.end method

.method private static safeToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 184
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 186
    :cond_5
    :try_start_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 187
    if-eqz p0, :cond_c

    move-object v0, p0

    :cond_c
    return-object v0

    .line 188
    :catchall_d
    move-exception p0

    .line 189
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 239
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 240
    :goto_4
    if-eqz v0, :cond_1e

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_1e

    .line 242
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 243
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 244
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_18
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 245
    return-void

    .line 248
    :catchall_16
    move-exception p0

    .line 249
    return-void

    .line 246
    :catch_18
    move-exception v1

    .line 247
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 250
    goto :goto_4

    .line 252
    :cond_1e
    return-void
.end method

.method private static setRectField(Ljava/lang/Object;Ljava/lang/String;FFFF)V
    .registers 6

    .line 214
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 215
    instance-of p1, p0, Landroid/graphics/RectF;

    if-eqz p1, :cond_e

    check-cast p0, Landroid/graphics/RectF;

    .line 216
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_27

    .line 217
    :cond_e
    instance-of p1, p0, Landroid/graphics/Rect;

    if-eqz p1, :cond_27

    check-cast p0, Landroid/graphics/Rect;

    .line 218
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 220
    :cond_27
    :goto_27
    return-void
.end method
