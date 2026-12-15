.class public final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# static fields
.field private static volatile sActivePkg:Ljava/lang/String;

.field private static volatile sLastCheckMs:J

.field private static volatile sMasterEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 17
    const-wide/16 v0, 0x0

    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 18
    const/4 v0, 0x1

    sput-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 19
    const-string v0, ""

    sput-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkg:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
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

    .line 139
    nop

    .line 140
    :goto_1
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_1c

    .line 142
    const/4 v1, 0x0

    :try_start_9
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 143
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_13
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_13} :catch_16
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 144
    return-object v1

    .line 147
    :catchall_14
    move-exception p0

    .line 148
    return-object v0

    .line 145
    :catch_16
    move-exception v0

    .line 146
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 149
    goto :goto_1

    .line 151
    :cond_1c
    return-object v0
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 3

    .line 134
    invoke-static {p0, p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 135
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

    .line 99
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContainerView"

    invoke-static {v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 100
    if-eqz v1, :cond_24

    .line 101
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 102
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_24

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 103
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    return-object p0

    .line 107
    :cond_24
    goto :goto_26

    .line 106
    :catchall_25
    move-exception p0

    .line 109
    :goto_26
    const/4 p0, 0x0

    :try_start_27
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 110
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 111
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_42

    check-cast v0, Landroid/content/Context;
    :try_end_41
    .catchall {:try_start_27 .. :try_end_41} :catchall_43

    return-object v0

    .line 113
    :cond_42
    goto :goto_44

    .line 112
    :catchall_43
    move-exception v0

    .line 114
    :goto_44
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 118
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 119
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_20

    .line 121
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 122
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 123
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_17} :catch_1a
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    return-object p0

    .line 126
    :catchall_18
    move-exception p0

    .line 127
    return-object v1

    .line 124
    :catch_1a
    move-exception v1

    .line 125
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 128
    goto :goto_4

    .line 130
    :cond_20
    return-object v1
.end method

.method private static matchesActivePackage(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 4

    .line 85
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 86
    if-eqz v1, :cond_e

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_f

    if-eqz v1, :cond_e

    return v0

    .line 88
    :cond_e
    goto :goto_10

    .line 87
    :catchall_f
    move-exception v1

    .line 90
    :goto_10
    :try_start_10
    const-string v1, "targets"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 91
    if-eqz p0, :cond_23

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_20
    .catchall {:try_start_10 .. :try_end_20} :catchall_24

    if-eqz p0, :cond_23

    return v0

    .line 93
    :cond_23
    goto :goto_25

    .line 92
    :catchall_24
    move-exception p0

    .line 94
    :goto_25
    const/4 p0, 0x0

    return p0
.end method

.method public static onMakeUpdateInfo(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 24
    if-eqz p0, :cond_c2

    if-nez p1, :cond_6

    goto/16 :goto_c2

    .line 26
    :cond_6
    :try_start_6
    invoke-static {p0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p1

    .line 27
    if-nez p1, :cond_d

    return-void

    .line 28
    :cond_d
    invoke-static {p1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->refreshStateIfNeeded(Landroid/content/Context;)V

    .line 29
    sget-boolean v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    if-eqz v0, :cond_bf

    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkg:Ljava/lang/String;

    if-eqz v0, :cond_bf

    sget-object v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_22

    goto/16 :goto_bf

    .line 31
    :cond_22
    const-string v0, "inputData"

    invoke-static {p0, v0}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 32
    if-nez v0, :cond_2b

    return-void

    .line 33
    :cond_2b
    const-string v1, "isForward"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_35

    return-void

    .line 34
    :cond_35
    const-string v1, "isRecents"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3f

    return-void

    .line 35
    :cond_3f
    const-string v1, "isMultiTargets"

    invoke-static {v0, v1, v2}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_48

    return-void

    .line 38
    :cond_48
    sget-object v1, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->matchesActivePackage(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_51

    return-void

    .line 40
    :cond_51
    const-string v1, "outputData"

    invoke-static {p0, v1}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 41
    if-nez p0, :cond_5a

    return-void

    .line 43
    :cond_5a
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 45
    const-string v3, "screenSize"

    invoke-static {v0, v3}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 46
    instance-of v3, v0, Landroid/graphics/Point;

    if-eqz v3, :cond_80

    check-cast v0, Landroid/graphics/Point;

    iget v3, v0, Landroid/graphics/Point;->x:I

    if-lez v3, :cond_80

    .line 47
    iget p1, v0, Landroid/graphics/Point;->x:I

    .line 49
    :cond_80
    const/high16 v0, 0x42fc0000    # 126.0f

    mul-float/2addr v0, v1

    .line 50
    const/high16 v3, 0x42100000    # 36.0f

    mul-float/2addr v3, v1

    .line 51
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v1, v4

    .line 52
    int-to-float p1, p1

    sub-float/2addr p1, v0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr p1, v4

    .line 54
    const-string v4, "finalEndRect"

    invoke-static {p0, v4}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 55
    instance-of v5, v4, Landroid/graphics/RectF;

    if-eqz v5, :cond_a1

    check-cast v4, Landroid/graphics/RectF;

    .line 56
    add-float v5, p1, v0

    add-float v6, v1, v3

    invoke-virtual {v4, p1, v1, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 58
    :cond_a1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getEndRect"

    invoke-static {v4, v5}, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->findMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 59
    if-eqz v4, :cond_be

    .line 60
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 61
    instance-of v2, p0, Landroid/graphics/RectF;

    if-eqz v2, :cond_be

    check-cast p0, Landroid/graphics/RectF;

    .line 62
    add-float/2addr v0, p1

    add-float/2addr v3, v1

    invoke-virtual {p0, p1, v1, v0, v3}, Landroid/graphics/RectF;->set(FFFF)V
    :try_end_be
    .catchall {:try_start_6 .. :try_end_be} :catchall_c0

    .line 66
    :cond_be
    goto :goto_c1

    .line 29
    :cond_bf
    :goto_bf
    return-void

    .line 65
    :catchall_c0
    move-exception p0

    .line 67
    :goto_c1
    return-void

    .line 24
    :cond_c2
    :goto_c2
    return-void
.end method

.method private static refreshStateIfNeeded(Landroid/content/Context;)V
    .registers 7

    .line 70
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 71
    sget-wide v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 72
    :cond_f
    sput-wide v0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sLastCheckMs:J

    .line 74
    nop

    .line 75
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    .line 74
    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_21

    :cond_20
    const/4 v2, 0x0

    :goto_21
    sput-boolean v2, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sMasterEnabled:Z

    .line 76
    nop

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamicx_exit_pkg"

    .line 76
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 78
    if-eqz p0, :cond_31

    goto :goto_33

    :cond_31
    const-string p0, ""

    :goto_33
    sput-object p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;->sActivePkg:Ljava/lang/String;
    :try_end_35
    .catchall {:try_start_12 .. :try_end_35} :catchall_36

    .line 80
    goto :goto_37

    .line 79
    :catchall_36
    move-exception p0

    .line 81
    :goto_37
    return-void
.end method
