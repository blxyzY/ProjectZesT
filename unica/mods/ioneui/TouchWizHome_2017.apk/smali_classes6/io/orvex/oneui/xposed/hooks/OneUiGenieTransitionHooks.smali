.class public final Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;
.super Ljava/lang/Object;
.source "OneUiGenieTransitionHooks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;,
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;,
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;,
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;,
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;,
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;,
        Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    }
.end annotation


# static fields
.field private static final ANALYSIS_OPAQUE_BIT:I = 0x8

.field private static final ANALYSIS_QUALITY_MASK:I = 0x7

.field private static final APP_CLOSE_DELEGATE_CLASS:Ljava/lang/String; = "com.honeyspace.transition.delegate.AppCloseAnimationDelegate"

.field private static final APP_LAUNCH_DELEGATE_CLASS:Ljava/lang/String; = "com.honeyspace.transition.delegate.AppLaunchAnimationDelegate"

.field private static final BACKDROP_VALID_NS:J = 0x42c1d80L

.field private static final BASE_REMOTE_ACTION_HANDLER_CLASS:Ljava/lang/String; = "com.honeyspace.transition.engine.remote.actionhandlers.BaseRemoteActionHandler"

.field private static final BLUR_ANIMATOR_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.BlurAnimator"

.field private static final CAPTURE_MAX_SHORT_SIDE_PX:F = 540.0f

.field private static final CAPTURE_SCALE:F = 0.55f

.field private static final CLOSE_FRAMES:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final CONTAINER_VIEW_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.floating.view.ContainerView"

.field private static final CONTAINER_WIDGET_VIEW_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.floating.view.ContainerWidgetView"

.field private static final CONTENT_BLANK_BLACK:I = 0x1

.field private static final CONTENT_CROSSFADE_NS:J = 0x68e7780L

.field private static final CONTENT_EMPTY:I = 0x0

.field private static final CONTENT_FULL_UI:I = 0x4

.field private static final CONTENT_SPLASH:I = 0x3

.field private static final CONTENT_UNIFORM:I = 0x2

.field private static final CURRENT_FRAME:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private static final DRAWING_VIEW:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final HIDDEN_LEASH_OWNERS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/SurfaceControl;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final HIDDEN_UPDATE_INFOS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final IN_ELIGIBLE_SPRING_PLAY:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final IN_MOVING:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final OPEN_EARLY_RETRY_MIN_NS:J = 0xf42400L

.field private static final OPEN_FRAMES:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final OPEN_MAX_PLACEHOLDER_RETRIES:I = 0x6

.field private static final OPEN_MAX_SPLASH_REFRESHES:I = 0x2

.field private static final OPEN_MAX_UNIFORM_REFRESHES:I = 0x4

.field private static final OPEN_SPLASH_REFRESH_NS:J = 0x4c4b400L

.field private static final OPEN_UNIFORM_REFRESH_NS:J = 0x3473bc0L

.field private static final ORIG_CLIP_OUTLINE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final PLACEHOLDER_COLOR:I = -0xebebea

.field private static final PLACEHOLDER_RETRY_NS:J = 0x2625a00L

.field private static final PLAYER_IMPL_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.floating.PlayerImpl"

.field private static final POSE_NS:J = 0xb2d05e00L

.field private static final PROBE_CAPTURE_SCALE:F = 0.04f

.field private static final RECT_F_SPRING_ANIM_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.RectFSpringAnim"

.field private static final SAMPLE_GRID_X:[F

.field private static final SAMPLE_GRID_Y:[F

.field private static final SCRATCH_16:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[F>;"
        }
    .end annotation
.end field

.field private static final SESSIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;",
            ">;"
        }
    .end annotation
.end field

.field private static final SHELL_TRANSITION_MANAGER_CLASS:Ljava/lang/String; = "com.honeyspace.transition.ShellTransitionManager"

.field private static final SPRING_ANIM_PLAYER_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.floating.animator.SpringAnimPlayer"

.field private static final UPDATE_INFO_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.floating.utils.UpdateInfo"

.field private static final VALUE_BASE_CALCULATOR_CLASS:Ljava/lang/String; = "com.honeyspace.transition.anim.floating.calculator.ValueBaseCalculator"

.field private static final VIEW_POSES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;",
            ">;"
        }
    .end annotation
.end field

.field private static asBitmapMethod:Ljava/lang/reflect/Method;

.field private static volatile backdropFrame:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;

.field private static volatile cachedBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

.field private static volatile cachedBa31kVersion:J

.field private static volatile cachedGenieConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

.field private static volatile cachedGenieVersion:J

.field private static captureApiResolved:Z

.field private static volatile captureHandler:Landroid/os/Handler;

.field private static captureLayersArgsMethod:Ljava/lang/reflect/Method;

.field private static captureLayersMethod:Ljava/lang/reflect/Method;

.field private static containerViewClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static containerWidgetViewClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static containsSecureLayersMethod:Ljava/lang/reflect/Method;

.field private static getHardwareBufferMethod:Ljava/lang/reflect/Method;

.field private static volatile lastBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

.field private static layerArgsBuildMethod:Ljava/lang/reflect/Method;

.field private static layerArgsBuilderCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static layerArgsSetChildrenOnlyMethod:Ljava/lang/reflect/Method;

.field private static layerArgsSetFrameScaleMethod:Ljava/lang/reflect/Method;

.field private static layerArgsSetSourceCropMethod:Ljava/lang/reflect/Method;

.field private static volatile placeholderBitmap:Landroid/graphics/Bitmap;

.field private static surfaceControlCopyCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "Landroid/view/SurfaceControl;",
            ">;"
        }
    .end annotation
.end field

.field private static surfaceControlCopyFromMethod:Ljava/lang/reflect/Method;

.field private static surfaceControlEmptyCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "Landroid/view/SurfaceControl;",
            ">;"
        }
    .end annotation
.end field

.field private static viewRenderNodeField:Ljava/lang/reflect/Field;


# direct methods
.method static bridge synthetic -$$Nest$sfgetCURRENT_FRAME()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAWING_VIEW()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->DRAWING_VIEW:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetVIEW_POSES()Ljava/util/Map;
    .locals 1

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->VIEW_POSES:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetcontainerViewClass()Ljava/lang/Class;
    .locals 1

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containerViewClass:Ljava/lang/Class;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetcontainerWidgetViewClass()Ljava/lang/Class;
    .locals 1

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containerWidgetViewClass:Ljava/lang/Class;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smclearContainerPose(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearContainerPose(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonBeforePlayerApply(Ljava/lang/Object;F)V
    .locals 0

    invoke-static {p0, p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onBeforePlayerApply(Ljava/lang/Object;F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrender3DContainerContents(Landroid/graphics/Canvas;Landroid/view/View;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;FF)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->render3DContainerContents(Landroid/graphics/Canvas;Landroid/view/View;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;FF)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 132
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SAMPLE_GRID_X:[F

    .line 133
    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SAMPLE_GRID_Y:[F

    .line 155
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 156
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    .line 157
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 158
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->VIEW_POSES:Ljava/util/Map;

    .line 159
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 160
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    .line 161
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 162
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    .line 163
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 164
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_UPDATE_INFOS:Ljava/util/Map;

    .line 166
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    .line 167
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_ELIGIBLE_SPRING_PLAY:Ljava/lang/ThreadLocal;

    .line 168
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    .line 169
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->DRAWING_VIEW:Ljava/lang/ThreadLocal;

    .line 170
    new-instance v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda0;-><init>()V

    .line 171
    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SCRATCH_16:Ljava/lang/ThreadLocal;

    .line 175
    const-wide/high16 v0, -0x8000000000000000L

    sput-wide v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedGenieVersion:J

    .line 177
    sput-wide v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kVersion:J

    .line 180
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->OPEN_FRAMES:Ljava/util/concurrent/atomic/AtomicLong;

    .line 181
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CLOSE_FRAMES:Ljava/util/concurrent/atomic/AtomicLong;

    return-void

    nop

    :array_0
    .array-data 4
        0x3e0f5c29    # 0.14f
        0x3ea3d70a    # 0.32f
        0x3f000000    # 0.5f
        0x3f2e147b    # 0.68f
        0x3f5c28f6    # 0.86f
    .end array-data

    :array_1
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3e6b851f    # 0.23f
        0x3eb851ec    # 0.36f
        0x3f000000    # 0.5f
        0x3f23d70a    # 0.64f
        0x3f451eb8    # 0.77f
        0x3f666666    # 0.9f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 515
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 516
    return-void
.end method

.method private static analyzeCapturedBitmap(Landroid/graphics/Bitmap;)I
    .locals 36
    .param p0, "bmp"    # Landroid/graphics/Bitmap;

    .line 2964
    move-object/from16 v1, p0

    const/4 v0, 0x0

    if-eqz v1, :cond_27

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_0

    move/from16 v24, v0

    goto/16 :goto_d

    .line 2967
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 2968
    .local v2, "w":I
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 2969
    .local v3, "h":I
    if-lez v2, :cond_26

    if-gtz v3, :cond_1

    move/from16 v33, v2

    move/from16 v28, v3

    goto/16 :goto_c

    .line 2972
    :cond_1
    const/4 v4, 0x0

    .line 2974
    .local v4, "swCopy":Landroid/graphics/Bitmap;
    move-object/from16 v5, p0

    .line 2975
    .local v5, "probe":Landroid/graphics/Bitmap;
    const/16 v6, 0xc

    :try_start_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v7

    sget-object v8, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-ne v7, v8, :cond_4

    .line 2976
    :try_start_1
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1, v7, v0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, v7

    .line 2977
    if-nez v4, :cond_3

    .line 2978
    nop

    .line 3057
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 3058
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 2978
    :cond_2
    return v6

    .line 2980
    :cond_3
    move-object v5, v4

    goto :goto_0

    .line 3054
    .end local v5    # "probe":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    move/from16 v33, v2

    move/from16 v28, v3

    move/from16 v23, v6

    goto/16 :goto_b

    .line 2982
    .restart local v5    # "probe":Landroid/graphics/Bitmap;
    :cond_4
    :goto_0
    const/4 v7, 0x0

    .line 2983
    .local v7, "visibleCount":I
    const/4 v8, 0x0

    .line 2984
    .local v8, "opaqueCount":I
    const/4 v9, 0x0

    .line 2985
    .local v9, "outerVisible":I
    const/16 v10, 0xff

    .line 2986
    .local v10, "minR":I
    const/4 v11, 0x0

    .line 2987
    .local v11, "maxR":I
    const/16 v12, 0xff

    .line 2988
    .local v12, "minG":I
    const/4 v13, 0x0

    .line 2989
    .local v13, "maxG":I
    const/16 v14, 0xff

    .line 2990
    .local v14, "minB":I
    const/4 v15, 0x0

    .line 2991
    .local v15, "maxB":I
    const/16 v16, 0xff

    .line 2992
    .local v16, "oMinR":I
    const/16 v17, 0x0

    .line 2993
    .local v17, "oMaxR":I
    const/16 v18, 0xff

    .line 2994
    .local v18, "oMinG":I
    const/16 v19, 0x0

    .line 2995
    .local v19, "oMaxG":I
    const/16 v20, 0xff

    .line 2996
    .local v20, "oMinB":I
    const/16 v21, 0x0

    .line 2997
    .local v21, "oMaxB":I
    const/16 v22, 0x0

    .line 2999
    .local v22, "maxChannel":I
    move/from16 v23, v6

    :try_start_2
    sget-object v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SAMPLE_GRID_X:[F

    array-length v6, v6

    .line 3000
    .local v6, "cols":I
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SAMPLE_GRID_Y:[F

    array-length v0, v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 3001
    .local v0, "rows":I
    const/16 v25, 0x0

    move/from16 v1, v22

    move-object/from16 v22, v4

    move/from16 v4, v25

    .local v1, "maxChannel":I
    .local v4, "iy":I
    .local v22, "swCopy":Landroid/graphics/Bitmap;
    :goto_1
    move/from16 v25, v9

    .end local v9    # "outerVisible":I
    .local v25, "outerVisible":I
    const/16 v26, 0x1

    if-ge v4, v0, :cond_1b

    .line 3002
    add-int/lit8 v9, v3, -0x1

    move/from16 v27, v0

    .end local v0    # "rows":I
    .local v27, "rows":I
    int-to-float v0, v3

    :try_start_3
    sget-object v28, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SAMPLE_GRID_Y:[F

    aget v28, v28, v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    mul-float v0, v0, v28

    float-to-int v0, v0

    move/from16 v28, v3

    const/4 v3, 0x0

    .end local v3    # "h":I
    .local v28, "h":I
    :try_start_4
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 3003
    .local v0, "py":I
    if-eqz v4, :cond_6

    add-int/lit8 v3, v27, -0x1

    if-ne v4, v3, :cond_5

    goto :goto_2

    :cond_5
    const/16 v26, 0x0

    .line 3004
    .local v26, "outerRow":Z
    :cond_6
    :goto_2
    const/4 v3, 0x0

    move/from16 v29, v4

    move/from16 v4, v16

    move/from16 v9, v19

    move/from16 v30, v20

    move/from16 v31, v21

    move/from16 v16, v7

    move/from16 v7, v17

    move/from16 v17, v8

    move/from16 v8, v18

    move/from16 v18, v25

    .end local v19    # "oMaxG":I
    .end local v20    # "oMinB":I
    .end local v21    # "oMaxB":I
    .end local v25    # "outerVisible":I
    .local v3, "ix":I
    .local v4, "oMinR":I
    .local v7, "oMaxR":I
    .local v8, "oMinG":I
    .local v9, "oMaxG":I
    .local v16, "visibleCount":I
    .local v17, "opaqueCount":I
    .local v18, "outerVisible":I
    .local v29, "iy":I
    .local v30, "oMinB":I
    .local v31, "oMaxB":I
    :goto_3
    if-ge v3, v6, :cond_1a

    .line 3005
    move/from16 v32, v6

    .end local v6    # "cols":I
    .local v32, "cols":I
    add-int/lit8 v6, v2, -0x1

    move/from16 v19, v9

    .end local v9    # "oMaxG":I
    .restart local v19    # "oMaxG":I
    int-to-float v9, v2

    sget-object v20, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SAMPLE_GRID_X:[F

    aget v20, v20, v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    mul-float v9, v9, v20

    float-to-int v9, v9

    move/from16 v33, v2

    const/4 v2, 0x0

    .end local v2    # "w":I
    .local v33, "w":I
    :try_start_5
    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 3006
    .local v2, "px":I
    invoke-virtual {v5, v2, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 3007
    .local v6, "c":I
    ushr-int/lit8 v9, v6, 0x18

    and-int/lit16 v9, v9, 0xff

    .line 3008
    .local v9, "a":I
    move/from16 v34, v0

    const/16 v0, 0x18

    .end local v0    # "py":I
    .local v34, "py":I
    if-ge v9, v0, :cond_7

    .line 3009
    move-object/from16 v35, v5

    move/from16 v9, v19

    goto/16 :goto_7

    .line 3011
    :cond_7
    add-int/lit8 v0, v16, 0x1

    .line 3012
    .end local v16    # "visibleCount":I
    .local v0, "visibleCount":I
    move/from16 v16, v0

    .end local v0    # "visibleCount":I
    .restart local v16    # "visibleCount":I
    const/16 v0, 0xf0

    if-lt v9, v0, :cond_8

    .line 3013
    add-int/lit8 v0, v17, 0x1

    .end local v17    # "opaqueCount":I
    .local v0, "opaqueCount":I
    goto :goto_4

    .line 3012
    .end local v0    # "opaqueCount":I
    .restart local v17    # "opaqueCount":I
    :cond_8
    move/from16 v0, v17

    .line 3015
    .end local v17    # "opaqueCount":I
    .restart local v0    # "opaqueCount":I
    :goto_4
    move/from16 v17, v0

    .end local v0    # "opaqueCount":I
    .restart local v17    # "opaqueCount":I
    ushr-int/lit8 v0, v6, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 3016
    .local v0, "r":I
    move/from16 v20, v2

    .end local v2    # "px":I
    .local v20, "px":I
    ushr-int/lit8 v2, v6, 0x8

    and-int/lit16 v2, v2, 0xff

    .line 3017
    .local v2, "g":I
    move-object/from16 v35, v5

    .end local v5    # "probe":Landroid/graphics/Bitmap;
    .local v35, "probe":Landroid/graphics/Bitmap;
    and-int/lit16 v5, v6, 0xff

    .line 3018
    .local v5, "b":I
    if-ge v0, v10, :cond_9

    move v10, v0

    .line 3019
    :cond_9
    if-le v0, v11, :cond_a

    move v11, v0

    .line 3020
    :cond_a
    if-ge v2, v12, :cond_b

    move v12, v2

    .line 3021
    :cond_b
    if-le v2, v13, :cond_c

    move v13, v2

    .line 3022
    :cond_c
    if-ge v5, v14, :cond_d

    move v14, v5

    .line 3023
    :cond_d
    if-le v5, v15, :cond_e

    move v15, v5

    .line 3024
    :cond_e
    if-le v0, v1, :cond_f

    move v1, v0

    .line 3025
    :cond_f
    if-le v2, v1, :cond_10

    move v1, v2

    .line 3026
    :cond_10
    if-le v5, v1, :cond_11

    move v1, v5

    .line 3028
    :cond_11
    if-nez v26, :cond_13

    if-eqz v3, :cond_13

    move/from16 v21, v1

    .end local v1    # "maxChannel":I
    .local v21, "maxChannel":I
    add-int/lit8 v1, v32, -0x1

    if-ne v3, v1, :cond_12

    goto :goto_5

    :cond_12
    move/from16 v9, v19

    move/from16 v1, v21

    goto :goto_7

    .end local v21    # "maxChannel":I
    .restart local v1    # "maxChannel":I
    :cond_13
    move/from16 v21, v1

    .line 3029
    .end local v1    # "maxChannel":I
    .restart local v21    # "maxChannel":I
    :goto_5
    add-int/lit8 v1, v18, 0x1

    .line 3030
    .end local v18    # "outerVisible":I
    .local v1, "outerVisible":I
    if-ge v0, v4, :cond_14

    move v4, v0

    .line 3031
    :cond_14
    if-le v0, v7, :cond_15

    move v7, v0

    .line 3032
    :cond_15
    if-ge v2, v8, :cond_16

    move v8, v2

    .line 3033
    :cond_16
    move/from16 v25, v0

    move/from16 v0, v19

    .end local v19    # "oMaxG":I
    .local v0, "oMaxG":I
    .local v25, "r":I
    if-le v2, v0, :cond_17

    move v0, v2

    .line 3034
    :cond_17
    move/from16 v18, v0

    move/from16 v0, v30

    .end local v30    # "oMinB":I
    .local v0, "oMinB":I
    .local v18, "oMaxG":I
    if-ge v5, v0, :cond_18

    move/from16 v30, v5

    .end local v0    # "oMinB":I
    .restart local v30    # "oMinB":I
    goto :goto_6

    .end local v30    # "oMinB":I
    .restart local v0    # "oMinB":I
    :cond_18
    move/from16 v30, v0

    .line 3035
    .end local v0    # "oMinB":I
    .restart local v30    # "oMinB":I
    :goto_6
    move/from16 v0, v31

    .end local v31    # "oMaxB":I
    .local v0, "oMaxB":I
    if-le v5, v0, :cond_19

    move/from16 v31, v5

    move/from16 v9, v18

    move/from16 v18, v1

    move/from16 v1, v21

    .end local v0    # "oMaxB":I
    .restart local v31    # "oMaxB":I
    goto :goto_7

    .end local v31    # "oMaxB":I
    .restart local v0    # "oMaxB":I
    :cond_19
    move/from16 v31, v0

    move/from16 v9, v18

    move/from16 v18, v1

    move/from16 v1, v21

    .line 3004
    .end local v0    # "oMaxB":I
    .end local v2    # "g":I
    .end local v5    # "b":I
    .end local v6    # "c":I
    .end local v20    # "px":I
    .end local v21    # "maxChannel":I
    .end local v25    # "r":I
    .local v1, "maxChannel":I
    .local v9, "oMaxG":I
    .local v18, "outerVisible":I
    .restart local v31    # "oMaxB":I
    :goto_7
    add-int/lit8 v3, v3, 0x1

    move/from16 v6, v32

    move/from16 v2, v33

    move/from16 v0, v34

    move-object/from16 v5, v35

    goto/16 :goto_3

    .line 3054
    .end local v1    # "maxChannel":I
    .end local v3    # "ix":I
    .end local v4    # "oMinR":I
    .end local v7    # "oMaxR":I
    .end local v8    # "oMinG":I
    .end local v9    # "oMaxG":I
    .end local v10    # "minR":I
    .end local v11    # "maxR":I
    .end local v12    # "minG":I
    .end local v13    # "maxG":I
    .end local v14    # "minB":I
    .end local v15    # "maxB":I
    .end local v16    # "visibleCount":I
    .end local v17    # "opaqueCount":I
    .end local v18    # "outerVisible":I
    .end local v26    # "outerRow":Z
    .end local v27    # "rows":I
    .end local v29    # "iy":I
    .end local v30    # "oMinB":I
    .end local v31    # "oMaxB":I
    .end local v32    # "cols":I
    .end local v34    # "py":I
    .end local v35    # "probe":Landroid/graphics/Bitmap;
    :catchall_1
    move-exception v0

    move-object/from16 v4, v22

    goto/16 :goto_b

    .line 3004
    .end local v33    # "w":I
    .local v0, "py":I
    .restart local v1    # "maxChannel":I
    .local v2, "w":I
    .restart local v3    # "ix":I
    .restart local v4    # "oMinR":I
    .local v5, "probe":Landroid/graphics/Bitmap;
    .local v6, "cols":I
    .restart local v7    # "oMaxR":I
    .restart local v8    # "oMinG":I
    .restart local v9    # "oMaxG":I
    .restart local v10    # "minR":I
    .restart local v11    # "maxR":I
    .restart local v12    # "minG":I
    .restart local v13    # "maxG":I
    .restart local v14    # "minB":I
    .restart local v15    # "maxB":I
    .restart local v16    # "visibleCount":I
    .restart local v17    # "opaqueCount":I
    .restart local v18    # "outerVisible":I
    .restart local v26    # "outerRow":Z
    .restart local v27    # "rows":I
    .restart local v29    # "iy":I
    .restart local v30    # "oMinB":I
    .restart local v31    # "oMaxB":I
    :cond_1a
    move/from16 v34, v0

    move/from16 v33, v2

    move-object/from16 v35, v5

    move/from16 v32, v6

    move/from16 v19, v9

    move/from16 v0, v30

    .line 3001
    .end local v2    # "w":I
    .end local v3    # "ix":I
    .end local v5    # "probe":Landroid/graphics/Bitmap;
    .end local v6    # "cols":I
    .end local v9    # "oMaxG":I
    .end local v26    # "outerRow":Z
    .end local v30    # "oMinB":I
    .local v0, "oMinB":I
    .restart local v19    # "oMaxG":I
    .restart local v32    # "cols":I
    .restart local v33    # "w":I
    .restart local v35    # "probe":Landroid/graphics/Bitmap;
    add-int/lit8 v2, v29, 0x1

    move/from16 v20, v0

    move/from16 v9, v18

    move/from16 v0, v27

    move/from16 v3, v28

    move/from16 v21, v31

    move/from16 v18, v8

    move/from16 v8, v17

    move/from16 v17, v7

    move/from16 v7, v16

    move/from16 v16, v4

    move v4, v2

    move/from16 v2, v33

    .end local v29    # "iy":I
    .local v2, "iy":I
    goto/16 :goto_1

    .line 3054
    .end local v0    # "oMinB":I
    .end local v1    # "maxChannel":I
    .end local v4    # "oMinR":I
    .end local v7    # "oMaxR":I
    .end local v8    # "oMinG":I
    .end local v10    # "minR":I
    .end local v11    # "maxR":I
    .end local v12    # "minG":I
    .end local v13    # "maxG":I
    .end local v14    # "minB":I
    .end local v15    # "maxB":I
    .end local v16    # "visibleCount":I
    .end local v17    # "opaqueCount":I
    .end local v18    # "outerVisible":I
    .end local v19    # "oMaxG":I
    .end local v27    # "rows":I
    .end local v31    # "oMaxB":I
    .end local v32    # "cols":I
    .end local v33    # "w":I
    .end local v35    # "probe":Landroid/graphics/Bitmap;
    .local v2, "w":I
    :catchall_2
    move-exception v0

    move/from16 v33, v2

    move-object/from16 v4, v22

    .end local v2    # "w":I
    .restart local v33    # "w":I
    goto/16 :goto_b

    .end local v28    # "h":I
    .end local v33    # "w":I
    .restart local v2    # "w":I
    .local v3, "h":I
    :catchall_3
    move-exception v0

    move/from16 v33, v2

    move/from16 v28, v3

    move-object/from16 v4, v22

    .end local v2    # "w":I
    .end local v3    # "h":I
    .restart local v28    # "h":I
    .restart local v33    # "w":I
    goto/16 :goto_b

    .line 3001
    .end local v28    # "h":I
    .end local v33    # "w":I
    .local v0, "rows":I
    .restart local v1    # "maxChannel":I
    .restart local v2    # "w":I
    .restart local v3    # "h":I
    .local v4, "iy":I
    .restart local v5    # "probe":Landroid/graphics/Bitmap;
    .restart local v6    # "cols":I
    .local v7, "visibleCount":I
    .local v8, "opaqueCount":I
    .restart local v10    # "minR":I
    .restart local v11    # "maxR":I
    .restart local v12    # "minG":I
    .restart local v13    # "maxG":I
    .restart local v14    # "minB":I
    .restart local v15    # "maxB":I
    .local v16, "oMinR":I
    .local v17, "oMaxR":I
    .local v18, "oMinG":I
    .restart local v19    # "oMaxG":I
    .local v20, "oMinB":I
    .local v21, "oMaxB":I
    .local v25, "outerVisible":I
    :cond_1b
    move/from16 v27, v0

    move/from16 v33, v2

    move/from16 v28, v3

    move/from16 v29, v4

    move-object/from16 v35, v5

    move/from16 v32, v6

    .line 3040
    .end local v0    # "rows":I
    .end local v2    # "w":I
    .end local v3    # "h":I
    .end local v4    # "iy":I
    .end local v5    # "probe":Landroid/graphics/Bitmap;
    .end local v6    # "cols":I
    .restart local v27    # "rows":I
    .restart local v28    # "h":I
    .restart local v32    # "cols":I
    .restart local v33    # "w":I
    .restart local v35    # "probe":Landroid/graphics/Bitmap;
    const/4 v0, 0x4

    if-ge v7, v0, :cond_1d

    .line 3041
    nop

    .line 3057
    if-eqz v22, :cond_1c

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 3058
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->recycle()V

    .line 3041
    :cond_1c
    const/16 v24, 0x0

    return v24

    .line 3043
    :cond_1d
    mul-int v6, v32, v27

    .line 3044
    .local v6, "totalPoints":I
    add-int/lit8 v2, v6, -0x3

    if-lt v8, v2, :cond_1e

    const/16 v3, 0x8

    goto :goto_8

    :cond_1e
    const/4 v3, 0x0

    .line 3045
    .local v3, "opaqueBit":I
    :goto_8
    sub-int v2, v11, v10

    sub-int v4, v13, v12

    add-int/2addr v2, v4

    sub-int v4, v15, v14

    add-int/2addr v2, v4

    .line 3046
    .local v2, "totalSpread":I
    const/16 v4, 0x18

    if-ge v2, v4, :cond_21

    .line 3047
    const/16 v0, 0xa

    if-gt v1, v0, :cond_1f

    goto :goto_9

    :cond_1f
    const/16 v26, 0x2

    :goto_9
    or-int v0, v26, v3

    .line 3057
    if-eqz v22, :cond_20

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_20

    .line 3058
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->recycle()V

    .line 3047
    :cond_20
    return v0

    .line 3049
    :cond_21
    if-lez v25, :cond_22

    .line 3050
    sub-int v4, v17, v16

    sub-int v5, v19, v18

    add-int/2addr v4, v5

    sub-int v5, v21, v20

    add-int/2addr v4, v5

    goto :goto_a

    .line 3051
    :cond_22
    const/4 v4, 0x0

    :goto_a
    nop

    .line 3052
    .local v4, "outerSpread":I
    const/16 v5, 0x12

    if-ge v4, v5, :cond_23

    const/4 v0, 0x3

    .line 3053
    .local v0, "quality":I
    :cond_23
    or-int v5, v0, v3

    .line 3057
    if-eqz v22, :cond_24

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v9

    if-nez v9, :cond_24

    .line 3058
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->recycle()V

    .line 3053
    :cond_24
    return v5

    .line 3054
    .end local v0    # "quality":I
    .end local v1    # "maxChannel":I
    .end local v6    # "totalPoints":I
    .end local v7    # "visibleCount":I
    .end local v8    # "opaqueCount":I
    .end local v10    # "minR":I
    .end local v11    # "maxR":I
    .end local v12    # "minG":I
    .end local v13    # "maxG":I
    .end local v14    # "minB":I
    .end local v15    # "maxB":I
    .end local v16    # "oMinR":I
    .end local v17    # "oMaxR":I
    .end local v18    # "oMinG":I
    .end local v19    # "oMaxG":I
    .end local v20    # "oMinB":I
    .end local v21    # "oMaxB":I
    .end local v22    # "swCopy":Landroid/graphics/Bitmap;
    .end local v25    # "outerVisible":I
    .end local v27    # "rows":I
    .end local v28    # "h":I
    .end local v32    # "cols":I
    .end local v33    # "w":I
    .end local v35    # "probe":Landroid/graphics/Bitmap;
    .local v2, "w":I
    .local v3, "h":I
    .local v4, "swCopy":Landroid/graphics/Bitmap;
    :catchall_4
    move-exception v0

    move/from16 v33, v2

    move/from16 v28, v3

    move-object/from16 v22, v4

    .end local v2    # "w":I
    .end local v3    # "h":I
    .end local v4    # "swCopy":Landroid/graphics/Bitmap;
    .restart local v22    # "swCopy":Landroid/graphics/Bitmap;
    .restart local v28    # "h":I
    .restart local v33    # "w":I
    goto :goto_b

    .end local v22    # "swCopy":Landroid/graphics/Bitmap;
    .end local v28    # "h":I
    .end local v33    # "w":I
    .restart local v2    # "w":I
    .restart local v3    # "h":I
    .restart local v4    # "swCopy":Landroid/graphics/Bitmap;
    :catchall_5
    move-exception v0

    move/from16 v33, v2

    move/from16 v28, v3

    move/from16 v23, v6

    .line 3055
    .end local v2    # "w":I
    .end local v3    # "h":I
    .local v0, "ignored":Ljava/lang/Throwable;
    .restart local v28    # "h":I
    .restart local v33    # "w":I
    :goto_b
    nop

    .line 3057
    if-eqz v4, :cond_25

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_25

    .line 3058
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 3055
    :cond_25
    return v23

    .line 2969
    .end local v0    # "ignored":Ljava/lang/Throwable;
    .end local v4    # "swCopy":Landroid/graphics/Bitmap;
    .end local v28    # "h":I
    .end local v33    # "w":I
    .restart local v2    # "w":I
    .restart local v3    # "h":I
    :cond_26
    move/from16 v33, v2

    move/from16 v28, v3

    .line 2970
    .end local v2    # "w":I
    .end local v3    # "h":I
    .restart local v28    # "h":I
    .restart local v33    # "w":I
    :goto_c
    const/16 v24, 0x0

    return v24

    .line 2964
    .end local v28    # "h":I
    .end local v33    # "w":I
    :cond_27
    move/from16 v24, v0

    .line 2965
    :goto_d
    return v24
.end method

.method private static applyCpiSpringToValueCalculator(Ljava/lang/Object;)V
    .locals 20
    .param p0, "calc"    # Ljava/lang/Object;

    .line 1480
    move-object/from16 v0, p0

    if-eqz v0, :cond_15

    .line 1481
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 1482
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_a

    .line 1485
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1486
    .local v1, "calcName":Ljava/lang/String;
    const-string v2, "Widget"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_14

    const-string v2, "Task"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object/from16 v16, v1

    goto/16 :goto_9

    .line 1489
    :cond_1
    const-string v2, "getInput"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1490
    .local v2, "input":Ljava/lang/Object;
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    const-string v5, "isForward"

    invoke-static {v2, v5, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    move v5, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v5, v4

    .line 1491
    .local v5, "opening":Z
    :goto_1
    if-eqz v2, :cond_4

    const-string v6, "isRecents"

    invoke-static {v2, v6, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4

    move v3, v4

    .line 1492
    .local v3, "isRecents":Z
    :cond_4
    if-eqz v3, :cond_5

    .line 1493
    return-void

    .line 1496
    :cond_5
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadBa31kConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    move-result-object v4

    .line 1497
    .local v4, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadGenieConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    move-result-object v6

    .line 1500
    .local v6, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    const-wide v7, 0x3fceb851eb851eb8L    # 0.24

    const-wide v9, 0x3fd5810624dd2f1bL    # 0.336

    if-eqz v4, :cond_a

    .line 1501
    if-eqz v5, :cond_6

    iget-boolean v11, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->opening:Z

    if-eqz v11, :cond_7

    goto :goto_2

    :cond_6
    iget-boolean v11, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->closing:Z

    if-nez v11, :cond_8

    .line 1502
    :cond_7
    return-void

    .line 1504
    :cond_8
    :goto_2
    invoke-virtual {v4, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->speed(Z)D

    move-result-wide v11

    .line 1505
    .local v11, "speed":D
    if-eqz v5, :cond_9

    goto :goto_3

    :cond_9
    move-wide v7, v9

    :goto_3
    iget-wide v9, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->stiffness:D

    .line 1506
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    div-double/2addr v7, v9

    div-double v13, v7, v11

    .line 1508
    .local v13, "response":D
    iget-wide v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->damping:D

    iget-wide v9, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->initialVelocity:D

    move-wide v15, v7

    move-wide/from16 v17, v9

    invoke-static/range {v13 .. v18}, Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;->forBa31k(DDD)Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;

    move-result-object v7

    .line 1510
    .end local v13    # "response":D
    .local v7, "springInterp":Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;
    goto :goto_7

    .end local v7    # "springInterp":Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;
    .end local v11    # "speed":D
    :cond_a
    iget-boolean v11, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->enabled:Z

    if-eqz v11, :cond_13

    .line 1511
    if-eqz v5, :cond_b

    iget-boolean v11, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->opening:Z

    if-eqz v11, :cond_c

    goto :goto_4

    :cond_b
    iget-boolean v11, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closing:Z

    if-nez v11, :cond_d

    .line 1512
    :cond_c
    return-void

    .line 1514
    :cond_d
    :goto_4
    if-eqz v5, :cond_e

    iget-wide v11, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->openResponse:D

    goto :goto_5

    :cond_e
    iget-wide v11, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closeResponse:D

    .line 1515
    .local v11, "response":D
    :goto_5
    if-eqz v5, :cond_f

    .line 1516
    iget-wide v9, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->openResponse:D

    div-double/2addr v7, v9

    goto :goto_6

    .line 1517
    :cond_f
    iget-wide v7, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closeResponse:D

    div-double v7, v9, v7

    :goto_6
    nop

    .line 1518
    .local v7, "speed":D
    invoke-static {v11, v12}, Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;->forCpiGenie(D)Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;

    move-result-object v9

    .line 1519
    .end local v11    # "response":D
    .local v9, "springInterp":Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;
    move-wide v11, v7

    move-object v7, v9

    .line 1523
    .end local v9    # "springInterp":Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;
    .local v7, "springInterp":Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;
    .local v11, "speed":D
    :goto_7
    invoke-virtual {v7}, Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;->getDurationMs()J

    move-result-wide v8

    .line 1524
    .local v8, "springDurationMs":J
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v13, "setPositionDuration"

    invoke-static {v0, v13, v10}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1525
    const-string v10, "setPositionInterpolator"

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v13

    invoke-static {v0, v10, v13}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1527
    invoke-static {v11, v12}, Ljava/lang/Double;->isFinite(D)Z

    move-result v10

    if-eqz v10, :cond_12

    const-wide/16 v13, 0x0

    cmpl-double v10, v11, v13

    if-lez v10, :cond_12

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    sub-double v13, v11, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    const-wide v15, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v10, v13, v15

    if-lez v10, :cond_12

    .line 1528
    const-string v10, "getWindowAlphaDuration"

    invoke-static {v0, v10}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 1529
    .local v10, "alphaDurObj":Ljava/lang/Object;
    instance-of v13, v10, Ljava/lang/Number;

    if-eqz v13, :cond_11

    move-object v13, v10

    check-cast v13, Ljava/lang/Number;

    .line 1530
    .local v13, "alphaNum":Ljava/lang/Number;
    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .line 1531
    .local v14, "alphaDur":J
    const-wide/16 v16, 0x0

    cmp-long v16, v14, v16

    if-lez v16, :cond_10

    .line 1532
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    .end local v1    # "calcName":Ljava/lang/String;
    .end local v2    # "input":Ljava/lang/Object;
    .local v16, "calcName":Ljava/lang/String;
    .local v17, "input":Ljava/lang/Object;
    long-to-double v1, v14

    div-double/2addr v1, v11

    .line 1535
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    move/from16 v18, v3

    move-object/from16 v19, v4

    .end local v3    # "isRecents":Z
    .end local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .local v18, "isRecents":Z
    .local v19, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    const-wide/16 v3, 0x2d

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 1532
    const-string v2, "setWindowAlphaDuration"

    invoke-static {v0, v2, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 1531
    .end local v16    # "calcName":Ljava/lang/String;
    .end local v17    # "input":Ljava/lang/Object;
    .end local v18    # "isRecents":Z
    .end local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v1    # "calcName":Ljava/lang/String;
    .restart local v2    # "input":Ljava/lang/Object;
    .restart local v3    # "isRecents":Z
    .restart local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    :cond_10
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    .end local v1    # "calcName":Ljava/lang/String;
    .end local v2    # "input":Ljava/lang/Object;
    .end local v3    # "isRecents":Z
    .end local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v16    # "calcName":Ljava/lang/String;
    .restart local v17    # "input":Ljava/lang/Object;
    .restart local v18    # "isRecents":Z
    .restart local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    goto :goto_8

    .line 1529
    .end local v13    # "alphaNum":Ljava/lang/Number;
    .end local v14    # "alphaDur":J
    .end local v16    # "calcName":Ljava/lang/String;
    .end local v17    # "input":Ljava/lang/Object;
    .end local v18    # "isRecents":Z
    .end local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v1    # "calcName":Ljava/lang/String;
    .restart local v2    # "input":Ljava/lang/Object;
    .restart local v3    # "isRecents":Z
    .restart local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    :cond_11
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    .end local v1    # "calcName":Ljava/lang/String;
    .end local v2    # "input":Ljava/lang/Object;
    .end local v3    # "isRecents":Z
    .end local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v16    # "calcName":Ljava/lang/String;
    .restart local v17    # "input":Ljava/lang/Object;
    .restart local v18    # "isRecents":Z
    .restart local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    goto :goto_8

    .line 1527
    .end local v10    # "alphaDurObj":Ljava/lang/Object;
    .end local v16    # "calcName":Ljava/lang/String;
    .end local v17    # "input":Ljava/lang/Object;
    .end local v18    # "isRecents":Z
    .end local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v1    # "calcName":Ljava/lang/String;
    .restart local v2    # "input":Ljava/lang/Object;
    .restart local v3    # "isRecents":Z
    .restart local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    :cond_12
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    .line 1539
    .end local v1    # "calcName":Ljava/lang/String;
    .end local v2    # "input":Ljava/lang/Object;
    .end local v3    # "isRecents":Z
    .end local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v16    # "calcName":Ljava/lang/String;
    .restart local v17    # "input":Ljava/lang/Object;
    .restart local v18    # "isRecents":Z
    .restart local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    :goto_8
    return-void

    .line 1520
    .end local v7    # "springInterp":Lio/orvex/oneui/xposed/genie/CpiSpringInterpolator;
    .end local v8    # "springDurationMs":J
    .end local v11    # "speed":D
    .end local v16    # "calcName":Ljava/lang/String;
    .end local v17    # "input":Ljava/lang/Object;
    .end local v18    # "isRecents":Z
    .end local v19    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v1    # "calcName":Ljava/lang/String;
    .restart local v2    # "input":Ljava/lang/Object;
    .restart local v3    # "isRecents":Z
    .restart local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    :cond_13
    return-void

    .line 1486
    .end local v2    # "input":Ljava/lang/Object;
    .end local v3    # "isRecents":Z
    .end local v4    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v5    # "opening":Z
    .end local v6    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    :cond_14
    move-object/from16 v16, v1

    .line 1487
    .end local v1    # "calcName":Ljava/lang/String;
    .restart local v16    # "calcName":Ljava/lang/String;
    :goto_9
    return-void

    .line 1483
    .end local v16    # "calcName":Ljava/lang/String;
    :cond_15
    :goto_a
    return-void
.end method

.method private static asNonEmptyRect(Ljava/lang/Object;)Landroid/graphics/Rect;
    .locals 2
    .param p0, "obj"    # Ljava/lang/Object;

    .line 3323
    instance-of v0, p0, Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/graphics/Rect;

    .local v0, "r":Landroid/graphics/Rect;
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .end local v0    # "r":Landroid/graphics/Rect;
    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static asView(Ljava/lang/Object;)Landroid/view/View;
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;

    .line 3544
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/view/View;

    .local v0, "v":Landroid/view/View;
    goto :goto_0

    .end local v0    # "v":Landroid/view/View;
    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static captureBitmapOnce(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Landroid/graphics/Bitmap;
    .locals 5
    .param p0, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .param p1, "leash"    # Landroid/view/SurfaceControl;
    .param p2, "sourceCrop"    # Landroid/graphics/Rect;
    .param p3, "childrenOnly"    # Z
    .param p4, "scale"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2899
    invoke-static {p1, p2, p3, p4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->invokeCaptureLayers(Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Ljava/lang/Object;

    move-result-object v0

    .line 2900
    .local v0, "screenshotBuffer":Ljava/lang/Object;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2901
    return-object v1

    .line 2903
    :cond_0
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containsSecureLayersMethod:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 2904
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containsSecureLayersMethod:Ljava/lang/reflect/Method;

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2905
    .local v2, "sec":Ljava/lang/Object;
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2906
    invoke-virtual {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetCapture()V

    .line 2907
    const/4 v3, 0x1

    iput-boolean v3, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    .line 2908
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->closeHardwareBufferSafe(Ljava/lang/Object;)V

    .line 2909
    return-object v1

    .line 2914
    .end local v2    # "sec":Ljava/lang/Object;
    :cond_1
    :try_start_0
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asBitmapMethod:Ljava/lang/reflect/Method;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2916
    .local v2, "bmpObj":Ljava/lang/Object;
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->closeHardwareBufferSafe(Ljava/lang/Object;)V

    .line 2917
    nop

    .line 2918
    instance-of v3, v2, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    move-object v3, v2

    check-cast v3, Landroid/graphics/Bitmap;

    .line 2919
    .local v3, "bmp":Landroid/graphics/Bitmap;
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    if-lez v4, :cond_2

    .line 2920
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-lez v4, :cond_2

    .line 2921
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_2

    .line 2922
    return-object v3

    .line 2924
    .end local v3    # "bmp":Landroid/graphics/Bitmap;
    :cond_2
    return-object v1

    .line 2916
    .end local v2    # "bmpObj":Ljava/lang/Object;
    :catchall_0
    move-exception v1

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->closeHardwareBufferSafe(Ljava/lang/Object;)V

    .line 2917
    throw v1
.end method

.method private static captureLeashIntoSession(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;ILandroid/graphics/Rect;ZFFJILjava/lang/ref/WeakReference;)V
    .locals 17
    .param p0, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .param p1, "captureLeash"    # Landroid/view/SurfaceControl;
    .param p2, "origLeash"    # Landroid/view/SurfaceControl;
    .param p3, "taskId"    # I
    .param p4, "sourceCrop"    # Landroid/graphics/Rect;
    .param p5, "opening"    # Z
    .param p6, "windowAlpha"    # F
    .param p7, "progress"    # F
    .param p8, "nowNs"    # J
    .param p10, "expectedGen"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;",
            "Landroid/view/SurfaceControl;",
            "Landroid/view/SurfaceControl;",
            "I",
            "Landroid/graphics/Rect;",
            "ZFFJI",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 2727
    .local p11, "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move/from16 v4, p10

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_28

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asBitmapMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_28

    if-eqz v3, :cond_28

    .line 2730
    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27

    if-eqz v2, :cond_27

    .line 2732
    invoke-virtual {v2}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_26

    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-eq v0, v4, :cond_0

    move-object/from16 v14, p2

    move/from16 v13, p3

    goto/16 :goto_13

    .line 2737
    :cond_0
    :try_start_0
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-static {v0, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->computeCaptureScale(II)F

    move-result v0

    move v5, v0

    .line 2738
    .local v5, "fullScale":F
    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v0

    move v6, v0

    .line 2739
    .local v6, "hadValidBmp":Z
    const/4 v7, 0x1

    .line 2740
    .local v7, "useChildrenOnly":Z
    const/4 v8, 0x4

    .line 2741
    .local v8, "quality":I
    const/4 v9, 0x1

    .line 2743
    .local v9, "opaque":Z
    const/4 v0, 0x0

    const/4 v10, 0x1

    if-eqz p5, :cond_12

    .line 2746
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v11

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v12

    invoke-static {v11, v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->computeProbeScale(II)F

    move-result v11

    .line 2747
    .local v11, "probeScale":F
    nop

    .line 2748
    invoke-static {v1, v2, v3, v10, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureBitmapOnce(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 2749
    .local v12, "probeBmp":Landroid/graphics/Bitmap;
    iget-boolean v13, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    if-nez v13, :cond_10

    iget v13, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eq v13, v4, :cond_1

    goto/16 :goto_6

    .line 2755
    :cond_1
    const/4 v13, 0x0

    .line 2756
    .local v13, "analysis":I
    if-eqz v12, :cond_3

    .line 2758
    :try_start_1
    invoke-static {v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->analyzeCapturedBitmap(Landroid/graphics/Bitmap;)I

    move-result v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v13, v14

    .line 2760
    :try_start_2
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v14

    if-nez v14, :cond_3

    .line 2761
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 2760
    :catchall_0
    move-exception v0

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v10

    if-nez v10, :cond_2

    .line 2761
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 2763
    :cond_2
    nop

    .end local p0    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local p1    # "captureLeash":Landroid/view/SurfaceControl;
    .end local p2    # "origLeash":Landroid/view/SurfaceControl;
    .end local p3    # "taskId":I
    .end local p4    # "sourceCrop":Landroid/graphics/Rect;
    .end local p5    # "opening":Z
    .end local p6    # "windowAlpha":F
    .end local p7    # "progress":F
    .end local p8    # "nowNs":J
    .end local p10    # "expectedGen":I
    .end local p11    # "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    throw v0

    .line 2765
    .restart local p0    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local p1    # "captureLeash":Landroid/view/SurfaceControl;
    .restart local p2    # "origLeash":Landroid/view/SurfaceControl;
    .restart local p3    # "taskId":I
    .restart local p4    # "sourceCrop":Landroid/graphics/Rect;
    .restart local p5    # "opening":Z
    .restart local p6    # "windowAlpha":F
    .restart local p7    # "progress":F
    .restart local p8    # "nowNs":J
    .restart local p10    # "expectedGen":I
    .restart local p11    # "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    :cond_3
    :goto_0
    and-int/lit8 v8, v13, 0x7

    .line 2767
    if-nez v8, :cond_9

    iget-boolean v14, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-nez v14, :cond_9

    sget-object v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    if-eqz v14, :cond_9

    .line 2770
    nop

    .line 2771
    invoke-static {v1, v2, v3, v0, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureBitmapOnce(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Landroid/graphics/Bitmap;

    move-result-object v14

    .line 2772
    .local v14, "directProbe":Landroid/graphics/Bitmap;
    iget-boolean v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    if-nez v15, :cond_7

    iget v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-eq v15, v4, :cond_4

    goto :goto_1

    .line 2778
    :cond_4
    if-eqz v14, :cond_9

    .line 2781
    :try_start_3
    invoke-static {v14}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->analyzeCapturedBitmap(Landroid/graphics/Bitmap;)I

    move-result v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2783
    .local v15, "directAnalysis":I
    :try_start_4
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v16

    if-nez v16, :cond_5

    .line 2784
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 2787
    :cond_5
    and-int/lit8 v0, v15, 0x7

    .line 2788
    .local v0, "directQuality":I
    if-le v0, v8, :cond_9

    .line 2789
    const/4 v7, 0x0

    .line 2790
    move v13, v15

    .line 2791
    move v8, v0

    goto :goto_2

    .line 2783
    .end local v0    # "directQuality":I
    .end local v15    # "directAnalysis":I
    :catchall_1
    move-exception v0

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v10

    if-nez v10, :cond_6

    .line 2784
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 2786
    :cond_6
    nop

    .end local p0    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local p1    # "captureLeash":Landroid/view/SurfaceControl;
    .end local p2    # "origLeash":Landroid/view/SurfaceControl;
    .end local p3    # "taskId":I
    .end local p4    # "sourceCrop":Landroid/graphics/Rect;
    .end local p5    # "opening":Z
    .end local p6    # "windowAlpha":F
    .end local p7    # "progress":F
    .end local p8    # "nowNs":J
    .end local p10    # "expectedGen":I
    .end local p11    # "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    throw v0

    .line 2773
    .restart local p0    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local p1    # "captureLeash":Landroid/view/SurfaceControl;
    .restart local p2    # "origLeash":Landroid/view/SurfaceControl;
    .restart local p3    # "taskId":I
    .restart local p4    # "sourceCrop":Landroid/graphics/Rect;
    .restart local p5    # "opening":Z
    .restart local p6    # "windowAlpha":F
    .restart local p7    # "progress":F
    .restart local p8    # "nowNs":J
    .restart local p10    # "expectedGen":I
    .restart local p11    # "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    :cond_7
    :goto_1
    if-eqz v14, :cond_8

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_8

    .line 2774
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 2776
    :cond_8
    return-void

    .line 2796
    .end local v14    # "directProbe":Landroid/graphics/Bitmap;
    :cond_9
    :goto_2
    if-eqz v8, :cond_e

    if-ne v8, v10, :cond_a

    goto :goto_4

    .line 2804
    :cond_a
    if-eqz v6, :cond_b

    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapQuality:I

    if-ge v8, v0, :cond_b

    .line 2805
    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    add-int/2addr v0, v10

    iput v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    .line 2806
    return-void

    .line 2808
    :cond_b
    if-eqz v6, :cond_c

    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapQuality:I

    if-ne v8, v0, :cond_c

    iget-boolean v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    if-nez v0, :cond_c

    .line 2810
    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    add-int/2addr v0, v10

    iput v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    .line 2811
    return-void

    .line 2813
    :cond_c
    and-int/lit8 v0, v13, 0x8

    if-eqz v0, :cond_d

    move v0, v10

    goto :goto_3

    :cond_d
    const/4 v0, 0x0

    :goto_3
    move v9, v0

    goto :goto_7

    .line 2797
    :cond_e
    :goto_4
    if-nez v6, :cond_f

    .line 2798
    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    add-int/2addr v0, v10

    iput v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    goto :goto_5

    .line 2800
    :cond_f
    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    add-int/2addr v0, v10

    iput v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    .line 2802
    :goto_5
    return-void

    .line 2750
    .end local v13    # "analysis":I
    :cond_10
    :goto_6
    if-eqz v12, :cond_11

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 2751
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 2753
    :cond_11
    return-void

    .line 2816
    .end local v11    # "probeScale":F
    .end local v12    # "probeBmp":Landroid/graphics/Bitmap;
    :cond_12
    :goto_7
    iget v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-ne v0, v4, :cond_25

    invoke-virtual {v2}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-nez v0, :cond_13

    move-object/from16 v14, p2

    move/from16 v13, p3

    goto/16 :goto_f

    .line 2821
    :cond_13
    invoke-static {v1, v2, v3, v7, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureBitmapOnce(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2823
    .local v0, "bmp":Landroid/graphics/Bitmap;
    iget-boolean v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    if-nez v11, :cond_23

    iget v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-eq v11, v4, :cond_14

    move-object/from16 v14, p2

    move/from16 v13, p3

    goto/16 :goto_d

    .line 2829
    :cond_14
    if-nez v0, :cond_17

    if-nez p5, :cond_17

    iget-boolean v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-nez v11, :cond_17

    sget-object v11, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    if-eqz v11, :cond_17

    .line 2833
    const/4 v11, 0x0

    invoke-static {v1, v2, v3, v11, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureBitmapOnce(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Landroid/graphics/Bitmap;

    move-result-object v12

    move-object v0, v12

    .line 2834
    iget-boolean v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    if-nez v11, :cond_15

    iget v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-eq v11, v4, :cond_17

    .line 2835
    :cond_15
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v10

    if-nez v10, :cond_16

    .line 2836
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 2838
    :cond_16
    return-void

    .line 2841
    :cond_17
    if-nez v0, :cond_19

    .line 2842
    if-nez v6, :cond_18

    .line 2843
    iget v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    add-int/2addr v11, v10

    iput v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    .line 2845
    :cond_18
    return-void

    .line 2848
    :cond_19
    iget v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-eq v11, v4, :cond_1b

    .line 2849
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v10

    if-nez v10, :cond_1a

    .line 2850
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 2852
    :cond_1a
    return-void

    .line 2856
    :cond_1b
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    .line 2857
    .local v11, "readyNs":J
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    iput v13, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapScaleX:F

    .line 2858
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    iput v13, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapScaleY:F

    .line 2859
    iput v8, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapQuality:I

    .line 2860
    iput-boolean v9, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapOpaque:Z

    .line 2861
    new-instance v13, Ljava/lang/ref/WeakReference;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    move-object/from16 v14, p2

    :try_start_5
    invoke-direct {v13, v14}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v13, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedLeash:Ljava/lang/ref/WeakReference;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 2862
    move/from16 v13, p3

    :try_start_6
    iput v13, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedTaskId:I

    .line 2863
    iput-wide v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureNs:J

    .line 2864
    iget v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureCount:I

    add-int/2addr v15, v10

    iput v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureCount:I

    .line 2865
    const/4 v15, 0x0

    iput v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    .line 2867
    if-nez v6, :cond_1e

    .line 2868
    iput-wide v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapFirstReadyNs:J

    .line 2869
    iget-boolean v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShown:Z

    if-nez v15, :cond_1d

    if-eqz p5, :cond_1c

    const v15, 0x3e19999a    # 0.15f

    cmpl-float v15, p6, v15

    if-lez v15, :cond_1c

    goto :goto_8

    :cond_1c
    const/4 v15, 0x0

    goto :goto_9

    :cond_1d
    :goto_8
    move v15, v10

    :goto_9
    iput-boolean v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lateBitmapReveal:Z

    goto :goto_a

    .line 2871
    :cond_1e
    if-eqz p5, :cond_1f

    .line 2872
    iget v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    add-int/2addr v15, v10

    iput v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    .line 2875
    :cond_1f
    :goto_a
    if-eqz p5, :cond_21

    .line 2876
    const/4 v15, 0x4

    if-ge v8, v15, :cond_20

    goto :goto_b

    :cond_20
    const/4 v10, 0x0

    :goto_b
    iput-boolean v10, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    goto :goto_c

    .line 2878
    :cond_21
    const/4 v15, 0x0

    iput-boolean v15, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    .line 2880
    :goto_c
    iput-object v0, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    .line 2882
    if-eqz p11, :cond_22

    .line 2883
    invoke-virtual/range {p11 .. p11}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/View;

    .line 2884
    .local v10, "cv":Landroid/view/View;
    if-eqz v10, :cond_22

    invoke-virtual {v10}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v15

    if-eqz v15, :cond_22

    .line 2885
    invoke-virtual {v10}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 2890
    .end local v0    # "bmp":Landroid/graphics/Bitmap;
    .end local v5    # "fullScale":F
    .end local v6    # "hadValidBmp":Z
    .end local v7    # "useChildrenOnly":Z
    .end local v8    # "quality":I
    .end local v9    # "opaque":Z
    .end local v10    # "cv":Landroid/view/View;
    .end local v11    # "readyNs":J
    :cond_22
    goto :goto_12

    .line 2888
    :catchall_2
    move-exception v0

    goto :goto_10

    .line 2823
    .restart local v0    # "bmp":Landroid/graphics/Bitmap;
    .restart local v5    # "fullScale":F
    .restart local v6    # "hadValidBmp":Z
    .restart local v7    # "useChildrenOnly":Z
    .restart local v8    # "quality":I
    .restart local v9    # "opaque":Z
    :cond_23
    move-object/from16 v14, p2

    move/from16 v13, p3

    .line 2824
    :goto_d
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v10

    if-nez v10, :cond_24

    .line 2825
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_e

    .line 2888
    .end local v0    # "bmp":Landroid/graphics/Bitmap;
    .end local v5    # "fullScale":F
    .end local v6    # "hadValidBmp":Z
    .end local v7    # "useChildrenOnly":Z
    .end local v8    # "quality":I
    .end local v9    # "opaque":Z
    :catchall_3
    move-exception v0

    goto :goto_11

    .line 2827
    .restart local v0    # "bmp":Landroid/graphics/Bitmap;
    .restart local v5    # "fullScale":F
    .restart local v6    # "hadValidBmp":Z
    .restart local v7    # "useChildrenOnly":Z
    .restart local v8    # "quality":I
    .restart local v9    # "opaque":Z
    :cond_24
    :goto_e
    return-void

    .line 2816
    .end local v0    # "bmp":Landroid/graphics/Bitmap;
    :cond_25
    move-object/from16 v14, p2

    move/from16 v13, p3

    .line 2817
    :goto_f
    return-void

    .line 2888
    .end local v5    # "fullScale":F
    .end local v6    # "hadValidBmp":Z
    .end local v7    # "useChildrenOnly":Z
    .end local v8    # "quality":I
    .end local v9    # "opaque":Z
    :catchall_4
    move-exception v0

    move-object/from16 v14, p2

    :goto_10
    move/from16 v13, p3

    .line 2889
    .local v0, "t":Ljava/lang/Throwable;
    :goto_11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ScreenCaptureInternal.captureLayers skipped: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lio/orvex/oneui/xposed/XLog;->d(Ljava/lang/String;)V

    .line 2891
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_12
    return-void

    .line 2732
    :cond_26
    move-object/from16 v14, p2

    move/from16 v13, p3

    goto :goto_13

    .line 2730
    :cond_27
    move-object/from16 v14, p2

    move/from16 v13, p3

    goto :goto_13

    .line 2727
    :cond_28
    move-object/from16 v14, p2

    move/from16 v13, p3

    .line 2734
    :goto_13
    return-void
.end method

.method private static clamp(DDD)D
    .locals 2
    .param p0, "val"    # D
    .param p2, "min"    # D
    .param p4, "max"    # D

    .line 3571
    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method private static clamp(FFF)F
    .locals 1
    .param p0, "val"    # F
    .param p1, "min"    # F
    .param p2, "max"    # F

    .line 3567
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private static clampInt(III)I
    .locals 1
    .param p0, "val"    # I
    .param p1, "min"    # I
    .param p2, "max"    # I

    .line 3563
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static clearContainerPose(Landroid/view/View;)V
    .locals 5
    .param p0, "containerView"    # Landroid/view/View;

    .line 3219
    if-nez p0, :cond_0

    .line 3220
    return-void

    .line 3222
    :cond_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->VIEW_POSES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;

    .line 3223
    .local v0, "removed":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    if-eqz v0, :cond_4

    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    if-eqz v1, :cond_4

    .line 3224
    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-object v1, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 3225
    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-object v1, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    .line 3226
    :cond_1
    move-object v1, v2

    :goto_0
    nop

    .line 3227
    .local v1, "bound":Landroid/view/View;
    if-ne v1, p0, :cond_2

    .line 3228
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iput-object v2, v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    .line 3230
    :cond_2
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-object v3, v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_3

    .line 3231
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-object v3, v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    goto :goto_1

    .line 3232
    :cond_3
    move-object v3, v2

    :goto_1
    nop

    .line 3233
    .local v3, "clipDisabled":Landroid/view/View;
    if-ne v3, p0, :cond_4

    .line 3234
    iget-object v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iput-object v2, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    .line 3237
    .end local v1    # "bound":Landroid/view/View;
    .end local v3    # "clipDisabled":Landroid/view/View;
    :cond_4
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->setRenderNodeClipToBounds(Landroid/view/View;Z)V

    .line 3238
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 3239
    .local v1, "origContainerClip":Ljava/lang/Boolean;
    if-eqz v1, :cond_5

    .line 3240
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    .line 3242
    :cond_5
    if-eqz v0, :cond_6

    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgView:Landroid/view/View;

    if-eqz v2, :cond_6

    .line 3243
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgView:Landroid/view/View;

    goto :goto_2

    .line 3244
    :cond_6
    const-string v2, "getBackgroundView"

    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    :goto_2
    nop

    .line 3245
    .local v2, "bgView":Landroid/view/View;
    if-eqz v2, :cond_7

    .line 3246
    sget-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    .line 3247
    .local v3, "origBgClip":Ljava/lang/Boolean;
    if-eqz v3, :cond_7

    .line 3248
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setClipToOutline(Z)V

    .line 3251
    .end local v3    # "origBgClip":Ljava/lang/Boolean;
    :cond_7
    if-eqz v0, :cond_8

    .line 3252
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 3254
    :cond_8
    return-void
.end method

.method private static clearPlayerContainerPose(Ljava/lang/Object;)V
    .locals 2
    .param p0, "player"    # Ljava/lang/Object;

    .line 3205
    if-nez p0, :cond_0

    .line 3206
    return-void

    .line 3208
    :cond_0
    const-string v0, "getContainerView"

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 3209
    .local v0, "containerView":Landroid/view/View;
    if-eqz v0, :cond_1

    .line 3210
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearContainerPose(Landroid/view/View;)V

    .line 3212
    :cond_1
    const-string v1, "containerWidgetView"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 3213
    .local v1, "widgetContainer":Landroid/view/View;
    if-eqz v1, :cond_2

    .line 3214
    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearContainerPose(Landroid/view/View;)V

    .line 3216
    :cond_2
    return-void
.end method

.method private static clearPlayerPoseAndState(Ljava/lang/Object;)V
    .locals 2
    .param p0, "player"    # Ljava/lang/Object;

    .line 3192
    if-nez p0, :cond_0

    .line 3193
    return-void

    .line 3195
    :cond_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 3196
    .local v0, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v0, :cond_1

    .line 3197
    const/4 v1, 0x0

    iput-boolean v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    .line 3198
    const/4 v1, 0x0

    iput-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    .line 3199
    iput-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    .line 3201
    :cond_1
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerContainerPose(Ljava/lang/Object;)V

    .line 3202
    return-void
.end method

.method private static cloneSurfaceControl(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl;
    .locals 6
    .param p0, "src"    # Landroid/view/SurfaceControl;

    .line 649
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 653
    :cond_0
    :try_start_0
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyCtor:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 654
    .local v1, "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    const-string v2, "iOneUiCapture"

    if-eqz v1, :cond_1

    .line 655
    :try_start_1
    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/SurfaceControl;

    .line 656
    .local v3, "copy":Landroid/view/SurfaceControl;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 657
    return-object v3

    .line 660
    .end local v3    # "copy":Landroid/view/SurfaceControl;
    :cond_1
    sget-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlEmptyCtor:Ljava/lang/reflect/Constructor;

    .line 661
    .local v3, "empty":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    sget-object v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyFromMethod:Ljava/lang/reflect/Method;

    .line 662
    .local v4, "copyFrom":Ljava/lang/reflect/Method;
    if-eqz v3, :cond_2

    if-eqz v4, :cond_2

    .line 663
    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/SurfaceControl;

    .line 664
    .local v5, "copy":Landroid/view/SurfaceControl;
    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 665
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    .line 666
    return-object v5

    .line 670
    .end local v1    # "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    .end local v3    # "empty":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    .end local v4    # "copyFrom":Ljava/lang/reflect/Method;
    .end local v5    # "copy":Landroid/view/SurfaceControl;
    :cond_2
    goto :goto_0

    .line 669
    :catchall_0
    move-exception v1

    .line 671
    :goto_0
    return-object v0

    .line 650
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static closeHardwareBufferSafe(Ljava/lang/Object;)V
    .locals 3
    .param p0, "screenshotBuffer"    # Ljava/lang/Object;

    .line 2951
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getHardwareBufferMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    .line 2955
    :cond_0
    :try_start_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getHardwareBufferMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2956
    .local v0, "hbObj":Ljava/lang/Object;
    instance-of v1, v0, Landroid/hardware/HardwareBuffer;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/hardware/HardwareBuffer;

    .local v1, "hb":Landroid/hardware/HardwareBuffer;
    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->isClosed()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2957
    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2960
    .end local v0    # "hbObj":Ljava/lang/Object;
    .end local v1    # "hb":Landroid/hardware/HardwareBuffer;
    :cond_1
    goto :goto_0

    .line 2959
    :catchall_0
    move-exception v0

    .line 2961
    :goto_0
    return-void

    .line 2952
    :cond_2
    :goto_1
    return-void
.end method

.method private static computeCaptureScale(II)F
    .locals 4
    .param p0, "width"    # I
    .param p1, "height"    # I

    .line 2517
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2518
    .local v0, "minDim":I
    const v1, 0x3f0ccccd    # 0.55f

    if-gtz v0, :cond_0

    .line 2519
    return v1

    .line 2521
    :cond_0
    const/high16 v2, 0x44070000    # 540.0f

    int-to-float v3, v0

    div-float/2addr v2, v3

    const v3, 0x3ea3d70a    # 0.32f

    invoke-static {v2, v3, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v1

    return v1
.end method

.method private static computeGenieDroplet(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;FZJLio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;)F
    .locals 9
    .param p0, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .param p1, "progress"    # F
    .param p2, "opening"    # Z
    .param p3, "time"    # J
    .param p5, "config"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    .line 3362
    if-eqz p2, :cond_0

    move v0, p1

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 3363
    .local v0, "phase":F
    :goto_0
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v0, v1

    if-lez v1, :cond_4

    const v1, 0x3f7fbe77    # 0.999f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_1

    move v4, p2

    move-wide v5, p3

    goto :goto_3

    .line 3366
    :cond_1
    iget-object v1, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->radiusTiming:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;

    .line 3368
    .local v1, "previous":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    if-eqz v1, :cond_2

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;->opening:Z

    if-ne v2, p2, :cond_2

    iget-wide v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;->last:J

    sub-long v2, p3, v2

    const-wide/32 v4, 0xee6b280

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    .line 3371
    move-object v2, v1

    move v4, p2

    move-wide v5, p3

    .local v2, "running":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    goto :goto_1

    .line 3373
    .end local v2    # "running":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    :cond_2
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;

    move-wide v7, p3

    move v4, p2

    move-wide v5, p3

    .end local p2    # "opening":Z
    .end local p3    # "time":J
    .local v4, "opening":Z
    .local v5, "time":J
    invoke-direct/range {v3 .. v8}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;-><init>(ZJJ)V

    move-object v2, v3

    .line 3374
    .restart local v2    # "running":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    iput-object v2, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->radiusTiming:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;

    .line 3376
    :goto_1
    iput-wide v5, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;->last:J

    .line 3377
    iget-wide p2, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;->start:J

    sub-long p3, v5, p2

    long-to-float p2, p3

    const p3, 0x358637bd    # 1.0E-6f

    mul-float/2addr p2, p3

    .line 3378
    .local p2, "elapsedMs":F
    if-eqz v4, :cond_3

    .line 3379
    const-wide p3, 0x3fceb851eb851eb8L    # 0.24

    iget-wide v7, p5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->openResponse:D

    div-double/2addr p3, v7

    goto :goto_2

    .line 3380
    :cond_3
    const-wide p3, 0x3fd5810624dd2f1bL    # 0.336

    iget-wide v7, p5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closeResponse:D

    div-double/2addr p3, v7

    :goto_2
    double-to-float p3, p3

    .line 3381
    .local p3, "speed":F
    invoke-static {p1, v4, p2, p3}, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->droplet(FZFF)F

    move-result p4

    return p4

    .line 3363
    .end local v1    # "previous":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    .end local v2    # "running":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;
    .end local v4    # "opening":Z
    .end local v5    # "time":J
    .local p2, "opening":Z
    .local p3, "time":J
    :cond_4
    move v4, p2

    move-wide v5, p3

    .line 3364
    .end local p2    # "opening":Z
    .end local p3    # "time":J
    .restart local v4    # "opening":Z
    .restart local v5    # "time":J
    :goto_3
    const/4 p2, 0x0

    return p2
.end method

.method private static computeProbeScale(II)F
    .locals 4
    .param p0, "width"    # I
    .param p1, "height"    # I

    .line 2525
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2526
    .local v0, "minDim":I
    if-gtz v0, :cond_0

    .line 2527
    const v1, 0x3d23d70a    # 0.04f

    return v1

    .line 2529
    :cond_0
    const/high16 v1, 0x42400000    # 48.0f

    int-to-float v2, v0

    div-float/2addr v1, v2

    const v2, 0x3ccccccd    # 0.025f

    const v3, 0x3dcccccd    # 0.1f

    invoke-static {v1, v2, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v1

    return v1
.end method

.method private static disableContainerOutlineClipping(Landroid/view/View;Landroid/view/View;)V
    .locals 4
    .param p0, "containerView"    # Landroid/view/View;
    .param p1, "bgView"    # Landroid/view/View;

    .line 3144
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    monitor-enter v0

    .line 3145
    :try_start_0
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3146
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/view/View;->getClipToOutline()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3148
    :cond_0
    if-eqz p1, :cond_1

    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 3149
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ORIG_CLIP_OUTLINE:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/view/View;->getClipToOutline()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3151
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3152
    invoke-virtual {p0}, Landroid/view/View;->getClipToOutline()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 3153
    invoke-virtual {p0, v1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 3155
    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getClipToOutline()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3156
    invoke-virtual {p1, v1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 3158
    :cond_3
    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->setRenderNodeClipToBounds(Landroid/view/View;Z)V

    .line 3159
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 3160
    .local v0, "vg":Landroid/view/ViewGroup;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 3161
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 3163
    :cond_4
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 3164
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 3167
    .end local v0    # "vg":Landroid/view/ViewGroup;
    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 3168
    .local v0, "parent":Landroid/view/ViewParent;
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_7

    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    .line 3169
    .local v2, "parentGroup":Landroid/view/ViewGroup;
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 3170
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 3172
    :cond_6
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 3173
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 3176
    .end local v2    # "parentGroup":Landroid/view/ViewGroup;
    :cond_7
    return-void

    .line 3151
    .end local v0    # "parent":Landroid/view/ViewParent;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static ensureAppWindowCaptured(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/View;ZFFIIJ)V
    .locals 28
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .param p2, "containerView"    # Landroid/view/View;
    .param p3, "opening"    # Z
    .param p4, "progress"    # F
    .param p5, "windowAlpha"    # F
    .param p6, "boundsW"    # I
    .param p7, "boundsH"    # I
    .param p8, "nowNs"    # J

    .line 2542
    move-object/from16 v0, p1

    move-object/from16 v12, p2

    move/from16 v11, p3

    move-wide/from16 v13, p8

    iget-boolean v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    if-nez v1, :cond_24

    iget-boolean v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureInFlight:Z

    if-nez v1, :cond_24

    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersMethod:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    move-object/from16 v15, p0

    goto/16 :goto_10

    .line 2545
    :cond_0
    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    .line 2546
    .local v1, "hasBmp":Z
    :goto_0
    iget-boolean v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    if-eqz v4, :cond_2

    if-eqz v1, :cond_2

    .line 2547
    return-void

    .line 2552
    :cond_2
    const-wide/32 v4, 0x2625a00

    const/4 v6, 0x6

    const-wide/16 v7, 0x0

    if-eqz v11, :cond_e

    .line 2553
    if-nez v1, :cond_7

    .line 2554
    const v9, 0x3f59999a    # 0.85f

    cmpl-float v9, p4, v9

    if-gez v9, :cond_6

    iget v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    if-lt v9, v6, :cond_3

    goto :goto_2

    .line 2558
    :cond_3
    const v6, 0x3d75c28f    # 0.06f

    cmpg-float v6, p4, v6

    if-gez v6, :cond_4

    .line 2559
    const-wide/32 v4, 0xf42400

    goto :goto_1

    .line 2560
    :cond_4
    nop

    :goto_1
    nop

    .line 2561
    .local v4, "minRetryNs":J
    iget-wide v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    cmp-long v6, v9, v7

    if-eqz v6, :cond_5

    iget-wide v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    sub-long v6, v13, v6

    cmp-long v6, v6, v4

    if-gez v6, :cond_5

    .line 2563
    return-void

    .line 2565
    .end local v4    # "minRetryNs":J
    :cond_5
    goto/16 :goto_7

    .line 2556
    :cond_6
    :goto_2
    return-void

    .line 2566
    :cond_7
    iget v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapQuality:I

    const v5, 0x3f4ccccd    # 0.8f

    const/4 v6, 0x2

    if-gt v4, v6, :cond_8

    cmpg-float v4, p4, v5

    if-gez v4, :cond_8

    iget v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    const/4 v9, 0x4

    if-ge v4, v9, :cond_8

    move v4, v2

    goto :goto_3

    :cond_8
    move v4, v3

    .line 2569
    .local v4, "upgradeUniform":Z
    :goto_3
    iget v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapQuality:I

    const/4 v10, 0x3

    if-ne v9, v10, :cond_9

    cmpg-float v5, p4, v5

    if-gez v5, :cond_9

    iget v5, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->openRefreshCount:I

    if-ge v5, v6, :cond_9

    move v5, v2

    goto :goto_4

    :cond_9
    move v5, v3

    .line 2572
    .local v5, "upgradeSplash":Z
    :goto_4
    iget-boolean v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    if-nez v6, :cond_a

    if-nez v4, :cond_a

    if-nez v5, :cond_a

    .line 2573
    return-void

    .line 2575
    :cond_a
    if-eqz v5, :cond_b

    .line 2576
    const-wide/32 v9, 0x4c4b400

    goto :goto_5

    .line 2577
    :cond_b
    const-wide/32 v9, 0x3473bc0

    :goto_5
    nop

    .line 2578
    .local v9, "minRefreshNs":J
    move-wide v15, v7

    iget-wide v7, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    cmp-long v6, v7, v15

    if-eqz v6, :cond_c

    iget-wide v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    sub-long v6, v13, v6

    cmp-long v6, v6, v9

    if-gez v6, :cond_c

    .line 2580
    return-void

    .line 2582
    :cond_c
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 2583
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->ensureInitialized()V

    .line 2584
    iget-object v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturePacer:Lio/orvex/oneui/xposed/util/FramePacer;

    .line 2586
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->getCaptureFps()I

    move-result v7

    .line 2587
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->getCapturePacingHz()F

    move-result v8

    .line 2584
    invoke-virtual {v6, v13, v14, v7, v8}, Lio/orvex/oneui/xposed/util/FramePacer;->ready(JIF)Z

    move-result v6

    if-nez v6, :cond_d

    .line 2588
    return-void

    .line 2591
    .end local v4    # "upgradeUniform":Z
    .end local v5    # "upgradeSplash":Z
    .end local v9    # "minRefreshNs":J
    :cond_d
    goto :goto_7

    .line 2593
    :cond_e
    move-wide v15, v7

    if-nez v1, :cond_11

    .line 2594
    const v7, 0x3e19999a    # 0.15f

    cmpg-float v7, p4, v7

    if-lez v7, :cond_10

    iget v7, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderRetryCount:I

    if-lt v7, v6, :cond_f

    goto :goto_6

    .line 2598
    :cond_f
    iget-wide v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    cmp-long v6, v6, v15

    if-eqz v6, :cond_14

    iget-wide v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    sub-long v6, v13, v6

    cmp-long v4, v6, v4

    if-gez v4, :cond_14

    .line 2600
    return-void

    .line 2596
    :cond_10
    :goto_6
    return-void

    .line 2603
    :cond_11
    iget-boolean v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    if-nez v4, :cond_12

    .line 2604
    return-void

    .line 2606
    :cond_12
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_13

    .line 2607
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->ensureInitialized()V

    .line 2608
    iget-object v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturePacer:Lio/orvex/oneui/xposed/util/FramePacer;

    .line 2610
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->getCaptureFps()I

    move-result v5

    .line 2611
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->getCapturePacingHz()F

    move-result v6

    .line 2608
    invoke-virtual {v4, v13, v14, v5, v6}, Lio/orvex/oneui/xposed/util/FramePacer;->ready(JIF)Z

    move-result v4

    if-nez v4, :cond_14

    .line 2612
    return-void

    .line 2614
    :cond_13
    iget-wide v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    cmp-long v4, v4, v15

    if-eqz v4, :cond_14

    iget-wide v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    sub-long v4, v13, v4

    const-wide/32 v6, 0x1e84800

    cmp-long v4, v4, v6

    if-gez v4, :cond_14

    .line 2616
    return-void

    .line 2621
    :cond_14
    :goto_7
    move-object/from16 v15, p0

    invoke-static {v15, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v4

    .line 2622
    .local v4, "target":Ljava/lang/Object;
    if-nez v4, :cond_15

    .line 2623
    return-void

    .line 2625
    :cond_15
    const-string v5, "leash"

    invoke-static {v4, v5}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 2626
    .local v5, "leashObj":Ljava/lang/Object;
    instance-of v6, v5, Landroid/view/SurfaceControl;

    if-eqz v6, :cond_23

    move-object v6, v5

    check-cast v6, Landroid/view/SurfaceControl;

    .local v6, "leash":Landroid/view/SurfaceControl;
    invoke-virtual {v6}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v7

    if-nez v7, :cond_16

    move-object/from16 v22, v4

    move-object/from16 v16, v5

    goto/16 :goto_f

    .line 2629
    :cond_16
    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->extractTargetTaskId(Ljava/lang/Object;)I

    move-result v7

    .line 2631
    .local v7, "taskId":I
    iget-object v8, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedLeash:Ljava/lang/ref/WeakReference;

    if-eqz v8, :cond_17

    iget-object v8, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedLeash:Ljava/lang/ref/WeakReference;

    invoke-virtual {v8}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/SurfaceControl;

    goto :goto_8

    :cond_17
    const/4 v8, 0x0

    .line 2632
    .local v8, "prevLeash":Landroid/view/SurfaceControl;
    :goto_8
    if-eqz v8, :cond_19

    if-eq v8, v6, :cond_19

    .line 2633
    const/4 v10, -0x1

    if-eq v7, v10, :cond_18

    iget v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedTaskId:I

    if-eq v9, v10, :cond_18

    iget v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedTaskId:I

    if-eq v7, v9, :cond_18

    .line 2634
    iget-boolean v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShown:Z

    .line 2635
    .local v9, "wasShowingPlaceholder":Z
    invoke-virtual {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetCapture()V

    .line 2636
    iput-boolean v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShown:Z

    .line 2637
    const/4 v1, 0x0

    .line 2638
    .end local v9    # "wasShowingPlaceholder":Z
    move/from16 v17, v1

    goto :goto_9

    .line 2639
    :cond_18
    iput-boolean v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    .line 2643
    :cond_19
    move/from16 v17, v1

    .end local v1    # "hasBmp":Z
    .local v17, "hasBmp":Z
    :goto_9
    const-string v1, "localBounds"

    invoke-static {v4, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2644
    .local v1, "localBoundsObj":Ljava/lang/Object;
    const-string v9, "screenSpaceBounds"

    invoke-static {v4, v9}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 2645
    .local v9, "screenSpaceBoundsObj":Ljava/lang/Object;
    instance-of v10, v1, Landroid/graphics/Rect;

    if-eqz v10, :cond_1a

    move-object v10, v1

    check-cast v10, Landroid/graphics/Rect;

    .local v10, "r":Landroid/graphics/Rect;
    goto :goto_a

    .end local v10    # "r":Landroid/graphics/Rect;
    :cond_1a
    const/4 v10, 0x0

    :goto_a
    move-object/from16 v18, v10

    .line 2646
    .local v18, "localBounds":Landroid/graphics/Rect;
    instance-of v10, v9, Landroid/graphics/Rect;

    if-eqz v10, :cond_1b

    move-object v10, v9

    check-cast v10, Landroid/graphics/Rect;

    .restart local v10    # "r":Landroid/graphics/Rect;
    goto :goto_b

    .end local v10    # "r":Landroid/graphics/Rect;
    :cond_1b
    const/4 v10, 0x0

    :goto_b
    move-object/from16 v19, v10

    .line 2647
    .local v19, "screenSpaceBounds":Landroid/graphics/Rect;
    if-eqz v18, :cond_1c

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1c

    .line 2648
    new-instance v10, Landroid/graphics/Rect;

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Rect;->width()I

    move-result v2

    move-object/from16 v20, v1

    .end local v1    # "localBoundsObj":Ljava/lang/Object;
    .local v20, "localBoundsObj":Ljava/lang/Object;
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-direct {v10, v3, v3, v2, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    move/from16 v1, p6

    move/from16 v2, p7

    goto :goto_c

    .line 2647
    .end local v20    # "localBoundsObj":Ljava/lang/Object;
    .restart local v1    # "localBoundsObj":Ljava/lang/Object;
    :cond_1c
    move-object/from16 v20, v1

    .line 2649
    .end local v1    # "localBoundsObj":Ljava/lang/Object;
    .restart local v20    # "localBoundsObj":Ljava/lang/Object;
    if-eqz v19, :cond_1d

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 2650
    new-instance v10, Landroid/graphics/Rect;

    .line 2653
    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 2654
    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-direct {v10, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    move/from16 v1, p6

    move/from16 v2, p7

    goto :goto_c

    .line 2655
    :cond_1d
    new-instance v10, Landroid/graphics/Rect;

    move/from16 v1, p6

    move/from16 v2, p7

    invoke-direct {v10, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    :goto_c
    nop

    .line 2657
    .local v10, "bounds":Landroid/graphics/Rect;
    iput-wide v13, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    .line 2663
    if-nez v11, :cond_1e

    if-eqz v17, :cond_1f

    :cond_1e
    const/4 v3, 0x1

    :cond_1f
    move/from16 v21, v3

    .line 2664
    .local v21, "preferAsync":Z
    if-eqz v21, :cond_22

    .line 2665
    invoke-static {v6}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cloneSurfaceControl(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl;

    move-result-object v2

    .line 2666
    .local v2, "leashCopy":Landroid/view/SurfaceControl;
    if-eqz v2, :cond_21

    .line 2667
    move-object v3, v9

    .end local v9    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v3, "screenSpaceBoundsObj":Ljava/lang/Object;
    iget v9, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    .line 2669
    .local v9, "expectedGen":I
    if-eqz v12, :cond_20

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v12}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object/from16 v16, v1

    goto :goto_d

    :cond_20
    const/16 v16, 0x0

    .line 2670
    .local v16, "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    :goto_d
    move-object v1, v3

    .end local v3    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v1, "screenSpaceBoundsObj":Ljava/lang/Object;
    move-object v3, v6

    .line 2671
    .local v3, "origLeash":Landroid/view/SurfaceControl;
    move-object/from16 v22, v4

    .end local v4    # "target":Ljava/lang/Object;
    .local v22, "target":Ljava/lang/Object;
    move v4, v7

    .line 2672
    .local v4, "capturedTaskId":I
    move-object/from16 v23, v6

    .end local v6    # "leash":Landroid/view/SurfaceControl;
    .local v23, "leash":Landroid/view/SurfaceControl;
    move/from16 v6, p3

    .line 2673
    .local v6, "isOpening":Z
    move/from16 v24, v7

    .end local v7    # "taskId":I
    .local v24, "taskId":I
    move/from16 v7, p5

    .line 2674
    .local v7, "scheduledWinAlpha":F
    move-object/from16 v25, v8

    .end local v8    # "prevLeash":Landroid/view/SurfaceControl;
    .local v25, "prevLeash":Landroid/view/SurfaceControl;
    move/from16 v8, p4

    .line 2675
    .local v8, "scheduledProgress":F
    move-object/from16 v26, v1

    const/4 v1, 0x1

    .end local v1    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v26, "screenSpaceBoundsObj":Ljava/lang/Object;
    iput-boolean v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureInFlight:Z

    .line 2676
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getCaptureHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda4;

    move-object/from16 v11, v16

    move-object/from16 v16, v5

    move-object v5, v10

    move-object v10, v11

    move-object v11, v1

    move-object/from16 v1, p1

    .local v5, "bounds":Landroid/graphics/Rect;
    .local v10, "containerRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    .local v16, "leashObj":Ljava/lang/Object;
    invoke-direct/range {v0 .. v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda4;-><init>(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;ILandroid/graphics/Rect;ZFFILjava/lang/ref/WeakReference;)V

    move-object/from16 v27, v5

    move-object v5, v0

    move-object v0, v1

    move v1, v7

    move v7, v4

    move-object/from16 v4, v27

    .end local v5    # "bounds":Landroid/graphics/Rect;
    .local v1, "scheduledWinAlpha":F
    .local v4, "bounds":Landroid/graphics/Rect;
    .local v7, "capturedTaskId":I
    invoke-virtual {v11, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2697
    return-void

    .line 2666
    .end local v1    # "scheduledWinAlpha":F
    .end local v3    # "origLeash":Landroid/view/SurfaceControl;
    .end local v16    # "leashObj":Ljava/lang/Object;
    .end local v22    # "target":Ljava/lang/Object;
    .end local v23    # "leash":Landroid/view/SurfaceControl;
    .end local v24    # "taskId":I
    .end local v25    # "prevLeash":Landroid/view/SurfaceControl;
    .end local v26    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v4, "target":Ljava/lang/Object;
    .local v5, "leashObj":Ljava/lang/Object;
    .local v6, "leash":Landroid/view/SurfaceControl;
    .local v7, "taskId":I
    .local v8, "prevLeash":Landroid/view/SurfaceControl;
    .local v9, "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v10, "bounds":Landroid/graphics/Rect;
    :cond_21
    move-object/from16 v22, v4

    move-object/from16 v16, v5

    move-object/from16 v23, v6

    move/from16 v24, v7

    move-object/from16 v25, v8

    move-object/from16 v26, v9

    move-object v4, v10

    .end local v5    # "leashObj":Ljava/lang/Object;
    .end local v6    # "leash":Landroid/view/SurfaceControl;
    .end local v7    # "taskId":I
    .end local v8    # "prevLeash":Landroid/view/SurfaceControl;
    .end local v9    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .end local v10    # "bounds":Landroid/graphics/Rect;
    .local v4, "bounds":Landroid/graphics/Rect;
    .restart local v16    # "leashObj":Ljava/lang/Object;
    .restart local v22    # "target":Ljava/lang/Object;
    .restart local v23    # "leash":Landroid/view/SurfaceControl;
    .restart local v24    # "taskId":I
    .restart local v25    # "prevLeash":Landroid/view/SurfaceControl;
    .restart local v26    # "screenSpaceBoundsObj":Ljava/lang/Object;
    goto :goto_e

    .line 2664
    .end local v2    # "leashCopy":Landroid/view/SurfaceControl;
    .end local v16    # "leashObj":Ljava/lang/Object;
    .end local v22    # "target":Ljava/lang/Object;
    .end local v23    # "leash":Landroid/view/SurfaceControl;
    .end local v24    # "taskId":I
    .end local v25    # "prevLeash":Landroid/view/SurfaceControl;
    .end local v26    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v4, "target":Ljava/lang/Object;
    .restart local v5    # "leashObj":Ljava/lang/Object;
    .restart local v6    # "leash":Landroid/view/SurfaceControl;
    .restart local v7    # "taskId":I
    .restart local v8    # "prevLeash":Landroid/view/SurfaceControl;
    .restart local v9    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .restart local v10    # "bounds":Landroid/graphics/Rect;
    :cond_22
    move-object/from16 v22, v4

    move-object/from16 v16, v5

    move-object/from16 v23, v6

    move/from16 v24, v7

    move-object/from16 v25, v8

    move-object/from16 v26, v9

    move-object v4, v10

    .line 2701
    .end local v5    # "leashObj":Ljava/lang/Object;
    .end local v6    # "leash":Landroid/view/SurfaceControl;
    .end local v7    # "taskId":I
    .end local v8    # "prevLeash":Landroid/view/SurfaceControl;
    .end local v9    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .end local v10    # "bounds":Landroid/graphics/Rect;
    .local v4, "bounds":Landroid/graphics/Rect;
    .restart local v16    # "leashObj":Ljava/lang/Object;
    .restart local v22    # "target":Ljava/lang/Object;
    .restart local v23    # "leash":Landroid/view/SurfaceControl;
    .restart local v24    # "taskId":I
    .restart local v25    # "prevLeash":Landroid/view/SurfaceControl;
    .restart local v26    # "screenSpaceBoundsObj":Ljava/lang/Object;
    :goto_e
    iget v10, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    const/4 v11, 0x0

    move-object/from16 v2, v23

    move/from16 v5, p3

    move/from16 v7, p4

    move/from16 v6, p5

    move-wide v8, v13

    move-object/from16 v1, v23

    move/from16 v3, v24

    .end local v23    # "leash":Landroid/view/SurfaceControl;
    .end local v24    # "taskId":I
    .local v1, "leash":Landroid/view/SurfaceControl;
    .local v3, "taskId":I
    invoke-static/range {v0 .. v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLeashIntoSession(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;ILandroid/graphics/Rect;ZFFJILjava/lang/ref/WeakReference;)V

    .line 2713
    .end local v1    # "leash":Landroid/view/SurfaceControl;
    .end local v3    # "taskId":I
    .restart local v23    # "leash":Landroid/view/SurfaceControl;
    .restart local v24    # "taskId":I
    return-void

    .line 2626
    .end local v16    # "leashObj":Ljava/lang/Object;
    .end local v17    # "hasBmp":Z
    .end local v18    # "localBounds":Landroid/graphics/Rect;
    .end local v19    # "screenSpaceBounds":Landroid/graphics/Rect;
    .end local v20    # "localBoundsObj":Ljava/lang/Object;
    .end local v21    # "preferAsync":Z
    .end local v22    # "target":Ljava/lang/Object;
    .end local v23    # "leash":Landroid/view/SurfaceControl;
    .end local v24    # "taskId":I
    .end local v25    # "prevLeash":Landroid/view/SurfaceControl;
    .end local v26    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v1, "hasBmp":Z
    .local v4, "target":Ljava/lang/Object;
    .restart local v5    # "leashObj":Ljava/lang/Object;
    :cond_23
    move-object/from16 v22, v4

    move-object/from16 v16, v5

    .line 2627
    .end local v4    # "target":Ljava/lang/Object;
    .end local v5    # "leashObj":Ljava/lang/Object;
    .restart local v16    # "leashObj":Ljava/lang/Object;
    .restart local v22    # "target":Ljava/lang/Object;
    :goto_f
    return-void

    .line 2542
    .end local v1    # "hasBmp":Z
    .end local v16    # "leashObj":Ljava/lang/Object;
    .end local v22    # "target":Ljava/lang/Object;
    :cond_24
    move-object/from16 v15, p0

    .line 2543
    :goto_10
    return-void
.end method

.method private static ensureRoundClipPath(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;FFF)Landroid/graphics/Path;
    .locals 9
    .param p0, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .param p1, "vw"    # F
    .param p2, "vh"    # F
    .param p3, "r"    # F

    .line 1269
    iget v0, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastClipW:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_1

    iget v0, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastClipH:F

    cmpl-float v0, v0, p2

    if-nez v0, :cond_1

    iget v0, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastClipR:F

    cmpl-float v0, v0, p3

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v4, p1

    move v5, p2

    move v6, p3

    goto :goto_1

    .line 1270
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->roundClipPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 1271
    iget-object v1, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->roundClipPath:Landroid/graphics/Path;

    const/4 v3, 0x0

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    move v7, p3

    move v4, p1

    move v5, p2

    move v6, p3

    .end local p1    # "vw":F
    .end local p2    # "vh":F
    .end local p3    # "r":F
    .local v4, "vw":F
    .local v5, "vh":F
    .local v6, "r":F
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 1272
    iput v4, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastClipW:F

    .line 1273
    iput v5, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastClipH:F

    .line 1274
    iput v6, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastClipR:F

    .line 1276
    :goto_1
    iget-object p1, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->roundClipPath:Landroid/graphics/Path;

    return-object p1
.end method

.method private static extractTargetTaskId(Ljava/lang/Object;)I
    .locals 3
    .param p0, "target"    # Ljava/lang/Object;

    .line 3064
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 3065
    return v0

    .line 3067
    :cond_0
    const-string v1, "taskId"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3068
    .local v1, "taskIdObj":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_1

    move-object v0, v1

    check-cast v0, Ljava/lang/Number;

    .local v0, "n":Ljava/lang/Number;
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v2

    move v0, v2

    .end local v0    # "n":Ljava/lang/Number;
    :cond_1
    return v0
.end method

.method private static varargs findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 726
    .local p0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "paramTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object v0, p0

    .line 727
    .local v0, "cur":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v0, :cond_0

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    .line 729
    :try_start_0
    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 730
    :catch_0
    move-exception v1

    .line 731
    .local v1, "ignored":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 732
    .end local v1    # "ignored":Ljava/lang/NoSuchMethodException;
    goto :goto_0

    .line 734
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method private static findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 9
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "opening"    # Z

    .line 3087
    const-string v0, "finalRemoteTargets"

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3088
    .local v0, "transitionTargets":Ljava/lang/Object;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 3089
    return-object v1

    .line 3091
    :cond_0
    xor-int/lit8 v2, p1, 0x1

    const-string v3, "getTargetMode"

    invoke-static {v0, v3, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v2

    .line 3092
    .local v2, "targetMode":I
    const-string v3, "getAppearedApps"

    invoke-static {v0, v3}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 3093
    .local v3, "appearedObj":Ljava/lang/Object;
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_1

    move-object v4, v3

    check-cast v4, Ljava/util/List;

    .local v4, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    goto :goto_0

    .end local v4    # "list":Ljava/util/List;, "Ljava/util/List<*>;"
    :cond_1
    move-object v4, v1

    .line 3095
    .local v4, "appeared":Ljava/util/List;, "Ljava/util/List<*>;"
    :goto_0
    const-string v5, "getApps"

    invoke-static {v0, v5}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 3096
    .local v5, "appsObj":Ljava/lang/Object;
    instance-of v6, v5, [Ljava/lang/Object;

    if-eqz v6, :cond_2

    move-object v6, v5

    check-cast v6, [Ljava/lang/Object;

    .local v6, "apps":[Ljava/lang/Object;
    array-length v7, v6

    if-lez v7, :cond_2

    .line 3097
    const/4 v7, 0x1

    invoke-static {v6, v2, v4, p1, v7}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->selectRemoteTargetFromArray([Ljava/lang/Object;ILjava/util/List;ZZ)Ljava/lang/Object;

    move-result-object v7

    .line 3098
    .local v7, "found":Ljava/lang/Object;
    if-eqz v7, :cond_2

    .line 3099
    return-object v7

    .line 3102
    .end local v6    # "apps":[Ljava/lang/Object;
    .end local v7    # "found":Ljava/lang/Object;
    :cond_2
    const-string v6, "getUnfilteredApps"

    invoke-static {v0, v6}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 3103
    .local v6, "unfilteredObj":Ljava/lang/Object;
    instance-of v7, v6, [Ljava/lang/Object;

    if-eqz v7, :cond_3

    move-object v7, v6

    check-cast v7, [Ljava/lang/Object;

    .local v7, "unfiltered":[Ljava/lang/Object;
    array-length v8, v7

    if-lez v8, :cond_3

    .line 3104
    xor-int/lit8 v1, p1, 0x1

    invoke-static {v7, v2, v4, p1, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->selectRemoteTargetFromArray([Ljava/lang/Object;ILjava/util/List;ZZ)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 3107
    .end local v7    # "unfiltered":[Ljava/lang/Object;
    :cond_3
    return-object v1
.end method

.method private static forceCaptureForRemoteFinish(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V
    .locals 22
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 2245
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_d

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->secureLayer:Z

    if-nez v2, :cond_d

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersMethod:Ljava/lang/reflect/Method;

    if-nez v2, :cond_0

    goto/16 :goto_7

    .line 2248
    :cond_0
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v3

    .line 2249
    .local v3, "target":Ljava/lang/Object;
    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 2250
    invoke-static {v0, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    goto :goto_0

    .line 2249
    :cond_1
    move-object v13, v3

    .line 2252
    .end local v3    # "target":Ljava/lang/Object;
    .local v13, "target":Ljava/lang/Object;
    :goto_0
    if-nez v13, :cond_2

    .line 2253
    return-void

    .line 2255
    :cond_2
    const-string v3, "leash"

    invoke-static {v13, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 2256
    .local v14, "leashObj":Ljava/lang/Object;
    instance-of v3, v14, Landroid/view/SurfaceControl;

    if-eqz v3, :cond_c

    move-object v3, v14

    check-cast v3, Landroid/view/SurfaceControl;

    .local v3, "leash":Landroid/view/SurfaceControl;
    invoke-virtual {v3}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_6

    .line 2259
    :cond_3
    move v5, v4

    invoke-static {v13}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->extractTargetTaskId(Ljava/lang/Object;)I

    move-result v4

    .line 2260
    .local v4, "taskId":I
    const/4 v6, 0x0

    .line 2261
    .local v6, "boundsW":I
    const/4 v7, 0x0

    .line 2262
    .local v7, "boundsH":I
    const-string v8, "screenSize"

    invoke-static {v0, v8}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, [I

    .line 2263
    .local v15, "screenSize":[I
    if-eqz v15, :cond_4

    array-length v8, v15

    const/4 v9, 0x2

    if-lt v8, v9, :cond_4

    .line 2264
    aget v6, v15, v2

    .line 2265
    aget v7, v15, v5

    move v5, v6

    move v6, v7

    goto :goto_1

    .line 2267
    :cond_4
    move v5, v6

    move v6, v7

    .end local v7    # "boundsH":I
    .local v5, "boundsW":I
    .local v6, "boundsH":I
    :goto_1
    const-string v7, "localBounds"

    invoke-static {v13, v7}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 2268
    .local v7, "localBoundsObj":Ljava/lang/Object;
    const-string v8, "screenSpaceBounds"

    invoke-static {v13, v8}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 2269
    .local v8, "screenSpaceBoundsObj":Ljava/lang/Object;
    instance-of v9, v7, Landroid/graphics/Rect;

    const/4 v10, 0x0

    if-eqz v9, :cond_5

    move-object v9, v7

    check-cast v9, Landroid/graphics/Rect;

    .local v9, "r":Landroid/graphics/Rect;
    goto :goto_2

    .end local v9    # "r":Landroid/graphics/Rect;
    :cond_5
    move-object v9, v10

    :goto_2
    move-object/from16 v16, v9

    .line 2270
    .local v16, "localBounds":Landroid/graphics/Rect;
    instance-of v9, v8, Landroid/graphics/Rect;

    if-eqz v9, :cond_6

    move-object v9, v8

    check-cast v9, Landroid/graphics/Rect;

    .restart local v9    # "r":Landroid/graphics/Rect;
    goto :goto_3

    .end local v9    # "r":Landroid/graphics/Rect;
    :cond_6
    move-object v9, v10

    :goto_3
    move-object/from16 v17, v9

    .line 2271
    .local v17, "screenSpaceBounds":Landroid/graphics/Rect;
    if-eqz v16, :cond_7

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    .line 2272
    new-instance v10, Landroid/graphics/Rect;

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->height()I

    move-result v11

    invoke-direct {v10, v2, v2, v9, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_4

    .line 2273
    :cond_7
    if-eqz v17, :cond_8

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_8

    .line 2274
    new-instance v10, Landroid/graphics/Rect;

    .line 2277
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Rect;->width()I

    move-result v9

    .line 2278
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Rect;->height()I

    move-result v11

    invoke-direct {v10, v2, v2, v9, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_4

    .line 2279
    :cond_8
    if-lez v5, :cond_9

    if-lez v6, :cond_9

    .line 2280
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10, v2, v2, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_4

    .line 2281
    :cond_9
    nop

    :goto_4
    nop

    .line 2282
    .local v10, "bounds":Landroid/graphics/Rect;
    if-eqz v10, :cond_b

    invoke-virtual {v10}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    move-object v2, v3

    move/from16 v21, v5

    move/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object v5, v10

    goto :goto_5

    .line 2285
    :cond_a
    move v2, v5

    move-object v5, v10

    .end local v10    # "bounds":Landroid/graphics/Rect;
    .local v2, "boundsW":I
    .local v5, "bounds":Landroid/graphics/Rect;
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    .line 2286
    .local v9, "nowNs":J
    iput-wide v9, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaptureAttemptNs:J

    .line 2287
    iget v11, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    const/4 v12, 0x0

    move/from16 v18, v6

    .end local v6    # "boundsH":I
    .local v18, "boundsH":I
    const/4 v6, 0x0

    move-object/from16 v19, v7

    .end local v7    # "localBoundsObj":Ljava/lang/Object;
    .local v19, "localBoundsObj":Ljava/lang/Object;
    const/high16 v7, 0x3f800000    # 1.0f

    move-object/from16 v20, v8

    .end local v8    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .local v20, "screenSpaceBoundsObj":Ljava/lang/Object;
    const/high16 v8, 0x3f000000    # 0.5f

    move/from16 v21, v2

    move-object v2, v3

    .end local v3    # "leash":Landroid/view/SurfaceControl;
    .local v2, "leash":Landroid/view/SurfaceControl;
    .local v21, "boundsW":I
    invoke-static/range {v1 .. v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLeashIntoSession(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;ILandroid/graphics/Rect;ZFFJILjava/lang/ref/WeakReference;)V

    .line 2299
    return-void

    .line 2282
    .end local v2    # "leash":Landroid/view/SurfaceControl;
    .end local v9    # "nowNs":J
    .end local v18    # "boundsH":I
    .end local v19    # "localBoundsObj":Ljava/lang/Object;
    .end local v20    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .end local v21    # "boundsW":I
    .restart local v3    # "leash":Landroid/view/SurfaceControl;
    .local v5, "boundsW":I
    .restart local v6    # "boundsH":I
    .restart local v7    # "localBoundsObj":Ljava/lang/Object;
    .restart local v8    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .restart local v10    # "bounds":Landroid/graphics/Rect;
    :cond_b
    move-object v2, v3

    move/from16 v21, v5

    move/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object v5, v10

    .line 2283
    .end local v3    # "leash":Landroid/view/SurfaceControl;
    .end local v6    # "boundsH":I
    .end local v7    # "localBoundsObj":Ljava/lang/Object;
    .end local v8    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .end local v10    # "bounds":Landroid/graphics/Rect;
    .restart local v2    # "leash":Landroid/view/SurfaceControl;
    .local v5, "bounds":Landroid/graphics/Rect;
    .restart local v18    # "boundsH":I
    .restart local v19    # "localBoundsObj":Ljava/lang/Object;
    .restart local v20    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .restart local v21    # "boundsW":I
    :goto_5
    return-void

    .line 2257
    .end local v2    # "leash":Landroid/view/SurfaceControl;
    .end local v4    # "taskId":I
    .end local v5    # "bounds":Landroid/graphics/Rect;
    .end local v15    # "screenSize":[I
    .end local v16    # "localBounds":Landroid/graphics/Rect;
    .end local v17    # "screenSpaceBounds":Landroid/graphics/Rect;
    .end local v18    # "boundsH":I
    .end local v19    # "localBoundsObj":Ljava/lang/Object;
    .end local v20    # "screenSpaceBoundsObj":Ljava/lang/Object;
    .end local v21    # "boundsW":I
    :cond_c
    :goto_6
    return-void

    .line 2246
    .end local v13    # "target":Ljava/lang/Object;
    .end local v14    # "leashObj":Ljava/lang/Object;
    :cond_d
    :goto_7
    return-void
.end method

.method private static getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 3
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "fallback"    # Z

    .line 3548
    invoke-static {p0, p1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3549
    .local v0, "res":Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/lang/Boolean;

    .local v1, "b":Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_0

    .end local v1    # "b":Ljava/lang/Boolean;
    :cond_0
    move v2, p2

    :goto_0
    return v2
.end method

.method private static getCaptureHandler()Landroid/os/Handler;
    .locals 5

    .line 630
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureHandler:Landroid/os/Handler;

    .line 631
    .local v0, "h":Landroid/os/Handler;
    if-eqz v0, :cond_0

    .line 632
    return-object v0

    .line 634
    :cond_0
    const-class v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;

    monitor-enter v1

    .line 635
    :try_start_0
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureHandler:Landroid/os/Handler;

    move-object v0, v2

    .line 636
    if-nez v0, :cond_1

    .line 637
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "iOneUiCapture"

    const/4 v4, -0x4

    invoke-direct {v2, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 639
    .local v2, "thread":Landroid/os/HandlerThread;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/os/HandlerThread;->setDaemon(Z)V

    .line 640
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 641
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object v0, v3

    .line 642
    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureHandler:Landroid/os/Handler;

    .line 644
    .end local v2    # "thread":Landroid/os/HandlerThread;
    :cond_1
    monitor-exit v1

    return-object v0

    .line 645
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method private static getFloat(Ljava/lang/Object;Ljava/lang/String;F)F
    .locals 3
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "fallback"    # F

    .line 3558
    invoke-static {p0, p1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3559
    .local v0, "res":Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    .local v1, "n":Ljava/lang/Number;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    goto :goto_0

    .end local v1    # "n":Ljava/lang/Number;
    :cond_0
    move v2, p2

    :goto_0
    return v2
.end method

.method private static getInt(Ljava/lang/Object;Ljava/lang/String;I)I
    .locals 3
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "fallback"    # I

    .line 3553
    invoke-static {p0, p1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3554
    .local v0, "res":Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    .local v1, "n":Ljava/lang/Number;
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_0

    .end local v1    # "n":Ljava/lang/Number;
    :cond_0
    move v2, p2

    :goto_0
    return v2
.end method

.method private static getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .locals 4
    .param p0, "player"    # Ljava/lang/Object;

    .line 3385
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    monitor-enter v0

    .line 3386
    :try_start_0
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 3387
    .local v1, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-nez v1, :cond_0

    .line 3388
    new-instance v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;-><init>(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks-IA;)V

    move-object v1, v2

    .line 3389
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3391
    :cond_0
    monitor-exit v0

    return-object v1

    .line 3392
    .end local v1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static getPlaceholderBitmap()Landroid/graphics/Bitmap;
    .locals 4

    .line 1252
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->placeholderBitmap:Landroid/graphics/Bitmap;

    .line 1253
    .local v0, "bmp":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1254
    return-object v0

    .line 1256
    :cond_0
    const-class v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;

    monitor-enter v1

    .line 1257
    :try_start_0
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->placeholderBitmap:Landroid/graphics/Bitmap;

    move-object v0, v2

    .line 1258
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1259
    :cond_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x4

    invoke-static {v3, v3, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v0, v2

    .line 1260
    const v2, -0xebebea

    invoke-virtual {v0, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 1261
    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->placeholderBitmap:Landroid/graphics/Bitmap;

    .line 1263
    :cond_2
    monitor-exit v1

    return-object v0

    .line 1264
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method private static hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z
    .locals 3
    .param p0, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 2192
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2193
    return v0

    .line 2195
    :cond_0
    iget-object v1, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    .line 2196
    .local v1, "bmp":Landroid/graphics/Bitmap;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .locals 5
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 519
    if-nez p0, :cond_0

    .line 520
    return-void

    .line 522
    :cond_0
    const-string v0, "com.honeyspace.transition.anim.floating.view.ContainerView"

    invoke-static {v0, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containerViewClass:Ljava/lang/Class;

    .line 523
    const-string v0, "com.honeyspace.transition.anim.floating.view.ContainerWidgetView"

    invoke-static {v0, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containerWidgetViewClass:Ljava/lang/Class;

    .line 524
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->resolveViewRenderNodeField()V

    .line 525
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->resolveScreenCaptureApi(Ljava/lang/ClassLoader;)V

    .line 526
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->ensureInitialized()V

    .line 528
    const/4 v0, 0x0

    .line 529
    .local v0, "hooks":I
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->installPlayerHooks(Ljava/lang/ClassLoader;)I

    move-result v1

    add-int/2addr v0, v1

    .line 530
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->installParallelTransitionHooks(Ljava/lang/ClassLoader;)I

    move-result v1

    add-int/2addr v0, v1

    .line 531
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->installUpdateInfoHook(Ljava/lang/ClassLoader;)I

    move-result v1

    add-int/2addr v0, v1

    .line 532
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->installContainerDrawHook()I

    move-result v1

    add-int/2addr v0, v1

    .line 533
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->installSpeedHooks(Ljava/lang/ClassLoader;)I

    move-result v1

    add-int/2addr v0, v1

    .line 534
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->installBackdropHook(Ljava/lang/ClassLoader;)I

    move-result v1

    add-int/2addr v0, v1

    .line 536
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OneUiGenieTransitionHooks installed: hooks="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " captureApi="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersMethod:Ljava/lang/reflect/Method;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " layerArgsApi="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_1

    :cond_2
    move v2, v4

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " asyncCapture="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyCtor:Ljava/lang/reflect/Constructor;

    if-nez v2, :cond_4

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyFromMethod:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    move v2, v4

    goto :goto_3

    :cond_4
    :goto_2
    move v2, v3

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " renderNodeClip="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->viewRenderNodeField:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_5

    goto :goto_4

    :cond_5
    move v3, v4

    :goto_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/orvex/oneui/xposed/XLog;->i(Ljava/lang/String;)V

    .line 546
    return-void
.end method

.method private static installBackdropHook(Ljava/lang/ClassLoader;)I
    .locals 3
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 1592
    const-string v0, "com.honeyspace.transition.anim.BlurAnimator"

    invoke-static {v0, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1593
    .local v0, "blurCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v0, :cond_0

    .line 1594
    const/4 v1, 0x0

    return v1

    .line 1596
    :cond_0
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda1;-><init>()V

    .line 1597
    const-string v2, "BlurAnimator.optimizeBlurRadius.ba31k"

    invoke-static {v2, v1}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1596
    const-string v2, "optimizeBlurRadius"

    invoke-static {v0, v2, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    return v1
.end method

.method private static installContainerDrawHook()I
    .locals 6

    .line 1194
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/view/ViewGroup;

    const-string v2, "dispatchDraw"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Canvas;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1195
    .local v1, "dispatchDraw":Ljava/lang/reflect/Method;
    new-instance v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$2;

    invoke-direct {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$2;-><init>()V

    invoke-static {v1, v2}, Lio/orvex/oneui/xposed/shim/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)Lio/orvex/oneui/xposed/shim/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1244
    return v3

    .line 1245
    .end local v1    # "dispatchDraw":Ljava/lang/reflect/Method;
    :catchall_0
    move-exception v1

    .line 1246
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "Failed to hook ViewGroup.dispatchDraw for ContainerView"

    invoke-static {v2, v1}, Lio/orvex/oneui/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1247
    return v0
.end method

.method private static installParallelTransitionHooks(Ljava/lang/ClassLoader;)I
    .locals 7
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 1054
    const/4 v0, 0x0

    .line 1056
    .local v0, "count":I
    const-string v1, "com.honeyspace.transition.delegate.AppLaunchAnimationDelegate"

    invoke-static {v1, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1057
    .local v1, "launchDelegateCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda25;

    invoke-direct {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda25;-><init>()V

    .line 1058
    const-string v3, "AppLaunchDelegate.earlyFinish.parallel"

    invoke-static {v3, v2}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v2

    .line 1057
    const-string v3, "earlyFinishRemoteTransitionOnly"

    invoke-static {v1, v3, v2}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v2

    add-int/2addr v0, v2

    .line 1062
    const-string v2, "com.honeyspace.transition.delegate.AppCloseAnimationDelegate"

    invoke-static {v2, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 1063
    .local v2, "closeDelegateCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda26;

    invoke-direct {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda26;-><init>()V

    .line 1064
    const-string v5, "AppCloseDelegate.earlyFinish.parallel"

    invoke-static {v5, v4}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v4

    .line 1063
    invoke-static {v2, v3, v4}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v0, v3

    .line 1068
    const-string v3, "com.honeyspace.transition.ShellTransitionManager"

    invoke-static {v3, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 1069
    .local v3, "managerCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eqz v3, :cond_0

    .line 1070
    new-instance v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda27;

    invoke-direct {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda27;-><init>()V

    .line 1071
    const-string v5, "ShellTransitionManager.launchOptions.parallel"

    invoke-static {v5, v4}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v4

    .line 1070
    const-string v5, "launchOptions"

    invoke-static {v3, v5, v4}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v4

    add-int/2addr v0, v4

    .line 1092
    new-instance v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda28;

    invoke-direct {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda28;-><init>()V

    .line 1093
    const-string v5, "ShellTransitionManager.getLaunchOptions.parallel"

    invoke-static {v5, v4}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v4

    .line 1092
    const-string v5, "getLaunchOptions"

    invoke-static {v3, v5, v4}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v4

    add-int/2addr v0, v4

    .line 1123
    :cond_0
    const-string v4, "com.honeyspace.transition.engine.remote.actionhandlers.BaseRemoteActionHandler"

    invoke-static {v4, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 1124
    .local v4, "remoteHandlerCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda29;

    invoke-direct {v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda29;-><init>()V

    .line 1125
    const-string v6, "BaseRemoteActionHandler.click.parallel"

    invoke-static {v6, v5}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v5

    .line 1124
    const-string v6, "handleAppClickedEvent"

    invoke-static {v4, v6, v5}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v5

    add-int/2addr v0, v5

    .line 1140
    return v0
.end method

.method private static installPlayerHooks(Ljava/lang/ClassLoader;)I
    .locals 8
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 738
    const-string v0, "com.honeyspace.transition.anim.floating.PlayerImpl"

    invoke-static {v0, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 739
    .local v0, "playerCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 740
    return v1

    .line 742
    :cond_0
    const/4 v2, 0x0

    .line 744
    .local v2, "count":I
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda9;-><init>()V

    .line 745
    const-string v4, "PlayerImpl.setup.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 744
    const-string v4, "setup"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 773
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda16;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda16;-><init>()V

    .line 774
    const-string v4, "PlayerImpl.start.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 773
    const-string v4, "start"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 804
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda17;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda17;-><init>()V

    .line 805
    const-string v4, "PlayerImpl.startSpring.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 804
    const-string v4, "startSpring"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 828
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda18;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda18;-><init>()V

    .line 829
    const-string v4, "PlayerImpl.catch.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 828
    const-string v4, "catch"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 854
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda19;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda19;-><init>()V

    .line 855
    const-string v4, "PlayerImpl.moving.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 854
    const-string v4, "moving"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 870
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda20;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda20;-><init>()V

    .line 871
    const-string v5, "PlayerImpl.moving.genie.end"

    invoke-static {v5, v3}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 870
    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 873
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda21;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda21;-><init>()V

    .line 874
    const-string v4, "PlayerImpl.desktopMoving.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 873
    const-string v4, "desktopMoving"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 885
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda22;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda22;-><init>()V

    .line 886
    const-string v5, "PlayerImpl.desktopMoving.genie.end"

    invoke-static {v5, v3}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 885
    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 888
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda23;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda23;-><init>()V

    .line 889
    const-string v4, "PlayerImpl.setContainerView.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 888
    const-string v4, "setContainerView"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 905
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda24;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda24;-><init>()V

    .line 906
    const-string v4, "PlayerImpl.swapAppTargets.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 905
    const-string v4, "swapAppTargets"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 916
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda10;-><init>()V

    .line 917
    const-string v4, "PlayerImpl.targetsUpdate.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 916
    const-string v4, "targetsUpdate"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 927
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda11;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda11;-><init>()V

    .line 928
    const-string v4, "PlayerImpl.lateSetup.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 927
    const-string v4, "lateSetup"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 938
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda12;

    invoke-direct {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda12;-><init>()V

    .line 939
    const-string v4, "PlayerImpl.reset.genie"

    invoke-static {v4, v3}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v3

    .line 938
    const-string v4, "reset"

    invoke-static {v0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v3

    add-int/2addr v2, v3

    .line 963
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    :goto_0
    if-ge v1, v4, :cond_2

    aget-object v5, v3, v1

    .line 964
    .local v5, "method":Ljava/lang/reflect/Method;
    const-string v6, "apply"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_1

    .line 965
    new-instance v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$1;

    const/16 v7, -0x2710

    invoke-direct {v6, v7}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$1;-><init>(I)V

    invoke-static {v5, v6}, Lio/orvex/oneui/xposed/shim/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)Lio/orvex/oneui/xposed/shim/XC_MethodHook$Unhook;

    .line 994
    add-int/lit8 v2, v2, 0x1

    .line 963
    .end local v5    # "method":Ljava/lang/reflect/Method;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 998
    :cond_2
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda13;-><init>()V

    .line 999
    const-string v3, "PlayerImpl.makeUpdateInfo.genie"

    invoke-static {v3, v1}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 998
    const-string v3, "makeUpdateInfo"

    invoke-static {v0, v3, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v2, v1

    .line 1040
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda14;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda14;-><init>()V

    .line 1041
    const-string v3, "PlayerImpl.applyContainer.parallel"

    invoke-static {v3, v1}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1040
    const-string v3, "applyContainer"

    invoke-static {v0, v3, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v2, v1

    .line 1045
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda15;-><init>()V

    .line 1046
    const-string v3, "PlayerImpl.applyBackground.genie"

    invoke-static {v3, v1}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1045
    const-string v3, "applyBackground"

    invoke-static {v0, v3, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v2, v1

    .line 1050
    return v2
.end method

.method private static installSpeedHooks(Ljava/lang/ClassLoader;)I
    .locals 5
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 1423
    const/4 v0, 0x0

    .line 1427
    .local v0, "count":I
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda5;-><init>()V

    .line 1428
    const-string v2, "ValueBaseCalculator.calculateXYCropScale.genieSpring"

    invoke-static {v2, v1}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1427
    const-string v2, "com.honeyspace.transition.anim.floating.calculator.ValueBaseCalculator"

    const-string v3, "calculateXYCropScale"

    invoke-static {p0, v2, v3, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1433
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda6;-><init>()V

    .line 1434
    const-string v2, "SpringAnimPlayer.play.genieSpeed"

    invoke-static {v2, v1}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1433
    const-string v2, "com.honeyspace.transition.anim.floating.animator.SpringAnimPlayer"

    const-string v3, "play"

    invoke-static {p0, v2, v3, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1445
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda7;-><init>()V

    .line 1446
    const-string v4, "SpringAnimPlayer.play.genieSpeedCleanup"

    invoke-static {v4, v1}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1445
    invoke-static {p0, v2, v3, v1}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1449
    new-instance v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda8;-><init>()V

    .line 1450
    const-string v2, "RectFSpringAnim.<init>.genieSpeed"

    invoke-static {v2, v1}, Lio/orvex/oneui/xposed/SafeHook;->before(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v1

    .line 1449
    const-string v2, "com.honeyspace.transition.anim.RectFSpringAnim"

    invoke-static {p0, v2, v1}, Lio/orvex/oneui/xposed/Refl;->hookConstructors(Ljava/lang/ClassLoader;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1476
    return v0
.end method

.method private static installUpdateInfoHook(Ljava/lang/ClassLoader;)I
    .locals 4
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 1144
    const-string v0, "com.honeyspace.transition.anim.floating.utils.UpdateInfo"

    invoke-static {v0, p0}, Lio/orvex/oneui/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1145
    .local v0, "updateInfoCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v0, :cond_0

    .line 1146
    const/4 v1, 0x0

    return v1

    .line 1148
    :cond_0
    const/4 v1, 0x0

    .line 1149
    .local v1, "count":I
    new-instance v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda2;-><init>()V

    .line 1150
    const-string v3, "UpdateInfo.getAlpha.genie"

    invoke-static {v3, v2}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v2

    .line 1149
    const-string v3, "getAlpha"

    invoke-static {v0, v3, v2}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v2

    add-int/2addr v1, v2

    .line 1159
    new-instance v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$$ExternalSyntheticLambda3;-><init>()V

    .line 1160
    const-string v3, "UpdateInfo.asMatrix.genie"

    invoke-static {v3, v2}, Lio/orvex/oneui/xposed/SafeHook;->after(Ljava/lang/String;Lio/orvex/oneui/xposed/SafeHook$Body;)Lio/orvex/oneui/xposed/SafeHook;

    move-result-object v2

    .line 1159
    const-string v3, "asMatrix"

    invoke-static {v0, v3, v2}, Lio/orvex/oneui/xposed/Refl;->hookAll(Ljava/lang/Class;Ljava/lang/String;Lio/orvex/oneui/xposed/shim/XC_MethodHook;)I

    move-result v2

    add-int/2addr v1, v2

    .line 1189
    return v1
.end method

.method private static invokeCaptureLayers(Landroid/view/SurfaceControl;Landroid/graphics/Rect;ZF)Ljava/lang/Object;
    .locals 5
    .param p0, "leash"    # Landroid/view/SurfaceControl;
    .param p1, "sourceCrop"    # Landroid/graphics/Rect;
    .param p2, "childrenOnly"    # Z
    .param p3, "scale"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2930
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsBuilderCtor:Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_0

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetSourceCropMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetFrameScaleMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetChildrenOnlyMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsBuildMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 2937
    :try_start_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsBuilderCtor:Ljava/lang/reflect/Constructor;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2938
    .local v0, "builder":Ljava/lang/Object;
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetSourceCropMethod:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2939
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetFrameScaleMethod:Ljava/lang/reflect/Method;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2940
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetChildrenOnlyMethod:Ljava/lang/reflect/Method;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2941
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsBuildMethod:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2942
    .local v2, "args":Ljava/lang/Object;
    sget-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 2943
    .end local v0    # "builder":Ljava/lang/Object;
    .end local v2    # "args":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 2944
    .local v0, "e":Ljava/lang/Exception;
    sput-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    .line 2947
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersMethod:Ljava/lang/reflect/Method;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {p0, p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static isExcludedSystemTarget(Ljava/lang/Object;)Z
    .locals 4
    .param p0, "target"    # Ljava/lang/Object;

    .line 3072
    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 3073
    return v0

    .line 3075
    :cond_0
    const-string v1, "windowConfiguration"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 3076
    .local v1, "winConfig":Ljava/lang/Object;
    if-eqz v1, :cond_2

    .line 3077
    const-string v2, "getActivityType"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v2

    .line 3079
    .local v2, "activityType":I
    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    .line 3080
    :cond_1
    return v0

    .line 3083
    .end local v2    # "activityType":I
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static isIconSizedRect(FFIIZ)Z
    .locals 4
    .param p0, "w"    # F
    .param p1, "h"    # F
    .param p2, "boundsW"    # I
    .param p3, "boundsH"    # I
    .param p4, "isWidget"    # Z

    .line 3328
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    const/4 v2, 0x0

    if-lez v1, :cond_4

    cmpg-float v0, p1, v0

    if-lez v0, :cond_4

    if-lez p2, :cond_4

    if-gtz p3, :cond_0

    goto :goto_2

    .line 3331
    :cond_0
    int-to-float v0, p3

    if-eqz p4, :cond_1

    const v1, 0x3f47ae14    # 0.78f

    goto :goto_0

    :cond_1
    const v1, 0x3ee66666    # 0.45f

    :goto_0
    mul-float/2addr v0, v1

    .line 3332
    .local v0, "maxH":F
    int-to-float v1, p2

    if-eqz p4, :cond_2

    const v3, 0x3f733333    # 0.95f

    goto :goto_1

    :cond_2
    const v3, 0x3f266666    # 0.65f

    :goto_1
    mul-float/2addr v1, v3

    .line 3333
    .local v1, "maxW":F
    cmpg-float v3, p1, v0

    if-gtz v3, :cond_3

    cmpg-float v3, p0, v1

    if-gtz v3, :cond_3

    const/4 v2, 0x1

    :cond_3
    return v2

    .line 3329
    .end local v0    # "maxH":F
    .end local v1    # "maxW":F
    :cond_4
    :goto_2
    return v2
.end method

.method private static isPlayerForward(Ljava/lang/Object;Z)Z
    .locals 3
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "fallback"    # Z

    .line 2465
    if-nez p0, :cond_0

    .line 2466
    return p1

    .line 2468
    :cond_0
    const-string v0, "isForward"

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2469
    .local v1, "fieldVal":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    move-object v0, v1

    check-cast v0, Ljava/lang/Boolean;

    .line 2470
    .local v0, "b":Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    return v2

    .line 2472
    .end local v0    # "b":Ljava/lang/Boolean;
    :cond_1
    invoke-static {p0, v0, p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static isPlayerRendering3D(Ljava/lang/Object;)Z
    .locals 7
    .param p0, "player"    # Ljava/lang/Object;

    .line 2413
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2414
    return v0

    .line 2416
    :cond_0
    const-string v1, "getContainerView"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 2417
    .local v1, "containerView":Landroid/view/View;
    if-nez v1, :cond_1

    .line 2418
    return v0

    .line 2420
    :cond_1
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->VIEW_POSES:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;

    .line 2421
    .local v2, "pose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    if-nez v2, :cond_2

    .line 2422
    return v0

    .line 2424
    :cond_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iget-wide v5, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->time:J

    sub-long/2addr v3, v5

    const-wide v5, 0xb2d05e00L

    cmp-long v3, v3, v5

    if-gtz v3, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static isRecentsClassName(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 2402
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2403
    return v0

    .line 2405
    :cond_0
    const-string v1, "TaskView"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2406
    const-string v1, "TaskScene"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2407
    const-string v1, "Recents"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2408
    const-string v1, "RecentView"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2409
    const-string v1, "Overview"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 2405
    :cond_2
    return v0
.end method

.method private static isRecentsTargetObject(Ljava/lang/Object;)Z
    .locals 5
    .param p0, "obj"    # Ljava/lang/Object;

    .line 2386
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2387
    return v0

    .line 2389
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsClassName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 2390
    return v2

    .line 2392
    :cond_1
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    .line 2393
    .local v1, "view":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 2394
    .local v3, "parent":Landroid/view/ViewParent;
    if-eqz v3, :cond_2

    invoke-interface {v3}, Landroid/view/ViewParent;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsClassName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2395
    return v2

    .line 2398
    .end local v1    # "view":Landroid/view/View;
    .end local v3    # "parent":Landroid/view/ViewParent;
    :cond_2
    return v0
.end method

.method private static isRecentsTargetPlayer(Ljava/lang/Object;)Z
    .locals 2
    .param p0, "player"    # Ljava/lang/Object;

    .line 2378
    if-nez p0, :cond_0

    .line 2379
    const/4 v0, 0x0

    return v0

    .line 2381
    :cond_0
    const-string v0, "getOriginalView"

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2382
    .local v0, "orig":Ljava/lang/Object;
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetObject(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private static isSameClosingDelegateTarget(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 10
    .param p0, "delegate"    # Ljava/lang/Object;
    .param p1, "launchInfo"    # Ljava/lang/Object;

    .line 2316
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "isPairAppTransition"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2317
    return v1

    .line 2319
    :cond_0
    const-string v0, "getId"

    const/high16 v2, -0x80000000

    invoke-static {p1, v0, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    .line 2320
    .local v0, "infoId":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "checkCookie"

    invoke-static {p0, v3, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2321
    .local v2, "pair":Ljava/lang/Object;
    const/4 v3, 0x1

    if-eqz v2, :cond_1

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "getFirst"

    invoke-static {v2, v5}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2322
    return v3

    .line 2324
    :cond_1
    const-string v4, "getIntent"

    invoke-static {p1, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 2325
    .local v4, "intent":Ljava/lang/Object;
    if-eqz v4, :cond_2

    const-string v5, "getComponent"

    invoke-static {v4, v5}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    .line 2326
    .local v5, "comp":Ljava/lang/Object;
    :goto_0
    const-string v6, "getUser"

    invoke-static {p1, v6}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 2327
    .local v6, "user":Ljava/lang/Object;
    if-eqz v6, :cond_3

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v8

    .line 2329
    const-string v9, "isLaunchRelatedActivity"

    invoke-static {p0, v9, v8}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 2328
    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v1, v3

    goto :goto_1

    :cond_3
    nop

    .line 2327
    :goto_1
    return v1
.end method

.method private static isSameOpeningDelegateTarget(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 7
    .param p0, "delegate"    # Ljava/lang/Object;
    .param p1, "launchInfo"    # Ljava/lang/Object;

    .line 2302
    const-string v0, "getIntent"

    invoke-static {p1, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2303
    .local v0, "intent":Ljava/lang/Object;
    if-eqz v0, :cond_0

    const-string v1, "getComponent"

    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 2304
    .local v1, "comp":Ljava/lang/Object;
    :goto_0
    const-string v2, "getUser"

    invoke-static {p1, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 2305
    .local v2, "user":Ljava/lang/Object;
    const/4 v3, 0x1

    if-eqz v2, :cond_1

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v5

    .line 2307
    const-string v6, "isLaunchRelatedActivity"

    invoke-static {p0, v6, v5}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 2306
    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2308
    return v3

    .line 2310
    :cond_1
    const-string v4, "getLaunchId"

    const/high16 v5, -0x80000000

    invoke-static {p0, v4, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v4

    .line 2311
    .local v4, "launchId":I
    const-string v6, "getId"

    invoke-static {p1, v6, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v6

    .line 2312
    .local v6, "infoId":I
    if-eq v4, v5, :cond_2

    if-ne v4, v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    return v3
.end method

.method private static isSameRemoteHandlerTarget(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 9
    .param p0, "handler"    # Ljava/lang/Object;
    .param p1, "event"    # Ljava/lang/Object;

    .line 2333
    const-string v0, "getInfo"

    invoke-static {p1, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2334
    .local v0, "info":Ljava/lang/Object;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2335
    return v1

    .line 2337
    :cond_0
    const-string v2, "getId"

    const/high16 v3, -0x80000000

    invoke-static {v0, v2, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v2

    .line 2338
    .local v2, "id":I
    const-string v3, "getIntent"

    invoke-static {v0, v3}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 2339
    .local v3, "intent":Ljava/lang/Object;
    if-eqz v3, :cond_1

    const-string v4, "getComponent"

    invoke-static {v3, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 2340
    .local v4, "comp":Ljava/lang/Object;
    :goto_0
    const-string v5, "getUser"

    invoke-static {v0, v5}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 2341
    .local v5, "user":Ljava/lang/Object;
    if-eqz v5, :cond_2

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2343
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7, v4, v5}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "isSameAppLaunchCase"

    invoke-static {p0, v8, v7}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 2342
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    nop

    .line 2341
    :goto_1
    return v1
.end method

.method private static isTopPlayerOnStack(Ljava/lang/Object;)Z
    .locals 3
    .param p0, "player"    # Ljava/lang/Object;

    .line 2180
    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 2181
    return v0

    .line 2183
    :cond_0
    const-string v1, "playerStack"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2184
    .local v1, "stack":Ljava/lang/Object;
    if-nez v1, :cond_1

    .line 2185
    return v0

    .line 2187
    :cond_1
    const-string v2, "getCurrent"

    invoke-static {v1, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 2188
    .local v2, "current":Ljava/lang/Object;
    if-eqz v2, :cond_3

    if-ne v2, p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    return v0
.end method

.method static synthetic lambda$ensureAppWindowCaptured$29(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;ILandroid/graphics/Rect;ZFFILjava/lang/ref/WeakReference;)V
    .locals 14
    .param p0, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .param p1, "leashCopy"    # Landroid/view/SurfaceControl;
    .param p2, "origLeash"    # Landroid/view/SurfaceControl;
    .param p3, "capturedTaskId"    # I
    .param p4, "bounds"    # Landroid/graphics/Rect;
    .param p5, "isOpening"    # Z
    .param p6, "scheduledWinAlpha"    # F
    .param p7, "scheduledProgress"    # F
    .param p8, "expectedGen"    # I
    .param p9, "containerRef"    # Ljava/lang/ref/WeakReference;

    .line 2678
    nop

    .line 2687
    const/4 v13, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2678
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v11, p8

    move-object/from16 v12, p9

    :try_start_1
    invoke-static/range {v1 .. v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLeashIntoSession(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;ILandroid/graphics/Rect;ZFFJILjava/lang/ref/WeakReference;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2691
    iget v0, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-ne v0, v11, :cond_0

    .line 2692
    iput-boolean v13, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureInFlight:Z

    .line 2694
    :cond_0
    invoke-static {p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->safeReleaseSurfaceControl(Landroid/view/SurfaceControl;)V

    .line 2695
    nop

    .line 2696
    return-void

    .line 2691
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move/from16 v11, p8

    :goto_0
    iget v2, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    if-ne v2, v11, :cond_1

    .line 2692
    iput-boolean v13, p0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureInFlight:Z

    .line 2694
    :cond_1
    invoke-static {p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->safeReleaseSurfaceControl(Landroid/view/SurfaceControl;)V

    .line 2695
    throw v0
.end method

.method static synthetic lambda$installBackdropHook$28(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 12
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1598
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->backdropFrame:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;

    .line 1599
    .local v0, "current":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;
    if-eqz v0, :cond_8

    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1602
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iget-wide v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;->time:J

    sub-long/2addr v1, v3

    .line 1603
    .local v1, "age":J
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-ltz v3, :cond_7

    const-wide/32 v3, 0x42c1d80

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    goto :goto_3

    .line 1606
    :cond_1
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadBa31kConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    move-result-object v3

    .line 1607
    .local v3, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    if-eqz v3, :cond_6

    iget-boolean v4, v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->backdrop:Z

    if-nez v4, :cond_2

    goto :goto_2

    .line 1610
    :cond_2
    invoke-virtual {p0}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v4

    .line 1611
    .local v4, "res":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_5

    move-object v5, v4

    check-cast v5, Ljava/lang/Integer;

    .local v5, "nativeRadius":Ljava/lang/Integer;
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-gtz v6, :cond_3

    goto :goto_1

    .line 1614
    :cond_3
    iget-object v6, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v6, :cond_4

    iget-object v6, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v6, v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_4

    .line 1616
    iget-object v6, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v6, v6, v7

    .local v6, "patt0$temp":Ljava/lang/Object;
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_4

    check-cast v6, Ljava/lang/Integer;

    .line 1617
    .local v6, "maxR":Ljava/lang/Integer;
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lez v7, :cond_4

    .line 1618
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_0

    .line 1619
    .end local v6    # "maxR":Ljava/lang/Integer;
    :cond_4
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :goto_0
    nop

    .line 1620
    .local v7, "maxRadius":I
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-double v8, v6

    iget-wide v10, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;->amount:D

    mul-double/2addr v8, v10

    double-to-int v6, v8

    .line 1621
    .local v6, "shaped":I
    const/4 v8, 0x0

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p0, v8}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1622
    return-void

    .line 1612
    .end local v5    # "nativeRadius":Ljava/lang/Integer;
    .end local v6    # "shaped":I
    .end local v7    # "maxRadius":I
    :cond_5
    :goto_1
    return-void

    .line 1608
    .end local v4    # "res":Ljava/lang/Object;
    :cond_6
    :goto_2
    return-void

    .line 1604
    .end local v3    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    :cond_7
    :goto_3
    return-void

    .line 1600
    .end local v1    # "age":J
    :cond_8
    :goto_4
    return-void
.end method

.method static synthetic lambda$installParallelTransitionHooks$17(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1059
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->prepareDelegateForEarlyRemoteFinish(Ljava/lang/Object;)V

    .line 1060
    return-void
.end method

.method static synthetic lambda$installParallelTransitionHooks$18(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1065
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->prepareDelegateForEarlyRemoteFinish(Ljava/lang/Object;)V

    .line 1066
    return-void
.end method

.method static synthetic lambda$installParallelTransitionHooks$19(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1072
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 1075
    :cond_0
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 1076
    .local v0, "openingInfo":Ljava/lang/Object;
    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    .line 1077
    .local v1, "launchInfo":Ljava/lang/Object;
    if-eqz v0, :cond_5

    if-nez v1, :cond_1

    goto :goto_0

    .line 1080
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "$RemoteOpeningInfo"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1081
    return-void

    .line 1083
    :cond_2
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isWaitingStartedCallback"

    invoke-static {v0, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1084
    return-void

    .line 1086
    :cond_3
    const-string v2, "getDelegate"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1087
    .local v2, "delegate":Ljava/lang/Object;
    if-eqz v2, :cond_4

    invoke-static {v2, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isSameOpeningDelegateTarget(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1088
    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->prepareDelegateForEarlyRemoteFinish(Ljava/lang/Object;)V

    .line 1090
    :cond_4
    return-void

    .line 1078
    .end local v2    # "delegate":Ljava/lang/Object;
    :cond_5
    :goto_0
    return-void

    .line 1073
    .end local v0    # "openingInfo":Ljava/lang/Object;
    .end local v1    # "launchInfo":Ljava/lang/Object;
    :cond_6
    :goto_1
    return-void
.end method

.method static synthetic lambda$installParallelTransitionHooks$20(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 6
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1094
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 1095
    .local v0, "self":Ljava/lang/Object;
    if-eqz v0, :cond_7

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 1098
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1099
    return-void

    .line 1101
    :cond_1
    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 1102
    .local v1, "launchInfo":Ljava/lang/Object;
    if-nez v1, :cond_2

    .line 1103
    return-void

    .line 1105
    :cond_2
    const-string v2, "remoteOpeningInfo"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1106
    .local v2, "remoteOpeningInfo":Ljava/lang/Object;
    if-eqz v2, :cond_3

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1107
    const-string v4, "isFreeForm"

    invoke-static {v2, v4}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1108
    return-void

    .line 1110
    :cond_3
    const-string v3, "remoteClosingInfo"

    invoke-static {v0, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1111
    .local v3, "remoteClosingInfo":Ljava/lang/Object;
    if-eqz v3, :cond_6

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1113
    const-string v5, "getAnimationOngoing"

    invoke-static {v3, v5}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1112
    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    .line 1116
    :cond_4
    const-string v4, "getDelegate"

    invoke-static {v3, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1117
    .local v4, "delegate":Ljava/lang/Object;
    if-eqz v4, :cond_5

    invoke-static {v4, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isSameClosingDelegateTarget(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 1118
    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->prepareDelegateForEarlyRemoteFinish(Ljava/lang/Object;)V

    .line 1120
    :cond_5
    return-void

    .line 1114
    .end local v4    # "delegate":Ljava/lang/Object;
    :cond_6
    :goto_0
    return-void

    .line 1096
    .end local v1    # "launchInfo":Ljava/lang/Object;
    .end local v2    # "remoteOpeningInfo":Ljava/lang/Object;
    .end local v3    # "remoteClosingInfo":Ljava/lang/Object;
    :cond_7
    :goto_1
    return-void
.end method

.method static synthetic lambda$installParallelTransitionHooks$21(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1126
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 1127
    .local v0, "handler":Ljava/lang/Object;
    if-eqz v0, :cond_4

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1130
    :cond_0
    const-string v1, "player"

    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1131
    .local v1, "player":Ljava/lang/Object;
    if-eqz v1, :cond_3

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerForward(Ljava/lang/Object;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 1134
    :cond_1
    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    .line 1135
    .local v2, "event":Ljava/lang/Object;
    if-eqz v2, :cond_2

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isSameRemoteHandlerTarget(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 1136
    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->preparePlayerForEarlyRemoteFinish(Ljava/lang/Object;)V

    .line 1138
    :cond_2
    return-void

    .line 1132
    .end local v2    # "event":Ljava/lang/Object;
    :cond_3
    :goto_0
    return-void

    .line 1128
    .end local v1    # "player":Ljava/lang/Object;
    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$1(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 10
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 746
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 747
    .local v0, "player":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 748
    return-void

    .line 750
    :cond_0
    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    if-lez v1, :cond_1

    .line 751
    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v2

    goto :goto_0

    .line 752
    :cond_1
    move-object v1, v3

    :goto_0
    nop

    .line 753
    .local v1, "setupData":Ljava/lang/Object;
    if-eqz v1, :cond_2

    const-string v4, "getTarget"

    invoke-static {v1, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v3

    .line 754
    .local v4, "target":Ljava/lang/Object;
    :goto_1
    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetObject(Ljava/lang/Object;)Z

    move-result v5

    .line 755
    .local v5, "recentsTarget":Z
    const-wide/16 v6, 0x0

    if-eqz v5, :cond_3

    .line 756
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    move-result-object v8

    .line 757
    .local v8, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    const/4 v9, 0x1

    iput-boolean v9, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    .line 758
    iput-boolean v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    .line 759
    iput-object v3, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastDeformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    .line 760
    iput-wide v6, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    .line 761
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 762
    .end local v8    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    goto :goto_2

    .line 763
    :cond_3
    sget-object v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 764
    .local v8, "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v8, :cond_4

    .line 765
    iput-boolean v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    .line 766
    iput-boolean v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    .line 767
    iput-object v3, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastDeformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    .line 768
    iput-wide v6, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    .line 771
    .end local v8    # "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_4
    :goto_2
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$10(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 907
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 908
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_0

    .line 909
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 910
    .local v1, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_0

    .line 911
    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onPlayerTargetsOrPhaseChanged(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    .line 914
    .end local v1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_0
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$11(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 918
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 919
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_0

    .line 920
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 921
    .local v1, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_0

    .line 922
    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onPlayerTargetsOrPhaseChanged(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    .line 925
    .end local v1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_0
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$12(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 929
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 930
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_0

    .line 931
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 932
    .local v1, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_0

    .line 933
    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onPlayerTargetsOrPhaseChanged(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    .line 936
    .end local v1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_0
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$13(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 940
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 941
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_2

    .line 942
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerContainerPose(Ljava/lang/Object;)V

    .line 943
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 944
    .local v1, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_1

    .line 945
    iget v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->captureGen:I

    .line 946
    const/4 v2, 0x0

    iput-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    .line 947
    iput-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    .line 948
    iget-boolean v3, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-eqz v3, :cond_0

    .line 949
    iput-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    .line 950
    iput-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    .line 951
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    .line 952
    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->restoreHiddenLeashAlphaSafe(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    goto :goto_0

    .line 954
    :cond_0
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->releaseHiddenLeashOwnership(Ljava/lang/Object;)V

    goto :goto_0

    .line 957
    :cond_1
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->releaseHiddenLeashOwnership(Ljava/lang/Object;)V

    .line 960
    .end local v1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$14(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 7
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1000
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;

    .line 1001
    .local v0, "current":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;
    invoke-virtual {p0}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 1002
    .local v1, "updateInfo":Ljava/lang/Object;
    if-nez v1, :cond_0

    .line 1003
    return-void

    .line 1005
    :cond_0
    const/4 v2, 0x0

    const-string v3, "alpha"

    const/4 v4, 0x1

    if-eqz v0, :cond_4

    iget-object v5, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->player:Ljava/lang/Object;

    iget-object v6, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-ne v5, v6, :cond_4

    .line 1006
    iput-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->primaryUpdateInfo:Ljava/lang/Object;

    .line 1007
    iget-boolean v5, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->using3DContainerRender:Z

    if-eqz v5, :cond_2

    .line 1011
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v3, v2}, Lio/orvex/oneui/xposed/Refl;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 1012
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-boolean v2, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-eqz v2, :cond_1

    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-boolean v2, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    if-nez v2, :cond_5

    .line 1013
    :cond_1
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iput-boolean v4, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    .line 1014
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-object v3, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-boolean v5, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->opening:Z

    .line 1015
    invoke-static {v3, v5, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->recordLeashHiddenOwner(Ljava/lang/Object;ZZ)Z

    move-result v3

    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    goto :goto_0

    .line 1017
    :cond_2
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-boolean v2, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-nez v2, :cond_3

    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iget-boolean v2, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    if-eqz v2, :cond_5

    .line 1018
    :cond_3
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    .line 1019
    iget-object v2, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    .line 1020
    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-boolean v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->opening:Z

    invoke-static {v2, v4, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->recordLeashHiddenOwner(Ljava/lang/Object;ZZ)Z

    goto :goto_0

    .line 1022
    :cond_4
    if-nez v0, :cond_5

    iget-object v5, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerRendering3D(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1026
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v3, v2}, Lio/orvex/oneui/xposed/Refl;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 1027
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_UPDATE_INFOS:Ljava/util/Map;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1028
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    iget-object v3, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 1029
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iget-object v3, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-object v5, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 1031
    invoke-static {v5, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerForward(Ljava/lang/Object;Z)Z

    move-result v5

    .line 1029
    invoke-static {v3, v5, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->recordLeashHiddenOwner(Ljava/lang/Object;ZZ)Z

    move-result v3

    .line 1033
    .local v3, "recorded":Z
    if-eqz v2, :cond_5

    .line 1034
    iput-boolean v4, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    .line 1035
    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    .line 1038
    .end local v2    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v3    # "recorded":Z
    :cond_5
    :goto_0
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$15(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1042
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onAfterApplyContainer(Ljava/lang/Object;)V

    .line 1043
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$16(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1047
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onAfterApplyBackground(Ljava/lang/Object;)V

    .line 1048
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$2(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 7
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 775
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 776
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_7

    .line 777
    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    if-le v1, v2, :cond_0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v4, v4, v2

    .line 779
    invoke-virtual {v1, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 780
    :cond_0
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetPlayer(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    move v1, v3

    .line 781
    .local v1, "taskLaunch":Z
    :goto_0
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    move-result-object v4

    .line 782
    .local v4, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iput-boolean v1, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    .line 783
    iput-boolean v3, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    .line 784
    const-wide/16 v5, 0x0

    iput-wide v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    .line 785
    const/4 v5, 0x0

    if-eqz v1, :cond_3

    .line 786
    iput-object v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastDeformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    .line 787
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 788
    return-void

    .line 790
    :cond_3
    iput-boolean v3, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->swipe:Z

    .line 791
    iget-object v6, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->trajectory:Lio/orvex/oneui/xposed/genie/AppGenieTrajectory;

    invoke-virtual {v6}, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory;->reset()V

    .line 792
    iput-object v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->radiusTiming:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;

    .line 793
    invoke-virtual {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetPhaseState()V

    .line 794
    iget-object v6, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v6, :cond_4

    iget-object v6, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v6, v6

    if-lez v6, :cond_4

    .line 795
    iget-object v5, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v5, v5, v3

    goto :goto_1

    .line 796
    :cond_4
    nop

    :goto_1
    nop

    .line 797
    .local v5, "inputArg":Ljava/lang/Object;
    if-eqz v5, :cond_5

    const-string v6, "isForward"

    invoke-static {v5, v6, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 798
    :cond_5
    iput-boolean v3, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    .line 800
    :cond_6
    invoke-static {v0, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onPlayerTargetsOrPhaseChanged(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    .line 802
    .end local v1    # "taskLaunch":Z
    .end local v4    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v5    # "inputArg":Ljava/lang/Object;
    :cond_7
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$3(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 5
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 806
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 807
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_1

    .line 808
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetPlayer(Ljava/lang/Object;)Z

    move-result v1

    .line 809
    .local v1, "recentsTarget":Z
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    move-result-object v2

    .line 810
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iput-boolean v1, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    .line 811
    const/4 v3, 0x0

    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    .line 812
    const-wide/16 v3, 0x0

    iput-wide v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    .line 813
    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 814
    iput-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastDeformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    .line 815
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 816
    return-void

    .line 818
    :cond_0
    const/4 v4, 0x1

    iput-boolean v4, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->swipe:Z

    .line 819
    iget-object v4, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->trajectory:Lio/orvex/oneui/xposed/genie/AppGenieTrajectory;

    invoke-virtual {v4}, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory;->reset()V

    .line 820
    iput-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->radiusTiming:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$RadiusTiming;

    .line 821
    invoke-virtual {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetPhaseState()V

    .line 822
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->genieMotion:Lio/orvex/oneui/xposed/genie/AppGenieMotion;

    invoke-virtual {v3}, Lio/orvex/oneui/xposed/genie/AppGenieMotion;->onSwipeRelease()V

    .line 823
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->ba31kMotion:Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;

    invoke-virtual {v3}, Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;->onSwipeRelease()V

    .line 824
    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->onPlayerTargetsOrPhaseChanged(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    .line 826
    .end local v1    # "recentsTarget":Z
    .end local v2    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_1
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$4(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 8
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 830
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 831
    .local v0, "player":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 832
    return-void

    .line 838
    :cond_0
    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    if-le v1, v3, :cond_1

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v4, v4, v3

    .line 840
    invoke-virtual {v1, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    .line 841
    .local v1, "startedWithCatch":Z
    :goto_0
    sget-object v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 842
    .local v4, "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    const-wide/16 v5, 0x0

    if-nez v1, :cond_2

    if-eqz v4, :cond_2

    iget-boolean v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    if-eqz v7, :cond_2

    iget-boolean v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    if-nez v7, :cond_2

    .line 846
    iput-boolean v3, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    .line 847
    iput-wide v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    goto :goto_1

    .line 848
    :cond_2
    if-eqz v4, :cond_3

    .line 849
    iput-boolean v2, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    .line 850
    iput-wide v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    .line 852
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$5(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 856
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 857
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 858
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_2

    .line 859
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 860
    .local v1, "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    if-nez v2, :cond_1

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    if-nez v2, :cond_0

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-eqz v2, :cond_1

    .line 863
    :cond_0
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 865
    :cond_1
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    move-result-object v2

    .line 866
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    const/4 v3, 0x1

    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->swipe:Z

    .line 868
    .end local v1    # "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v2    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_2
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$6(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 871
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method static synthetic lambda$installPlayerHooks$7(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 875
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 876
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 877
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_1

    .line 878
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 879
    .local v1, "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    if-nez v2, :cond_0

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashHidden:Z

    if-eqz v2, :cond_1

    .line 880
    :cond_0
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 883
    .end local v1    # "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_1
    return-void
.end method

.method static synthetic lambda$installPlayerHooks$8(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 886
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method static synthetic lambda$installPlayerHooks$9(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 890
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 891
    .local v0, "player":Ljava/lang/Object;
    if-eqz v0, :cond_2

    .line 892
    const-string v1, "getContainerView"

    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 893
    .local v1, "oldView":Landroid/view/View;
    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v2, v2

    if-lez v2, :cond_0

    .line 894
    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    .line 895
    :cond_0
    const/4 v2, 0x0

    :goto_0
    nop

    .line 896
    .local v2, "newView":Landroid/view/View;
    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_1

    .line 897
    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearContainerPose(Landroid/view/View;)V

    .line 899
    :cond_1
    if-eqz v2, :cond_2

    if-eq v2, v1, :cond_2

    .line 900
    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearContainerPose(Landroid/view/View;)V

    .line 903
    .end local v1    # "oldView":Landroid/view/View;
    .end local v2    # "newView":Landroid/view/View;
    :cond_2
    return-void
.end method

.method static synthetic lambda$installSpeedHooks$24(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1429
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->applyCpiSpringToValueCalculator(Ljava/lang/Object;)V

    .line 1430
    return-void
.end method

.method static synthetic lambda$installSpeedHooks$25(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1435
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_ELIGIBLE_SPRING_PLAY:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 1436
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1437
    return-void

    .line 1439
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    const-string v2, "isWidget"

    invoke-static {v1, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1440
    .local v0, "isWidget":Z
    if-nez v0, :cond_1

    .line 1441
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_ELIGIBLE_SPRING_PLAY:Ljava/lang/ThreadLocal;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 1443
    :cond_1
    return-void
.end method

.method static synthetic lambda$installSpeedHooks$26(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1447
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_ELIGIBLE_SPRING_PLAY:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method static synthetic lambda$installSpeedHooks$27(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 7
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1451
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_ELIGIBLE_SPRING_PLAY:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1452
    return-void

    .line 1454
    :cond_0
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    goto :goto_2

    .line 1457
    :cond_1
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 1460
    :cond_2
    iget-object v0, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    .line 1461
    .local v0, "springConfig":Ljava/lang/Object;
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadBa31kConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    move-result-object v1

    .line 1462
    .local v1, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadGenieConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    move-result-object v2

    .line 1464
    .local v2, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    if-eqz v1, :cond_4

    .line 1465
    iget-boolean v3, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->closing:Z

    if-nez v3, :cond_3

    .line 1466
    return-void

    .line 1468
    :cond_3
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->linearizeSpringScaleInterpolator(Ljava/lang/Object;)V

    .line 1469
    iget-wide v3, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->closeSpeed:D

    iget-wide v5, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->bounce:D

    invoke-static {v0, v3, v4, v5, v6}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->tuneBa31kSpringConfig(Ljava/lang/Object;DD)V

    goto :goto_0

    .line 1470
    :cond_4
    iget-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->enabled:Z

    if-eqz v3, :cond_5

    iget-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closing:Z

    if-eqz v3, :cond_5

    .line 1471
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->linearizeSpringScaleInterpolator(Ljava/lang/Object;)V

    .line 1472
    iget-wide v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closeResponse:D

    invoke-static {v0, v3, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->tuneCpiGenieSpringConfig(Ljava/lang/Object;D)V

    .line 1474
    :cond_5
    :goto_0
    return-void

    .line 1458
    .end local v0    # "springConfig":Ljava/lang/Object;
    .end local v1    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v2    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    :cond_6
    :goto_1
    return-void

    .line 1455
    :cond_7
    :goto_2
    return-void
.end method

.method static synthetic lambda$installUpdateInfoHook$22(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 4
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1151
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;

    .line 1152
    .local v0, "current":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;
    if-eqz v0, :cond_0

    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->primaryUpdateInfo:Ljava/lang/Object;

    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-ne v1, v2, :cond_0

    iget-boolean v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->using3DContainerRender:Z

    if-nez v1, :cond_1

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_UPDATE_INFOS:Ljava/util/Map;

    iget-object v3, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 1155
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1156
    :cond_1
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1158
    :cond_2
    return-void
.end method

.method static synthetic lambda$installUpdateInfoHook$23(Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;)V
    .locals 10
    .param p0, "param"    # Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1161
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;

    .line 1162
    .local v0, "current":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;
    if-eqz v0, :cond_6

    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->primaryUpdateInfo:Ljava/lang/Object;

    iget-object v2, p0, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-ne v1, v2, :cond_6

    iget-object v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->deformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->using3DContainerRender:Z

    if-eqz v1, :cond_0

    goto :goto_2

    .line 1168
    :cond_0
    invoke-virtual {p0}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 1169
    .local v1, "res":Ljava/lang/Object;
    instance-of v2, v1, Landroid/graphics/Matrix;

    if-eqz v2, :cond_5

    move-object v2, v1

    check-cast v2, Landroid/graphics/Matrix;

    .local v2, "nativeMatrix":Landroid/graphics/Matrix;
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->crop:Landroid/graphics/Rect;

    if-eqz v3, :cond_5

    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->crop:Landroid/graphics/Rect;

    .line 1171
    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1174
    :cond_1
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->crop:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v6, v3

    .line 1175
    .local v6, "left":F
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->crop:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v7, v3

    .line 1176
    .local v7, "top":F
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->crop:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v8, v3

    .line 1177
    .local v8, "width":F
    iget-object v3, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->crop:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v9, v3

    .line 1178
    .local v9, "height":F
    const/4 v3, 0x0

    cmpg-float v4, v8, v3

    if-lez v4, :cond_4

    cmpg-float v3, v9, v3

    if-gtz v3, :cond_2

    goto :goto_0

    .line 1181
    :cond_2
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 1182
    .local v5, "deformAffine":Landroid/graphics/Matrix;
    iget-object v4, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->deformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    invoke-virtual/range {v4 .. v9}, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->writeAffineMatrix(Landroid/graphics/Matrix;FFFF)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1184
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3, v2}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 1185
    .local v3, "combined":Landroid/graphics/Matrix;
    invoke-virtual {v3, v5}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 1186
    invoke-virtual {p0, v3}, Lio/orvex/oneui/xposed/shim/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1188
    .end local v3    # "combined":Landroid/graphics/Matrix;
    :cond_3
    return-void

    .line 1179
    .end local v5    # "deformAffine":Landroid/graphics/Matrix;
    :cond_4
    :goto_0
    return-void

    .line 1172
    .end local v2    # "nativeMatrix":Landroid/graphics/Matrix;
    .end local v6    # "left":F
    .end local v7    # "top":F
    .end local v8    # "width":F
    .end local v9    # "height":F
    :cond_5
    :goto_1
    return-void

    .line 1166
    .end local v1    # "res":Ljava/lang/Object;
    :cond_6
    :goto_2
    return-void
.end method

.method static synthetic lambda$static$0()[F
    .locals 1

    .line 171
    const/16 v0, 0x10

    new-array v0, v0, [F

    return-object v0
.end method

.method private static linearizeSpringScaleInterpolator(Ljava/lang/Object;)V
    .locals 3
    .param p0, "springConfig"    # Ljava/lang/Object;

    .line 1544
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setScaleInterpolatorX1"

    invoke-static {p0, v2, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1545
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "setScaleInterpolatorY1"

    invoke-static {p0, v1, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1546
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setScaleInterpolatorX2"

    invoke-static {p0, v2, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1547
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "setScaleInterpolatorY2"

    invoke-static {p0, v1, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1548
    return-void
.end method

.method private static loadBa31kConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .locals 42

    .line 3440
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->getVersion()J

    move-result-wide v0

    .line 3441
    .local v0, "ver":J
    sget-wide v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kVersion:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_0

    .line 3442
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    return-object v2

    .line 3444
    :cond_0
    const-string v2, "ba31k_enabled"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 3446
    .local v2, "enabled":Z
    if-nez v2, :cond_1

    .line 3447
    const/4 v3, 0x0

    sput-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->lastBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    .line 3448
    sput-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    .line 3449
    sput-wide v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kVersion:J

    .line 3450
    return-object v3

    .line 3452
    :cond_1
    const-string v4, "ba31k_open"

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 3454
    .local v7, "open":Z
    const-string v4, "ba31k_close"

    invoke-static {v4, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 3456
    .local v8, "close":Z
    const-string v4, "ba31k_genie"

    invoke-static {v4, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 3458
    .local v4, "genie":Z
    const-string v6, "ba31k_droplet"

    invoke-static {v6, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v26

    .line 3460
    .local v26, "dropletFlag":Z
    const-string v6, "ba31k_app_blur"

    invoke-static {v6, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v25

    .line 3463
    .local v25, "appBlur":Z
    const-wide/16 v5, 0x0

    const/16 v9, 0xc8

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    const/16 v12, 0x64

    if-eqz v4, :cond_2

    .line 3464
    nop

    .line 3465
    const-string v13, "ba31k_genie_strength"

    invoke-static {v13, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 3464
    invoke-static {v13, v3, v9}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v13

    int-to-double v13, v13

    div-double/2addr v13, v10

    goto :goto_0

    .line 3470
    :cond_2
    move-wide v13, v5

    :goto_0
    nop

    .line 3471
    .local v13, "genieStrength":D
    if-eqz v26, :cond_3

    .line 3472
    nop

    .line 3473
    const-string v5, "ba31k_droplet_strength"

    invoke-static {v5, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 3472
    invoke-static {v5, v3, v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v5, v10

    goto :goto_1

    .line 3478
    :cond_3
    nop

    :goto_1
    nop

    .line 3480
    .local v5, "dropletStrength":D
    nop

    .line 3481
    const-string v15, "ba31k_open_speed"

    invoke-static {v15, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v15

    .line 3480
    move-wide/from16 v16, v10

    const/16 v10, 0x32

    invoke-static {v15, v10, v9}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v11

    move/from16 v27, v4

    .end local v4    # "genie":Z
    .local v27, "genie":Z
    int-to-double v3, v11

    div-double v3, v3, v16

    .line 3485
    .local v3, "openSpeedRatio":D
    nop

    .line 3486
    const-string v11, "ba31k_close_speed"

    invoke-static {v11, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 3485
    invoke-static {v11, v10, v9}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v11

    int-to-double v9, v11

    div-double v28, v9, v16

    .line 3490
    .local v28, "closeSpeedRatio":D
    nop

    .line 3491
    const-string v9, "ba31k_speed"

    invoke-static {v9, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 3490
    const/16 v10, 0x19

    invoke-static {v9, v10, v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v9

    int-to-double v9, v9

    div-double v30, v9, v16

    .line 3494
    .local v30, "speedRatio":D
    nop

    .line 3495
    const-string v9, "ba31k_duration"

    invoke-static {v9, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 3494
    const/16 v10, 0x32

    const/16 v11, 0xc8

    invoke-static {v9, v10, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v9

    int-to-double v9, v9

    div-double v32, v9, v16

    .line 3500
    .local v32, "durationRatio":D
    mul-double v9, v3, v30

    div-double v34, v9, v32

    const-wide v36, 0x3fd6666666666666L    # 0.35

    const-wide/high16 v38, 0x4000000000000000L    # 2.0

    invoke-static/range {v34 .. v39}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(DDD)D

    move-result-wide v9

    .line 3501
    .local v9, "openSpeed":D
    mul-double v20, v28, v30

    div-double v34, v20, v32

    invoke-static/range {v34 .. v39}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(DDD)D

    move-result-wide v20

    .line 3502
    .local v20, "closeSpeed":D
    nop

    .line 3503
    const-string v11, "ba31k_bounce"

    invoke-static {v11, v12}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 3502
    const/4 v15, 0x0

    invoke-static {v11, v15, v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v11

    move-wide/from16 v23, v13

    .end local v13    # "genieStrength":D
    .local v23, "genieStrength":D
    int-to-double v12, v11

    div-double v12, v12, v16

    .line 3506
    .local v12, "bounce":D
    nop

    .line 3507
    const-string v11, "ba31k_stiffness"

    const/16 v14, 0x64

    invoke-static {v11, v14}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 3506
    const/16 v14, 0x32

    const/16 v15, 0xc8

    invoke-static {v11, v14, v15}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v11

    int-to-double v14, v11

    div-double v14, v14, v16

    .line 3511
    .local v14, "stiffness":D
    nop

    .line 3512
    const-string v11, "ba31k_damping"

    move-wide/from16 v34, v0

    .end local v0    # "ver":J
    .local v34, "ver":J
    const/16 v0, 0x58

    invoke-static {v11, v0}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3511
    const/16 v1, 0x41

    const/16 v11, 0x64

    invoke-static {v0, v1, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v0

    int-to-double v0, v0

    div-double v0, v0, v16

    .line 3515
    .local v0, "damping":D
    nop

    .line 3516
    move-wide/from16 v36, v0

    .end local v0    # "damping":D
    .local v36, "damping":D
    const-string v0, "ba31k_initial_velocity"

    invoke-static {v0, v11}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3515
    const/4 v1, 0x0

    const/16 v11, 0xc8

    invoke-static {v0, v1, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v0

    int-to-double v0, v0

    div-double v0, v0, v16

    .line 3522
    .local v0, "initialVelocity":D
    move-wide/from16 v17, v12

    move-wide v11, v5

    .end local v5    # "dropletStrength":D
    .end local v12    # "bounce":D
    .local v11, "dropletStrength":D
    .local v17, "bounce":D
    new-instance v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    move-wide/from16 v40, v20

    move-wide/from16 v19, v14

    move-wide/from16 v15, v40

    move-wide v13, v9

    move-wide/from16 v9, v23

    move-wide/from16 v21, v36

    move-wide/from16 v23, v0

    .end local v0    # "initialVelocity":D
    .end local v14    # "stiffness":D
    .end local v20    # "closeSpeed":D
    .end local v36    # "damping":D
    .local v9, "genieStrength":D
    .local v13, "openSpeed":D
    .local v15, "closeSpeed":D
    .local v19, "stiffness":D
    .local v21, "damping":D
    .local v23, "initialVelocity":D
    invoke-direct/range {v6 .. v25}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;-><init>(ZZDDDDDDDDZ)V

    move-wide/from16 v23, v9

    .line 3534
    .end local v9    # "genieStrength":D
    .end local v21    # "damping":D
    .restart local v0    # "initialVelocity":D
    .local v6, "next":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .local v23, "genieStrength":D
    .restart local v36    # "damping":D
    sget-object v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->lastBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    .line 3535
    .local v5, "prev":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    if-eqz v5, :cond_4

    invoke-virtual {v6, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->sameParameters(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 3536
    :cond_4
    sput-object v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->lastBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    .line 3538
    :cond_5
    sput-object v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    .line 3539
    sput-wide v34, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedBa31kVersion:J

    .line 3540
    return-object v6
.end method

.method private static loadGenieConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .locals 20

    .line 3396
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->getVersion()J

    move-result-wide v0

    .line 3397
    .local v0, "ver":J
    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedGenieConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    .line 3398
    .local v2, "cached":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    if-eqz v2, :cond_0

    sget-wide v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedGenieVersion:J

    cmp-long v3, v3, v0

    if-nez v3, :cond_0

    .line 3399
    return-object v2

    .line 3401
    :cond_0
    const-string v3, "app_tilt_enabled"

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 3403
    .local v6, "enabled":Z
    const-string v3, "app_tilt_open"

    invoke-static {v3, v4}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 3405
    .local v7, "opening":Z
    const-string v3, "app_tilt_close"

    invoke-static {v3, v4}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 3407
    .local v8, "closing":Z
    nop

    .line 3408
    const-string v3, "app_tilt_reference_strength"

    const/16 v5, 0xc8

    invoke-static {v3, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 3407
    const/4 v9, 0x0

    const/16 v10, 0xc8

    invoke-static {v3, v9, v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v3

    int-to-double v10, v3

    const-wide v12, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v10, v12

    .line 3411
    .local v10, "strength":D
    nop

    .line 3412
    const-string v3, "app_genie_open_speed"

    const/16 v5, 0x5f

    invoke-static {v3, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 3411
    const/16 v14, 0x32

    const/16 v15, 0xa0

    invoke-static {v3, v14, v15}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v3

    move-wide/from16 v16, v12

    int-to-double v12, v3

    mul-double v12, v12, v16

    const-wide v18, 0x3fceb851eb851eb8L    # 0.24

    div-double v18, v18, v12

    .line 3416
    .local v18, "openResponse":D
    nop

    .line 3417
    const-string v3, "app_genie_close_speed"

    const/16 v5, 0x5a

    invoke-static {v3, v5}, Lio/orvex/oneui/settings/ModulePrefs;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 3416
    invoke-static {v3, v14, v15}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clampInt(III)I

    move-result v3

    int-to-double v12, v3

    mul-double v12, v12, v16

    const-wide v14, 0x3fd5810624dd2f1bL    # 0.336

    div-double v13, v14, v12

    .line 3421
    .local v13, "closeResponse":D
    const/4 v4, 0x0

    const-string v3, "app_genie_droplet"

    invoke-static {v3, v4}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    .line 3423
    .local v15, "droplet":Z
    const-string v3, "app_genie_trajectory"

    invoke-static {v3, v4}, Lio/orvex/oneui/settings/ModulePrefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v16

    .line 3425
    .local v16, "trajectory":Z
    new-instance v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    move-wide v9, v10

    move-wide/from16 v11, v18

    .end local v10    # "strength":D
    .end local v18    # "openResponse":D
    .local v9, "strength":D
    .local v11, "openResponse":D
    invoke-direct/range {v5 .. v16}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;-><init>(ZZZDDDZZ)V

    .line 3434
    .local v5, "next":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    sput-object v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedGenieConfig:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    .line 3435
    sput-wide v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->cachedGenieVersion:J

    .line 3436
    return-object v5
.end method

.method private static onAfterApplyBackground(Ljava/lang/Object;)V
    .locals 17
    .param p0, "player"    # Ljava/lang/Object;

    .line 2096
    move-object/from16 v0, p0

    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;

    .line 2097
    .local v1, "current":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;
    if-eqz v1, :cond_d

    iget-object v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->player:Ljava/lang/Object;

    if-eq v2, v0, :cond_0

    goto/16 :goto_1

    .line 2100
    :cond_0
    const-string v2, "getContainerView"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 2101
    .local v2, "container":Ljava/lang/Object;
    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 2102
    .local v3, "containerView":Landroid/view/View;
    if-nez v3, :cond_1

    .line 2103
    return-void

    .line 2105
    :cond_1
    iget-boolean v4, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->using3DContainerRender:Z

    if-eqz v4, :cond_b

    iget-object v4, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->stagedPose:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;

    if-nez v4, :cond_2

    goto/16 :goto_0

    .line 2118
    :cond_2
    iget-object v4, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->stagedPose:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;

    .line 2119
    .local v4, "pose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    iget-object v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgView:Landroid/view/View;

    .line 2120
    .local v5, "bgView":Landroid/view/View;
    if-eqz v5, :cond_4

    .line 2121
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Ljava/lang/Float;

    if-eqz v7, :cond_3

    check-cast v6, Ljava/lang/Float;

    .line 2122
    .local v6, "tagRadius":Ljava/lang/Float;
    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v7

    iput v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->cornerRadius:F

    .line 2124
    .end local v6    # "tagRadius":Ljava/lang/Float;
    :cond_3
    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v6

    iput v6, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgAlpha:F

    .line 2126
    :cond_4
    iget-object v6, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->fgView:Landroid/view/View;

    .line 2127
    .local v6, "fgView":Landroid/view/View;
    if-eqz v6, :cond_6

    .line 2128
    invoke-virtual {v6}, Landroid/view/View;->getAlpha()F

    move-result v7

    .line 2129
    .local v7, "rawFgAlpha":F
    iget-object v8, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->ba31k:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    if-eqz v8, :cond_5

    iget-object v8, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->deformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    if-eqz v8, :cond_5

    iget-wide v8, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->minimized:D

    const-wide v10, 0x3fc999999999999aL    # 0.2

    cmpl-double v8, v8, v10

    if-lez v8, :cond_5

    .line 2130
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    iget-wide v10, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->minimized:D

    sub-double/2addr v8, v10

    iget v10, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->nativeAlpha:F

    invoke-static {v8, v9, v10, v7}, Lio/orvex/oneui/xposed/genie/GenieIconProjection$SharedProjection;->computeIconAlpha(DFF)F

    move-result v7

    .line 2133
    :cond_5
    iput v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->fgAlpha:F

    .line 2135
    .end local v7    # "rawFgAlpha":F
    :cond_6
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v7

    .line 2136
    .local v7, "actualW":I
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v8

    .line 2137
    .local v8, "actualH":I
    if-lez v7, :cond_8

    if-lez v8, :cond_8

    iget-object v9, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->deformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    if-eqz v9, :cond_8

    int-to-float v9, v7

    iget v10, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->stagedW:F

    sub-float/2addr v9, v10

    .line 2140
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x3f000000    # 0.5f

    cmpl-float v9, v9, v10

    if-gtz v9, :cond_7

    int-to-float v9, v8

    iget v11, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->stagedH:F

    sub-float/2addr v9, v11

    .line 2141
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v9, v9, v10

    if-lez v9, :cond_8

    .line 2142
    :cond_7
    iget-object v10, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->deformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    iget-object v11, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->matrix:Landroid/graphics/Matrix;

    int-to-float v14, v7

    int-to-float v15, v8

    sget-object v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SCRATCH_16:Ljava/lang/ThreadLocal;

    .line 2143
    invoke-virtual {v9}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v16, v9

    check-cast v16, [F

    .line 2142
    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v10 .. v16}, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->writeProjectiveMatrix(Landroid/graphics/Matrix;FFFF[F)Z

    .line 2144
    int-to-float v9, v7

    iput v9, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->stagedW:F

    .line 2145
    int-to-float v9, v8

    iput v9, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->stagedH:F

    .line 2147
    :cond_8
    invoke-virtual {v3}, Landroid/view/View;->getClipToOutline()Z

    move-result v9

    if-nez v9, :cond_9

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Landroid/view/View;->getClipToOutline()Z

    move-result v9

    if-eqz v9, :cond_a

    .line 2148
    :cond_9
    invoke-static {v3, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->disableContainerOutlineClipping(Landroid/view/View;Landroid/view/View;)V

    .line 2150
    :cond_a
    return-void

    .line 2106
    .end local v4    # "pose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .end local v5    # "bgView":Landroid/view/View;
    .end local v6    # "fgView":Landroid/view/View;
    .end local v7    # "actualW":I
    .end local v8    # "actualH":I
    :cond_b
    :goto_0
    iget-boolean v4, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->widget:Z

    if-nez v4, :cond_c

    iget v4, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->nativeAlpha:F

    const v5, 0x3f7ae148    # 0.98f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_c

    iget v4, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->fgAlpha:F

    const v5, 0x3ca3d70a    # 0.02f

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_c

    .line 2109
    const-string v4, "getBackgroundView"

    invoke-static {v3, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    .line 2110
    .local v4, "bgView":Landroid/view/View;
    if-eqz v4, :cond_c

    .line 2111
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 2114
    .end local v4    # "bgView":Landroid/view/View;
    :cond_c
    return-void

    .line 2098
    .end local v2    # "container":Ljava/lang/Object;
    .end local v3    # "containerView":Landroid/view/View;
    :cond_d
    :goto_1
    return-void
.end method

.method private static onAfterApplyContainer(Ljava/lang/Object;)V
    .locals 4
    .param p0, "player"    # Ljava/lang/Object;

    .line 2153
    if-eqz p0, :cond_6

    .line 2154
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2155
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2161
    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerForward(Ljava/lang/Object;Z)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isTopPlayerOnStack(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 2164
    :cond_1
    const-string v0, "outputData"

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2165
    .local v0, "output":Ljava/lang/Object;
    if-nez v0, :cond_2

    .line 2166
    return-void

    .line 2168
    :cond_2
    const-string v1, "getContainerAlpha"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v1

    .line 2169
    .local v1, "containerAlpha":F
    const-string v2, "getContainerView"

    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 2170
    .local v2, "containerView":Landroid/view/View;
    if-eqz v2, :cond_3

    .line 2171
    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2173
    :cond_3
    const-string v3, "containerWidgetView"

    invoke-static {p0, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 2174
    .local v3, "widgetView":Landroid/view/View;
    if-eqz v3, :cond_4

    .line 2175
    invoke-virtual {v3, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2177
    :cond_4
    return-void

    .line 2162
    .end local v0    # "output":Ljava/lang/Object;
    .end local v1    # "containerAlpha":F
    .end local v2    # "containerView":Landroid/view/View;
    .end local v3    # "widgetView":Landroid/view/View;
    :cond_5
    :goto_0
    return-void

    .line 2156
    :cond_6
    :goto_1
    return-void
.end method

.method private static onBeforePlayerApply(Ljava/lang/Object;F)V
    .locals 104
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "rawProgress"    # F

    .line 1626
    move-object/from16 v0, p0

    if-eqz v0, :cond_6d

    .line 1627
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 1628
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_41

    .line 1632
    :cond_0
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 1636
    .local v10, "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v1, :cond_1

    if-eqz v10, :cond_1

    iget-boolean v1, v10, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->caughtActiveTransition:Z

    if-eqz v1, :cond_1

    move v1, v11

    goto :goto_0

    :cond_1
    move v1, v12

    :goto_0
    move/from16 v19, v1

    .line 1639
    .local v19, "movingCaught3D":Z
    const/4 v13, 0x0

    cmpg-float v1, p1, v13

    if-ltz v1, :cond_2

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->IN_MOVING:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    if-nez v19, :cond_3

    .line 1640
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1641
    return-void

    .line 1643
    :cond_3
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadGenieConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;

    move-result-object v7

    .line 1644
    .local v7, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->loadBa31kConfig()Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;

    move-result-object v14

    .line 1645
    .local v14, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    if-eqz v10, :cond_4

    iget-boolean v1, v10, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    if-eqz v1, :cond_4

    .line 1646
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1647
    return-void

    .line 1649
    :cond_4
    if-eqz v10, :cond_5

    iget-boolean v1, v10, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    if-eqz v1, :cond_5

    .line 1651
    invoke-static {v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v1

    if-eqz v1, :cond_5

    move v1, v11

    goto :goto_1

    :cond_5
    move v1, v12

    :goto_1
    move/from16 v20, v1

    .line 1652
    .local v20, "keepCapturedAfterRemoteFinish":Z
    iget-boolean v1, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->enabled:Z

    if-nez v1, :cond_6

    if-nez v14, :cond_6

    if-nez v20, :cond_6

    .line 1653
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1654
    return-void

    .line 1657
    :cond_6
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "isMultiTargets"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v21

    .line 1658
    .local v21, "isMultiTargets":Z
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "isWidget"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 1659
    .local v5, "isWidget":Z
    const-string v1, "inputData"

    invoke-static {v0, v1}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1660
    .local v1, "input":Ljava/lang/Object;
    const-string v2, "outputData"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .line 1661
    .local v15, "output":Ljava/lang/Object;
    if-nez v21, :cond_6c

    if-nez v15, :cond_7

    move-object/from16 v52, v1

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    goto/16 :goto_40

    .line 1666
    :cond_7
    const-string v2, "isForward"

    if-eqz v1, :cond_8

    .line 1667
    invoke-static {v1, v2, v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    goto :goto_2

    .line 1668
    :cond_8
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    :goto_2
    move/from16 v30, v2

    .line 1669
    .local v30, "opening":Z
    if-eqz v1, :cond_9

    const-string v2, "isRecents"

    invoke-static {v1, v2, v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_a

    .line 1670
    :cond_9
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetPlayer(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_a
    move v2, v11

    goto :goto_3

    :cond_b
    move v2, v12

    :goto_3
    move/from16 v44, v2

    .line 1671
    .local v44, "isRecents":Z
    if-eqz v44, :cond_c

    .line 1672
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1673
    return-void

    .line 1675
    :cond_c
    if-nez v30, :cond_d

    if-nez v5, :cond_d

    if-eqz v20, :cond_d

    move v2, v11

    goto :goto_4

    :cond_d
    move v2, v12

    :goto_4
    move/from16 v45, v2

    .line 1676
    .local v45, "parallelClosingFallback":Z
    if-eqz v14, :cond_10

    .line 1677
    if-nez v5, :cond_f

    if-eqz v30, :cond_e

    iget-boolean v2, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->opening:Z

    if-eqz v2, :cond_f

    goto :goto_5

    :cond_e
    iget-boolean v2, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->closing:Z

    if-eqz v2, :cond_f

    :goto_5
    move v2, v11

    goto :goto_7

    :cond_f
    move v2, v12

    goto :goto_7

    .line 1678
    :cond_10
    iget-boolean v2, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->enabled:Z

    if-eqz v2, :cond_12

    if-eqz v30, :cond_11

    iget-boolean v2, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->opening:Z

    if-eqz v2, :cond_12

    goto :goto_6

    :cond_11
    iget-boolean v2, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closing:Z

    if-eqz v2, :cond_12

    :goto_6
    move v2, v11

    goto :goto_7

    :cond_12
    move v2, v12

    :goto_7
    move/from16 v46, v2

    .line 1679
    .local v46, "allowed":Z
    if-nez v46, :cond_13

    if-nez v45, :cond_13

    .line 1680
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1681
    return-void

    .line 1684
    :cond_13
    const-string v2, "getRotation"

    invoke-static {v15, v2, v13}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v47

    .line 1685
    .local v47, "rotation":F
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isFixedOrientation"

    invoke-static {v0, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v48

    .line 1686
    .local v48, "isFixedOrientation":Z
    cmpl-float v2, v47, v13

    if-nez v2, :cond_6b

    if-eqz v48, :cond_14

    move-object/from16 v52, v1

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    move/from16 v3, v30

    goto/16 :goto_3f

    .line 1691
    :cond_14
    const-string v2, "screenSize"

    invoke-static {v0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, [I

    .line 1692
    .local v8, "screenSize":[I
    if-eqz v8, :cond_6a

    array-length v2, v8

    const/4 v9, 0x2

    if-lt v2, v9, :cond_6a

    aget v2, v8, v12

    if-lez v2, :cond_6a

    aget v2, v8, v11

    if-lez v2, :cond_6a

    aget v2, v8, v12

    aget v3, v8, v11

    if-lt v2, v3, :cond_15

    move-object/from16 v52, v1

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v68, v8

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    move/from16 v3, v30

    goto/16 :goto_3e

    .line 1700
    :cond_15
    aget v3, v8, v12

    .line 1701
    .local v3, "boundsW":I
    aget v4, v8, v11

    .line 1703
    .local v4, "boundsH":I
    const-string v2, "getCurrentRectF"

    invoke-static {v15, v2}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 1704
    .local v2, "rawRect":Landroid/graphics/RectF;
    if-eqz v2, :cond_69

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_16

    move-object/from16 v52, v1

    move-object/from16 v49, v2

    move/from16 v79, v3

    move/from16 v82, v4

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v68, v8

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    move/from16 v3, v30

    goto/16 :goto_3d

    .line 1708
    :cond_16
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    move-result-object v6

    .line 1709
    .local v6, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iget-object v11, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusableRect:Landroid/graphics/RectF;

    .line 1710
    .local v11, "rect":Landroid/graphics/RectF;
    invoke-virtual {v11, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1711
    iget-object v12, v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusableFullRect:Landroid/graphics/RectF;

    .line 1712
    .local v12, "fullRect":Landroid/graphics/RectF;
    int-to-float v9, v3

    int-to-float v0, v4

    invoke-virtual {v12, v13, v13, v9, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1713
    move-object v0, v6

    .end local v6    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v0, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iget-object v6, v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusableIconRect:Landroid/graphics/RectF;

    move-object v9, v0

    move-object/from16 v49, v2

    move/from16 v2, v30

    move-object/from16 v0, p0

    .end local v0    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v30    # "opening":Z
    .local v2, "opening":Z
    .local v9, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v49, "rawRect":Landroid/graphics/RectF;
    invoke-static/range {v0 .. v6}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->resolveIconRect(Ljava/lang/Object;Ljava/lang/Object;ZIIZLandroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v50

    .line 1717
    move-object/from16 v52, v1

    move v1, v3

    move v3, v4

    move/from16 v51, v5

    .end local v4    # "boundsH":I
    .end local v5    # "isWidget":Z
    .local v1, "boundsW":I
    .local v3, "boundsH":I
    .local v50, "iconRect":Landroid/graphics/RectF;
    .local v51, "isWidget":Z
    .local v52, "input":Ljava/lang/Object;
    if-eqz v46, :cond_1a

    if-nez v19, :cond_1a

    if-nez v14, :cond_1a

    iget-boolean v4, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->enabled:Z

    if-eqz v4, :cond_1a

    iget-boolean v4, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->trajectory:Z

    if-eqz v4, :cond_1a

    if-nez v51, :cond_1a

    if-eqz v50, :cond_1a

    .line 1724
    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19

    .line 1725
    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->height()F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_18

    .line 1726
    nop

    .line 1727
    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->height()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->height()F

    move-result v6

    sub-float/2addr v5, v6

    div-float/2addr v4, v5

    .line 1728
    .local v4, "trajProgress":F
    iget-object v5, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->trajectory:Lio/orvex/oneui/xposed/genie/AppGenieTrajectory;

    .line 1729
    invoke-virtual {v5, v4, v2}, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory;->sample(FZ)Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;

    move-result-object v5

    .line 1730
    .local v5, "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    if-eqz v5, :cond_17

    .line 1731
    nop

    .line 1732
    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v22

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->centerX()F

    move-result v23

    sub-float v22, v22, v23

    move/from16 v53, v13

    iget v13, v5, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;->x:F

    mul-float v22, v22, v13

    add-float v6, v6, v22

    .line 1733
    .local v6, "targetX":F
    nop

    .line 1734
    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerY()F

    move-result v22

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->centerY()F

    move-result v23

    sub-float v22, v22, v23

    move/from16 v23, v4

    .end local v4    # "trajProgress":F
    .local v23, "trajProgress":F
    iget v4, v5, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;->y:F

    mul-float v22, v22, v4

    add-float v13, v13, v22

    .line 1735
    .local v13, "targetY":F
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sub-float v4, v6, v4

    move/from16 v22, v4

    iget v4, v5, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;->blend:F

    mul-float v4, v4, v22

    .line 1736
    .local v4, "dx":F
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v22

    sub-float v22, v13, v22

    move/from16 v24, v6

    .end local v6    # "targetX":F
    .local v24, "targetX":F
    iget v6, v5, Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;->blend:F

    mul-float v6, v6, v22

    .line 1737
    .local v6, "dy":F
    invoke-virtual {v11, v4, v6}, Landroid/graphics/RectF;->offset(FF)V

    .line 1738
    move/from16 v22, v4

    .end local v4    # "dx":F
    .local v22, "dx":F
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v11}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v25, v5

    .end local v5    # "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    .local v25, "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    const-string v5, "setCurrentRectF"

    invoke-static {v15, v5, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1739
    iget v4, v11, Landroid/graphics/RectF;->left:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "setX"

    invoke-static {v15, v5, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1740
    iget v4, v11, Landroid/graphics/RectF;->top:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "setY"

    invoke-static {v15, v5, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 1730
    .end local v6    # "dy":F
    .end local v13    # "targetY":F
    .end local v22    # "dx":F
    .end local v23    # "trajProgress":F
    .end local v24    # "targetX":F
    .end local v25    # "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    .local v4, "trajProgress":F
    .restart local v5    # "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    :cond_17
    move/from16 v23, v4

    move-object/from16 v25, v5

    move/from16 v53, v13

    .end local v4    # "trajProgress":F
    .end local v5    # "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    .restart local v23    # "trajProgress":F
    .restart local v25    # "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    goto :goto_8

    .line 1725
    .end local v23    # "trajProgress":F
    .end local v25    # "sample":Lio/orvex/oneui/xposed/genie/AppGenieTrajectory$Position;
    :cond_18
    move/from16 v53, v13

    goto :goto_8

    .line 1724
    :cond_19
    move/from16 v53, v13

    goto :goto_8

    .line 1717
    :cond_1a
    move/from16 v53, v13

    .line 1745
    :goto_8
    if-eqz v50, :cond_1b

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1b

    const/4 v4, 0x1

    goto :goto_9

    :cond_1b
    const/4 v4, 0x0

    :goto_9
    move/from16 v54, v4

    .line 1746
    .local v54, "hasSource":Z
    if-eqz v54, :cond_1c

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpl-float v4, v4, v53

    if-lez v4, :cond_1c

    .line 1747
    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->height()F

    move-result v4

    int-to-float v5, v3

    div-float/2addr v4, v5

    goto :goto_a

    .line 1748
    :cond_1c
    const/high16 v4, 0x7fc00000    # Float.NaN

    :goto_a
    move/from16 v55, v4

    .line 1749
    .local v55, "rawAnchor":F
    if-eqz v51, :cond_1d

    const v4, 0x3f266666    # 0.65f

    goto :goto_b

    :cond_1d
    const v4, 0x3e99999a    # 0.3f

    :goto_b
    move/from16 v56, v4

    .line 1750
    .local v56, "maxAnchor":F
    invoke-static/range {v55 .. v55}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_1e

    const v4, 0x3c75c28f    # 0.015f

    cmpl-float v4, v55, v4

    if-ltz v4, :cond_1e

    cmpg-float v4, v55, v56

    if-gtz v4, :cond_1e

    .line 1751
    move/from16 v4, v55

    goto :goto_c

    .line 1752
    :cond_1e
    const v4, 0x3d851eb8    # 0.065f

    :goto_c
    move/from16 v57, v4

    .line 1753
    .local v57, "anchor":F
    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v4

    int-to-float v5, v3

    div-float v58, v4, v5

    .line 1754
    .local v58, "ratio":F
    sub-float v4, v58, v57

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v5, v13, v57

    div-float/2addr v4, v5

    move/from16 v5, v53

    invoke-static {v4, v5, v13}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v4

    .line 1755
    .local v4, "progress":F
    sub-float v5, v13, v58

    const v6, 0x3e4ccccd    # 0.2f

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v59

    .line 1757
    .local v59, "remaining":F
    if-eqz v54, :cond_1f

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    goto :goto_d

    :cond_1f
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    :goto_d
    move/from16 v60, v5

    .line 1758
    .local v60, "srcX":F
    if-eqz v54, :cond_20

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    goto :goto_e

    :cond_20
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    :goto_e
    move/from16 v61, v5

    .line 1759
    .local v61, "srcY":F
    if-eqz v54, :cond_21

    move v5, v13

    goto :goto_f

    :cond_21
    move/from16 v5, v59

    :goto_f
    move/from16 v62, v5

    .line 1760
    .local v62, "denomScale":F
    int-to-float v5, v1

    const/high16 v22, 0x3f000000    # 0.5f

    mul-float v5, v5, v22

    sub-float v5, v60, v5

    const/high16 v63, 0x40000000    # 2.0f

    mul-float v5, v5, v63

    int-to-float v6, v1

    mul-float v6, v6, v62

    div-float/2addr v5, v6

    .line 1761
    .local v5, "fromX":F
    int-to-float v6, v3

    mul-float v6, v6, v22

    sub-float v6, v61, v6

    mul-float v6, v6, v63

    move/from16 v64, v13

    int-to-float v13, v3

    mul-float v13, v13, v62

    div-float v65, v6, v13

    .line 1762
    .local v65, "fromY":F
    invoke-static/range {v58 .. v58}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_68

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_68

    invoke-static/range {v65 .. v65}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-nez v6, :cond_22

    move/from16 v79, v1

    move/from16 v82, v3

    move/from16 v31, v4

    move/from16 v78, v5

    move-object/from16 v40, v7

    move-object/from16 v68, v8

    move-object/from16 v69, v10

    move-object v4, v11

    move-object/from16 v73, v12

    move-object v12, v14

    move-object/from16 v22, v15

    move v3, v2

    move-object v2, v9

    goto/16 :goto_3c

    .line 1767
    :cond_22
    if-eqz v54, :cond_23

    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/16 v53, 0x0

    cmpl-float v6, v6, v53

    if-lez v6, :cond_23

    .line 1768
    invoke-virtual/range {v50 .. v50}, Landroid/graphics/RectF;->width()F

    move-result v6

    goto :goto_10

    .line 1769
    :cond_23
    int-to-float v6, v3

    mul-float v6, v6, v57

    :goto_10
    int-to-float v13, v1

    div-float v13, v6, v13

    .line 1770
    .local v13, "iconWidthF":F
    const/4 v6, 0x0

    .line 1771
    .local v6, "springActive":Z
    move/from16 v23, v3

    .end local v3    # "boundsH":I
    .local v23, "boundsH":I
    const-string v3, "springAnimPlayer"

    invoke-static {v0, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1772
    .local v3, "springObj":Ljava/lang/Object;
    if-eqz v3, :cond_25

    .line 1773
    move/from16 v24, v5

    .end local v5    # "fromX":F
    .local v24, "fromX":F
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move/from16 v25, v6

    .end local v6    # "springActive":Z
    .local v25, "springActive":Z
    const-string v6, "isPaused"

    invoke-static {v3, v6}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_24

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1774
    const-string v6, "isCanceled"

    invoke-static {v3, v6}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_24

    const/4 v5, 0x1

    goto :goto_11

    :cond_24
    const/4 v5, 0x0

    :goto_11
    move v6, v5

    move/from16 v66, v6

    .end local v25    # "springActive":Z
    .restart local v6    # "springActive":Z
    goto :goto_12

    .line 1772
    .end local v24    # "fromX":F
    .restart local v5    # "fromX":F
    :cond_25
    move/from16 v24, v5

    move/from16 v25, v6

    .end local v5    # "fromX":F
    .end local v6    # "springActive":Z
    .restart local v24    # "fromX":F
    .restart local v25    # "springActive":Z
    move/from16 v66, v25

    .line 1776
    .end local v25    # "springActive":Z
    .local v66, "springActive":Z
    :goto_12
    if-nez v2, :cond_27

    iget-boolean v5, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->swipe:Z

    if-nez v5, :cond_26

    if-eqz v66, :cond_27

    :cond_26
    const/4 v5, 0x1

    goto :goto_13

    :cond_27
    const/4 v5, 0x0

    :goto_13
    move/from16 v67, v5

    .line 1777
    .local v67, "swipe":Z
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 1779
    .local v5, "time":J
    if-eqz v46, :cond_29

    if-eqz v14, :cond_29

    move-object/from16 v25, v3

    .end local v3    # "springObj":Ljava/lang/Object;
    .local v25, "springObj":Ljava/lang/Object;
    iget-boolean v3, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->backdrop:Z

    if-eqz v3, :cond_28

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isTopPlayerOnStack(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 1780
    new-instance v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;

    move-object/from16 v68, v8

    move-object/from16 v26, v9

    .end local v8    # "screenSize":[I
    .end local v9    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v26, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v68, "screenSize":[I
    float-to-double v8, v4

    invoke-static {v8, v9, v2}, Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;->backdrop(DZ)D

    move-result-wide v8

    invoke-direct {v3, v8, v9, v5, v6}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;-><init>(DJ)V

    sput-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->backdropFrame:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$BackdropFrame;

    goto :goto_14

    .line 1779
    .end local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v68    # "screenSize":[I
    .restart local v8    # "screenSize":[I
    .restart local v9    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_28
    move-object/from16 v68, v8

    move-object/from16 v26, v9

    .end local v8    # "screenSize":[I
    .end local v9    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v68    # "screenSize":[I
    goto :goto_14

    .end local v25    # "springObj":Ljava/lang/Object;
    .end local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v68    # "screenSize":[I
    .restart local v3    # "springObj":Ljava/lang/Object;
    .restart local v8    # "screenSize":[I
    .restart local v9    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_29
    move-object/from16 v25, v3

    move-object/from16 v68, v8

    move-object/from16 v26, v9

    .line 1784
    .end local v3    # "springObj":Ljava/lang/Object;
    .end local v8    # "screenSize":[I
    .end local v9    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v25    # "springObj":Ljava/lang/Object;
    .restart local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v68    # "screenSize":[I
    :goto_14
    const/4 v8, 0x0

    .line 1785
    .local v8, "droplet":F
    if-eqz v46, :cond_2c

    if-nez v19, :cond_2c

    .line 1786
    if-eqz v14, :cond_2a

    .line 1787
    move-wide/from16 v40, v5

    .end local v5    # "time":J
    .local v40, "time":J
    float-to-double v5, v4

    move/from16 v31, v4

    .end local v4    # "progress":F
    .local v31, "progress":F
    iget-wide v3, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->droplet:D

    invoke-static {v5, v6, v2, v3, v4}, Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;->droplet(DZD)F

    move-result v8

    move v3, v2

    move-object v2, v7

    move/from16 v71, v8

    move-object/from16 v69, v10

    move/from16 v9, v23

    move/from16 v10, v24

    move-object/from16 v70, v25

    move-object/from16 v4, v26

    move/from16 v7, v31

    move-wide/from16 v5, v40

    goto :goto_16

    .line 1788
    .end local v31    # "progress":F
    .end local v40    # "time":J
    .restart local v4    # "progress":F
    .restart local v5    # "time":J
    :cond_2a
    move/from16 v31, v4

    move-wide/from16 v40, v5

    .end local v4    # "progress":F
    .end local v5    # "time":J
    .restart local v31    # "progress":F
    .restart local v40    # "time":J
    iget-boolean v3, v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->droplet:Z

    if-eqz v3, :cond_2b

    if-nez v51, :cond_2b

    .line 1789
    move v4, v2

    move-object/from16 v69, v10

    move/from16 v9, v23

    move/from16 v10, v24

    move-object/from16 v70, v25

    move-object/from16 v2, v26

    move/from16 v3, v31

    move-wide/from16 v5, v40

    .end local v23    # "boundsH":I
    .end local v24    # "fromX":F
    .end local v25    # "springObj":Ljava/lang/Object;
    .end local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v31    # "progress":F
    .end local v40    # "time":J
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v3, "progress":F
    .local v4, "opening":Z
    .restart local v5    # "time":J
    .local v9, "boundsH":I
    .local v10, "fromX":F
    .local v69, "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v70, "springObj":Ljava/lang/Object;
    invoke-static/range {v2 .. v7}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->computeGenieDroplet(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;FZJLio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;)F

    move-result v8

    move/from16 v102, v4

    move-object v4, v2

    move-object v2, v7

    move v7, v3

    move/from16 v3, v102

    move/from16 v71, v8

    .local v2, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .local v3, "opening":Z
    .local v4, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v7, "progress":F
    goto :goto_16

    .line 1788
    .end local v3    # "opening":Z
    .end local v4    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v5    # "time":J
    .end local v9    # "boundsH":I
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v70    # "springObj":Ljava/lang/Object;
    .local v2, "opening":Z
    .local v7, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .local v10, "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v23    # "boundsH":I
    .restart local v24    # "fromX":F
    .restart local v25    # "springObj":Ljava/lang/Object;
    .restart local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v31    # "progress":F
    .restart local v40    # "time":J
    :cond_2b
    move v3, v2

    move-object v2, v7

    move-object/from16 v69, v10

    move/from16 v9, v23

    move/from16 v10, v24

    move-object/from16 v70, v25

    move-object/from16 v4, v26

    move/from16 v7, v31

    move-wide/from16 v5, v40

    .end local v23    # "boundsH":I
    .end local v24    # "fromX":F
    .end local v25    # "springObj":Ljava/lang/Object;
    .end local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v31    # "progress":F
    .end local v40    # "time":J
    .local v2, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v3    # "opening":Z
    .restart local v4    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v5    # "time":J
    .local v7, "progress":F
    .restart local v9    # "boundsH":I
    .local v10, "fromX":F
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v70    # "springObj":Ljava/lang/Object;
    goto :goto_15

    .line 1785
    .end local v3    # "opening":Z
    .end local v9    # "boundsH":I
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v70    # "springObj":Ljava/lang/Object;
    .local v2, "opening":Z
    .local v4, "progress":F
    .local v7, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .local v10, "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v23    # "boundsH":I
    .restart local v24    # "fromX":F
    .restart local v25    # "springObj":Ljava/lang/Object;
    .restart local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_2c
    move v3, v2

    move-object v2, v7

    move-object/from16 v69, v10

    move/from16 v9, v23

    move/from16 v10, v24

    move-object/from16 v70, v25

    move v7, v4

    move-object/from16 v4, v26

    .line 1793
    .end local v23    # "boundsH":I
    .end local v24    # "fromX":F
    .end local v25    # "springObj":Ljava/lang/Object;
    .end local v26    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v2, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v3    # "opening":Z
    .local v4, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v7, "progress":F
    .restart local v9    # "boundsH":I
    .local v10, "fromX":F
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v70    # "springObj":Ljava/lang/Object;
    :goto_15
    move/from16 v71, v8

    .end local v8    # "droplet":F
    .local v71, "droplet":F
    :goto_16
    const-wide/16 v23, 0x0

    if-eqz v46, :cond_2e

    if-eqz v14, :cond_2d

    move-object/from16 v72, v11

    move-object/from16 v73, v12

    .end local v11    # "rect":Landroid/graphics/RectF;
    .end local v12    # "fullRect":Landroid/graphics/RectF;
    .local v72, "rect":Landroid/graphics/RectF;
    .local v73, "fullRect":Landroid/graphics/RectF;
    iget-wide v11, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->strength:D

    goto :goto_17

    .end local v72    # "rect":Landroid/graphics/RectF;
    .end local v73    # "fullRect":Landroid/graphics/RectF;
    .restart local v11    # "rect":Landroid/graphics/RectF;
    .restart local v12    # "fullRect":Landroid/graphics/RectF;
    :cond_2d
    move-object/from16 v72, v11

    move-object/from16 v73, v12

    .end local v11    # "rect":Landroid/graphics/RectF;
    .end local v12    # "fullRect":Landroid/graphics/RectF;
    .restart local v72    # "rect":Landroid/graphics/RectF;
    .restart local v73    # "fullRect":Landroid/graphics/RectF;
    iget-wide v11, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->strength:D

    goto :goto_17

    .end local v72    # "rect":Landroid/graphics/RectF;
    .end local v73    # "fullRect":Landroid/graphics/RectF;
    .restart local v11    # "rect":Landroid/graphics/RectF;
    .restart local v12    # "fullRect":Landroid/graphics/RectF;
    :cond_2e
    move-object/from16 v72, v11

    move-object/from16 v73, v12

    .end local v11    # "rect":Landroid/graphics/RectF;
    .end local v12    # "fullRect":Landroid/graphics/RectF;
    .restart local v72    # "rect":Landroid/graphics/RectF;
    .restart local v73    # "fullRect":Landroid/graphics/RectF;
    move-wide/from16 v11, v23

    :goto_17
    move-wide/from16 v74, v11

    .line 1794
    .local v74, "activeStrength":D
    cmpl-double v8, v74, v23

    if-nez v8, :cond_2f

    const/16 v53, 0x0

    cmpl-float v8, v71, v53

    if-nez v8, :cond_2f

    if-nez v45, :cond_2f

    .line 1795
    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1796
    return-void

    .line 1799
    :cond_2f
    const-string v8, "getCropRect"

    invoke-static {v15, v8}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Landroid/graphics/Rect;

    .line 1800
    .local v11, "crop":Landroid/graphics/Rect;
    const-string v8, "getRadius"

    const/4 v12, 0x0

    invoke-static {v15, v8, v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v8

    .line 1801
    .local v8, "currentRadius":F
    cmpl-float v25, v71, v12

    if-lez v25, :cond_31

    if-eqz v11, :cond_31

    invoke-virtual {v11}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_31

    .line 1802
    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v12

    move/from16 v25, v8

    .end local v8    # "currentRadius":F
    .local v25, "currentRadius":F
    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v8

    invoke-static {v12, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v22

    .line 1803
    .local v8, "limit":F
    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    if-eqz v12, :cond_30

    const/16 v53, 0x0

    cmpl-float v12, v25, v53

    if-ltz v12, :cond_30

    cmpg-float v12, v25, v8

    if-gez v12, :cond_30

    .line 1804
    sub-float v12, v8, v25

    mul-float v12, v12, v71

    add-float v12, v25, v12

    .line 1805
    .end local v25    # "currentRadius":F
    .local v12, "currentRadius":F
    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v22

    move/from16 v26, v8

    .end local v8    # "limit":F
    .local v26, "limit":F
    filled-new-array/range {v22 .. v22}, [Ljava/lang/Object;

    move-result-object v8

    move/from16 v22, v12

    .end local v12    # "currentRadius":F
    .local v22, "currentRadius":F
    const-string v12, "setRadius"

    invoke-static {v15, v12, v8}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v76, v22

    goto :goto_19

    .line 1803
    .end local v22    # "currentRadius":F
    .end local v26    # "limit":F
    .restart local v8    # "limit":F
    .restart local v25    # "currentRadius":F
    :cond_30
    move/from16 v26, v8

    .end local v8    # "limit":F
    .restart local v26    # "limit":F
    goto :goto_18

    .line 1801
    .end local v25    # "currentRadius":F
    .end local v26    # "limit":F
    .local v8, "currentRadius":F
    :cond_31
    move/from16 v25, v8

    .line 1810
    .end local v8    # "currentRadius":F
    .restart local v25    # "currentRadius":F
    :goto_18
    move/from16 v76, v25

    .end local v25    # "currentRadius":F
    .local v76, "currentRadius":F
    :goto_19
    move v8, v1

    .end local v1    # "boundsW":I
    .local v8, "boundsW":I
    float-to-double v0, v7

    const-wide/high16 v77, 0x3ff0000000000000L    # 1.0

    sub-double v0, v77, v0

    .line 1811
    .local v0, "minimized":D
    move v12, v7

    move/from16 v79, v8

    .end local v7    # "progress":F
    .end local v8    # "boundsW":I
    .local v12, "progress":F
    .local v79, "boundsW":I
    float-to-double v7, v13

    .line 1812
    .local v7, "iconWidth":D
    move-wide/from16 v27, v7

    .end local v7    # "iconWidth":D
    .local v27, "iconWidth":D
    float-to-double v7, v10

    add-double v7, v7, v77

    sub-double v7, v7, v27

    const-wide/high16 v25, 0x3fe0000000000000L    # 0.5

    mul-double v25, v25, v7

    .line 1813
    .local v25, "iconLeft":D
    if-nez v14, :cond_32

    if-nez v3, :cond_32

    if-nez v54, :cond_32

    .line 1814
    invoke-static/range {v65 .. v65}, Ljava/lang/Math;->abs(F)F

    move-result v7

    sub-float v7, v64, v7

    const/4 v8, 0x0

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3e75c28f    # 0.24f

    mul-float/2addr v7, v8

    add-float v7, v65, v7

    goto :goto_1a

    .line 1815
    :cond_32
    move/from16 v7, v65

    :goto_1a
    nop

    .line 1816
    .local v7, "rowF":F
    move v8, v12

    move/from16 v80, v13

    .end local v12    # "progress":F
    .end local v13    # "iconWidthF":F
    .local v8, "progress":F
    .local v80, "iconWidthF":F
    float-to-double v12, v7

    .line 1818
    .local v12, "row":D
    const-wide v29, 0x3fc0a3d70a3d70a4L    # 0.13

    move-wide/from16 v31, v12

    .end local v12    # "row":D
    .local v31, "row":D
    div-double v12, v0, v29

    .line 1819
    .local v12, "fullEdge":D
    sub-double v33, v77, v0

    const-wide v35, 0x3fceb851eb851eb8L    # 0.24

    if-eqz v67, :cond_33

    move-wide/from16 v29, v35

    :cond_33
    move/from16 v81, v7

    move/from16 v82, v8

    .end local v7    # "rowF":F
    .end local v8    # "progress":F
    .local v81, "rowF":F
    .local v82, "progress":F
    div-double v7, v33, v29

    .line 1820
    .local v7, "iconEdge":D
    invoke-static {v12, v13, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v37

    const-wide/16 v39, 0x0

    const-wide/high16 v41, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v37 .. v42}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(DDD)D

    move-result-wide v83

    .line 1821
    .local v83, "edge":D
    move-wide/from16 v85, v7

    .end local v7    # "iconEdge":D
    .local v85, "iconEdge":D
    iget-wide v7, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->strength:D

    mul-double v7, v7, v83

    mul-double v7, v7, v83

    const-wide/high16 v29, 0x4000000000000000L    # 2.0

    mul-double v29, v29, v83

    const-wide/high16 v33, 0x4008000000000000L    # 3.0

    sub-double v33, v33, v29

    mul-double v7, v7, v33

    .line 1825
    if-eqz v51, :cond_34

    const-wide v29, 0x3fe199999999999aL    # 0.55

    goto :goto_1b

    :cond_34
    move-wide/from16 v29, v77

    :goto_1b
    mul-double v7, v7, v29

    .line 1827
    .local v7, "intensity":D
    const/16 v87, 0x0

    .line 1828
    .local v87, "pose":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    const/16 v88, 0x0

    .line 1829
    .local v88, "visible":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    if-eqz v19, :cond_36

    .line 1833
    move-wide/from16 v89, v7

    .end local v7    # "intensity":D
    .local v89, "intensity":D
    iget-wide v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    const-wide/16 v22, 0x0

    cmp-long v7, v7, v22

    if-lez v7, :cond_35

    .line 1834
    iget-wide v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    sub-long v7, v5, v7

    long-to-double v7, v7

    const-wide v22, 0x3e112e0be826d695L    # 1.0E-9

    mul-double v33, v7, v22

    const-wide/16 v35, 0x0

    const-wide v37, 0x3fa999999999999aL    # 0.05

    invoke-static/range {v33 .. v38}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(DDD)D

    move-result-wide v7

    goto :goto_1c

    .line 1835
    :cond_35
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->getNominalFrameDtSec()D

    move-result-wide v7

    :goto_1c
    nop

    .line 1836
    .local v7, "dtSec":D
    iput-wide v5, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastCaughtMoveNs:J

    .line 1837
    move-wide/from16 v91, v12

    .end local v12    # "fullEdge":D
    .local v91, "fullEdge":D
    neg-double v12, v7

    const-wide v22, 0x3f989374bc6a7efaL    # 0.024

    div-double v12, v12, v22

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 1838
    .local v12, "remain":F
    iget-object v13, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastDeformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    invoke-static {v13, v12}, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->lerpToIdentity(Lio/orvex/oneui/xposed/genie/AppWindowDeformation;F)Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    move-result-object v87

    .line 1839
    iget-object v13, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->genieMotion:Lio/orvex/oneui/xposed/genie/AppGenieMotion;

    invoke-virtual {v13, v0, v1, v5, v6}, Lio/orvex/oneui/xposed/genie/AppGenieMotion;->syncToPosition(DJ)V

    .line 1840
    iget-object v13, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->ba31kMotion:Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;

    invoke-virtual {v13, v0, v1, v5, v6}, Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;->syncToPosition(DJ)V

    .line 1841
    .end local v7    # "dtSec":D
    .end local v12    # "remain":F
    move-wide/from16 v93, v0

    move-wide/from16 v40, v5

    move-wide/from16 v42, v27

    move-wide/from16 v95, v31

    move-wide/from16 v97, v89

    move-wide/from16 v89, v25

    goto/16 :goto_1f

    .end local v89    # "intensity":D
    .end local v91    # "fullEdge":D
    .local v7, "intensity":D
    .local v12, "fullEdge":D
    :cond_36
    move-wide/from16 v89, v7

    move-wide/from16 v91, v12

    .end local v7    # "intensity":D
    .end local v12    # "fullEdge":D
    .restart local v89    # "intensity":D
    .restart local v91    # "fullEdge":D
    if-eqz v46, :cond_3b

    cmpl-double v7, v74, v23

    if-eqz v7, :cond_3b

    .line 1842
    invoke-static {}, Lio/orvex/oneui/xposed/util/FramePacingPolicy;->getNominalFrameDtSec()D

    move-result-wide v42

    .line 1843
    .local v42, "nominalDt":D
    if-eqz v14, :cond_39

    .line 1844
    if-eqz v3, :cond_37

    goto :goto_1d

    :cond_37
    const-wide v35, 0x3fd5810624dd2f1bL    # 0.336

    :goto_1d
    iget-wide v7, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->stiffness:D

    .line 1845
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    div-double v35, v35, v7

    .line 1846
    invoke-virtual {v14, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->speed(Z)D

    move-result-wide v7

    div-double v33, v35, v7

    .line 1847
    .local v33, "response":D
    iget-wide v7, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->damping:D

    if-eqz v67, :cond_38

    const-wide v23, 0x3fb999999999999aL    # 0.1

    :cond_38
    add-double v35, v7, v23

    .line 1848
    .local v35, "damping":D
    iget-object v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->ba31kMotion:Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;

    sub-double v23, v77, v0

    iget-wide v12, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->strength:D

    move-wide/from16 v93, v0

    .end local v0    # "minimized":D
    .local v93, "minimized":D
    iget-wide v0, v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;->initialVelocity:D

    move-wide/from16 v37, v0

    move/from16 v39, v3

    move-wide/from16 v40, v5

    move-object/from16 v22, v7

    move-wide/from16 v29, v31

    move-wide/from16 v31, v12

    .end local v3    # "opening":Z
    .end local v5    # "time":J
    .end local v31    # "row":D
    .local v29, "row":D
    .local v39, "opening":Z
    .restart local v40    # "time":J
    invoke-virtual/range {v22 .. v43}, Lio/orvex/oneui/xposed/genie/Ba31kGenieMotion;->sample(DDDDDDDDZJD)Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    move-result-object v87

    .line 1860
    .end local v33    # "response":D
    .end local v35    # "damping":D
    .end local v39    # "opening":Z
    .restart local v3    # "opening":Z
    move-wide/from16 v42, v27

    move-wide/from16 v95, v29

    move-wide/from16 v97, v89

    move-wide/from16 v89, v25

    goto :goto_1f

    .line 1861
    .end local v29    # "row":D
    .end local v40    # "time":J
    .end local v93    # "minimized":D
    .restart local v0    # "minimized":D
    .restart local v5    # "time":J
    .restart local v31    # "row":D
    :cond_39
    move-wide/from16 v93, v0

    move-wide/from16 v40, v5

    move-wide/from16 v29, v31

    .end local v0    # "minimized":D
    .end local v5    # "time":J
    .end local v31    # "row":D
    .restart local v29    # "row":D
    .restart local v40    # "time":J
    .restart local v93    # "minimized":D
    iget-object v0, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->genieMotion:Lio/orvex/oneui/xposed/genie/AppGenieMotion;

    iget-wide v5, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->openResponse:D

    iget-wide v7, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;->closeResponse:D

    .line 1870
    if-eqz v67, :cond_3a

    const-wide v12, 0x3ff199999999999aL    # 1.1

    move-wide/from16 v38, v12

    goto :goto_1e

    :cond_3a
    move-wide/from16 v38, v77

    .line 1861
    :goto_1e
    move-object/from16 v22, v0

    move/from16 v33, v3

    move-wide/from16 v34, v5

    move-wide/from16 v36, v7

    move-wide/from16 v31, v89

    move-wide/from16 v23, v93

    .end local v3    # "opening":Z
    .end local v89    # "intensity":D
    .end local v93    # "minimized":D
    .local v23, "minimized":D
    .local v31, "intensity":D
    .local v33, "opening":Z
    invoke-virtual/range {v22 .. v43}, Lio/orvex/oneui/xposed/genie/AppGenieMotion;->update(DDDDDZDDDJD)Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    move-result-object v0

    .line 1873
    move-wide/from16 v89, v25

    move-wide/from16 v95, v29

    move-wide/from16 v97, v31

    move-wide/from16 v5, v42

    move-wide/from16 v42, v27

    .end local v23    # "minimized":D
    .end local v25    # "iconLeft":D
    .end local v27    # "iconWidth":D
    .end local v29    # "row":D
    .end local v31    # "intensity":D
    .end local v33    # "opening":Z
    .local v0, "candidate":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .restart local v3    # "opening":Z
    .local v5, "nominalDt":D
    .local v42, "iconWidth":D
    .local v89, "iconLeft":D
    .restart local v93    # "minimized":D
    .local v95, "row":D
    .local v97, "intensity":D
    if-eqz v0, :cond_3c

    invoke-virtual/range {v72 .. v72}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual/range {v72 .. v72}, Landroid/graphics/RectF;->height()F

    move-result v7

    invoke-virtual {v0, v1, v7}, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->isVisible(FF)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1874
    move-object/from16 v88, v0

    goto :goto_1f

    .line 1841
    .end local v40    # "time":J
    .end local v42    # "iconWidth":D
    .end local v93    # "minimized":D
    .end local v95    # "row":D
    .end local v97    # "intensity":D
    .local v0, "minimized":D
    .local v5, "time":J
    .restart local v25    # "iconLeft":D
    .restart local v27    # "iconWidth":D
    .local v31, "row":D
    .local v89, "intensity":D
    :cond_3b
    move-wide/from16 v93, v0

    move-wide/from16 v40, v5

    move-wide/from16 v42, v27

    move-wide/from16 v95, v31

    move-wide/from16 v97, v89

    move-wide/from16 v89, v25

    .line 1879
    .end local v0    # "minimized":D
    .end local v5    # "time":J
    .end local v25    # "iconLeft":D
    .end local v27    # "iconWidth":D
    .end local v31    # "row":D
    .restart local v40    # "time":J
    .restart local v42    # "iconWidth":D
    .local v89, "iconLeft":D
    .restart local v93    # "minimized":D
    .restart local v95    # "row":D
    .restart local v97    # "intensity":D
    :cond_3c
    :goto_1f
    const-string v0, "getWindowAlpha"

    move/from16 v1, v64

    invoke-static {v15, v0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v5

    .line 1880
    .local v5, "nativeAlpha":F
    const-string v0, "getBgAlpha"

    invoke-static {v15, v0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v36

    .line 1881
    .local v36, "bgAlpha":F
    const-string v0, "getFgAlpha"

    const/4 v8, 0x0

    invoke-static {v15, v0, v8}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v0

    .line 1883
    .local v0, "fgAlpha":F
    if-eqz v87, :cond_3d

    move-object/from16 v1, v87

    goto :goto_20

    :cond_3d
    move-object/from16 v1, v88

    .line 1884
    .local v1, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    :goto_20
    const v6, 0x3f7c28f6    # 0.985f

    if-eqz v3, :cond_3e

    if-nez v19, :cond_3e

    cmpl-float v7, v82, v6

    if-ltz v7, :cond_3e

    const/4 v7, 0x1

    goto :goto_21

    :cond_3e
    const/4 v7, 0x0

    :goto_21
    move/from16 v39, v7

    .line 1885
    .local v39, "handoffToLiveLeash":Z
    if-nez v3, :cond_3f

    const v7, 0x3ba3d70a    # 0.005f

    cmpg-float v7, v82, v7

    if-gtz v7, :cond_3f

    const v7, 0x3c23d70a    # 0.01f

    cmpg-float v7, v5, v7

    if-gtz v7, :cond_3f

    const/4 v7, 0x1

    goto :goto_22

    :cond_3f
    const/4 v7, 0x0

    :goto_22
    move/from16 v99, v7

    .line 1886
    .local v99, "settledAtIcon":Z
    if-eqz v39, :cond_40

    .line 1889
    const/4 v1, 0x0

    move-object v12, v1

    goto :goto_23

    .line 1890
    :cond_40
    if-nez v1, :cond_43

    if-nez v99, :cond_43

    if-nez v19, :cond_42

    iget-boolean v7, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    if-eqz v7, :cond_41

    cmpg-float v6, v82, v6

    if-ltz v6, :cond_42

    :cond_41
    if-nez v3, :cond_43

    iget-boolean v6, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    if-eqz v6, :cond_43

    .line 1896
    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v6

    if-eqz v6, :cond_43

    .line 1900
    :cond_42
    sget-object v1, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->IDENTITY:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    move-object v12, v1

    goto :goto_23

    .line 1902
    :cond_43
    move-object v12, v1

    .end local v1    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v12, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    :goto_23
    iput-object v12, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastDeformation:Lio/orvex/oneui/xposed/genie/AppWindowDeformation;

    .line 1904
    if-eqz v46, :cond_44

    if-eqz v14, :cond_44

    if-eqz v12, :cond_44

    const-wide v6, 0x3fc999999999999aL    # 0.2

    cmpl-double v1, v93, v6

    if-lez v1, :cond_44

    .line 1905
    sub-double v6, v77, v93

    invoke-static {v6, v7, v5, v0}, Lio/orvex/oneui/xposed/genie/GenieIconProjection$SharedProjection;->computeIconAlpha(DFF)F

    move-result v0

    move/from16 v37, v0

    goto :goto_24

    .line 1909
    :cond_44
    move/from16 v37, v0

    .end local v0    # "fgAlpha":F
    .local v37, "fgAlpha":F
    :goto_24
    iget-object v13, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusableCrop:Landroid/graphics/Rect;

    .line 1910
    .local v13, "safeCrop":Landroid/graphics/Rect;
    if-eqz v11, :cond_45

    .line 1911
    invoke-virtual {v13, v11}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move/from16 v1, v79

    goto :goto_25

    .line 1913
    :cond_45
    move/from16 v1, v79

    const/4 v0, 0x0

    .end local v79    # "boundsW":I
    .local v1, "boundsW":I
    invoke-virtual {v13, v0, v0, v1, v9}, Landroid/graphics/Rect;->set(IIII)V

    .line 1917
    :goto_25
    iget-boolean v0, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastOpeningKnown:Z

    if-eqz v0, :cond_46

    iget-boolean v0, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastOpening:Z

    if-eq v0, v3, :cond_46

    .line 1918
    invoke-virtual {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetPhaseState()V

    .line 1919
    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1920
    invoke-virtual {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->markRefreshCapture()V

    .line 1923
    :cond_46
    const/4 v0, 0x1

    iput-boolean v0, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastOpeningKnown:Z

    .line 1924
    iput-boolean v3, v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lastOpening:Z

    .line 1926
    const/16 v77, 0x0

    .line 1927
    .local v77, "using3DContainer":Z
    const/16 v29, 0x0

    .line 1928
    .local v29, "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    const/4 v0, 0x0

    if-nez v51, :cond_47

    if-nez v21, :cond_47

    .line 1929
    const-string v6, "getContainerView"

    move-object/from16 v7, p0

    invoke-static {v7, v6}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    goto :goto_26

    .line 1928
    :cond_47
    move-object/from16 v7, p0

    .line 1930
    move-object v6, v0

    :goto_26
    nop

    .line 1932
    .local v6, "containerView":Landroid/view/View;
    if-eqz v12, :cond_63

    if-eqz v6, :cond_63

    .line 1934
    invoke-virtual {v6}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v8

    if-eqz v8, :cond_62

    .line 1935
    if-eqz v19, :cond_49

    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v8

    if-nez v8, :cond_48

    goto :goto_27

    :cond_48
    move v0, v1

    move-object v7, v6

    move v1, v9

    move/from16 v78, v10

    move/from16 v31, v82

    const/4 v10, 0x2

    move-wide/from16 v102, v40

    move-object/from16 v40, v2

    move-object v2, v4

    move-object v4, v13

    move v13, v5

    move-wide/from16 v5, v102

    goto :goto_28

    .line 1936
    :cond_49
    :goto_27
    move-object v0, v7

    move v7, v9

    move/from16 v78, v10

    move-wide/from16 v8, v40

    const/4 v10, 0x2

    move-object/from16 v40, v2

    move-object v2, v6

    move v6, v1

    move-object v1, v4

    move/from16 v4, v82

    .end local v9    # "boundsH":I
    .end local v10    # "fromX":F
    .end local v82    # "progress":F
    .local v1, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v2, "containerView":Landroid/view/View;
    .local v4, "progress":F
    .local v6, "boundsW":I
    .local v7, "boundsH":I
    .local v8, "time":J
    .local v40, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .local v78, "fromX":F
    invoke-static/range {v0 .. v9}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ensureAppWindowCaptured(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/view/View;ZFFIIJ)V

    move-object v0, v2

    move-object v2, v1

    move v1, v7

    move-object v7, v0

    move/from16 v31, v4

    move v0, v6

    move-object v4, v13

    move v13, v5

    move-wide v5, v8

    .line 1947
    .end local v6    # "boundsW":I
    .end local v8    # "time":J
    .local v0, "boundsW":I
    .local v1, "boundsH":I
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v4, "safeCrop":Landroid/graphics/Rect;
    .local v5, "time":J
    .local v7, "containerView":Landroid/view/View;
    .local v13, "nativeAlpha":F
    .local v31, "progress":F
    :goto_28
    iget-object v8, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    .line 1948
    .local v8, "appBmp":Landroid/graphics/Bitmap;
    if-eqz v8, :cond_4a

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v9

    if-nez v9, :cond_4a

    const/4 v9, 0x1

    goto :goto_29

    :cond_4a
    const/4 v9, 0x0

    .line 1949
    .local v9, "hasCapturedBmp":Z
    :goto_29
    if-eqz v3, :cond_4d

    .line 1950
    if-eqz v9, :cond_4b

    move/from16 v33, v3

    .end local v3    # "opening":Z
    .restart local v33    # "opening":Z
    iget v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapQuality:I

    if-lt v3, v10, :cond_4c

    const/4 v3, 0x1

    goto :goto_2a

    .end local v33    # "opening":Z
    .restart local v3    # "opening":Z
    :cond_4b
    move/from16 v33, v3

    .end local v3    # "opening":Z
    .restart local v33    # "opening":Z
    :cond_4c
    const/4 v3, 0x0

    goto :goto_2a

    .line 1951
    .end local v33    # "opening":Z
    .restart local v3    # "opening":Z
    :cond_4d
    move/from16 v33, v3

    .end local v3    # "opening":Z
    .restart local v33    # "opening":Z
    move v3, v9

    :goto_2a
    nop

    .line 1953
    .local v3, "hasUsableBmp":Z
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v10

    int-to-float v10, v10

    move/from16 v41, v3

    .end local v3    # "hasUsableBmp":Z
    .local v41, "hasUsableBmp":Z
    const-string v3, "getBgWidth"

    invoke-static {v15, v3, v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v3

    .line 1954
    .local v3, "targetW":F
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v10

    int-to-float v10, v10

    move/from16 v22, v3

    .end local v3    # "targetW":F
    .local v22, "targetW":F
    const-string v3, "getBgHeight"

    invoke-static {v15, v3, v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v3

    .line 1955
    .local v3, "targetH":F
    const/16 v53, 0x0

    cmpg-float v10, v22, v53

    if-gtz v10, :cond_4e

    .line 1956
    int-to-float v10, v0

    move/from16 v32, v10

    .end local v22    # "targetW":F
    .local v10, "targetW":F
    goto :goto_2b

    .line 1955
    .end local v10    # "targetW":F
    .restart local v22    # "targetW":F
    :cond_4e
    move/from16 v32, v22

    .line 1958
    .end local v22    # "targetW":F
    .local v32, "targetW":F
    :goto_2b
    cmpg-float v10, v3, v53

    if-gtz v10, :cond_4f

    .line 1959
    int-to-float v3, v1

    move/from16 v27, v3

    goto :goto_2c

    .line 1958
    :cond_4f
    move/from16 v27, v3

    .line 1965
    .end local v3    # "targetH":F
    .local v27, "targetH":F
    :goto_2c
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusableMatrix:Landroid/graphics/Matrix;

    .line 1966
    .local v3, "poseMatrix":Landroid/graphics/Matrix;
    sget-object v10, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SCRATCH_16:Ljava/lang/ThreadLocal;

    .line 1967
    invoke-virtual {v10}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v28, v10

    check-cast v28, [F

    .line 1966
    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v23, v3

    move-object/from16 v22, v12

    move/from16 v26, v32

    .end local v3    # "poseMatrix":Landroid/graphics/Matrix;
    .end local v12    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .end local v32    # "targetW":F
    .local v22, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v23, "poseMatrix":Landroid/graphics/Matrix;
    .local v26, "targetW":F
    invoke-virtual/range {v22 .. v28}, Lio/orvex/oneui/xposed/genie/AppWindowDeformation;->writeProjectiveMatrix(Landroid/graphics/Matrix;FFFF[F)Z

    move-result v3

    move-object/from16 v10, v22

    move-object/from16 v12, v23

    .end local v22    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .end local v23    # "poseMatrix":Landroid/graphics/Matrix;
    .end local v26    # "targetW":F
    .local v10, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v12, "poseMatrix":Landroid/graphics/Matrix;
    .restart local v32    # "targetW":F
    if-eqz v3, :cond_61

    .line 1968
    const-string v3, "getScale"

    move/from16 v79, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .end local v0    # "boundsW":I
    .restart local v79    # "boundsW":I
    invoke-static {v15, v3, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v3

    .line 1969
    .local v3, "scale":F
    move/from16 v82, v1

    .end local v1    # "boundsH":I
    .local v82, "boundsH":I
    const-string v1, "getContainerScale"

    invoke-static {v15, v1, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v1

    .line 1970
    .local v1, "containerScale":F
    const v0, 0x38d1b717    # 1.0E-4f

    cmpl-float v22, v1, v0

    if-lez v22, :cond_50

    .line 1971
    div-float v22, v3, v1

    mul-float v22, v22, v76

    move/from16 v38, v22

    goto :goto_2d

    .line 1972
    :cond_50
    move/from16 v38, v76

    :goto_2d
    nop

    .line 1973
    .local v38, "viewRadius":F
    move/from16 v22, v0

    const-string v0, "getBackgroundView"

    invoke-static {v7, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v25

    .line 1974
    .local v25, "bgView":Landroid/view/View;
    const-string v0, "getForegroundView"

    invoke-static {v7, v0}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v26

    .line 1975
    .local v26, "fgView":Landroid/view/View;
    const/4 v0, 0x0

    .line 1976
    .local v0, "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    const/16 v23, 0x0

    .line 1979
    .local v23, "stagedPlaceholderAlpha":F
    const v24, 0x3b83126f    # 0.004f

    if-nez v41, :cond_52

    .line 1980
    const/16 v22, 0x0

    .line 1981
    .local v22, "stagedWinAlpha":F
    cmpl-float v24, v13, v24

    if-lez v24, :cond_51

    .line 1982
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getPlaceholderBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1983
    move/from16 v23, v13

    .line 1984
    move-object/from16 v24, v0

    const/4 v0, 0x1

    .end local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v24, "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    iput-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShown:Z

    move/from16 v100, v1

    move/from16 v101, v3

    move/from16 v35, v22

    move/from16 v34, v23

    move-object/from16 v0, v24

    goto/16 :goto_30

    .line 1981
    .end local v24    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    :cond_51
    move-object/from16 v16, v0

    const/4 v0, 0x1

    .end local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v16, "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    move/from16 v100, v1

    move/from16 v101, v3

    move-object/from16 v0, v16

    move/from16 v35, v22

    move/from16 v34, v23

    goto/16 :goto_30

    .line 1986
    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .end local v22    # "stagedWinAlpha":F
    .restart local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    :cond_52
    move-object/from16 v16, v0

    const/4 v0, 0x1

    .end local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    iget-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lateBitmapReveal:Z

    if-eqz v0, :cond_56

    .line 1987
    move/from16 v100, v1

    .end local v1    # "containerScale":F
    .local v100, "containerScale":F
    iget-wide v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapFirstReadyNs:J

    sub-long v0, v5, v0

    long-to-float v0, v0

    const v1, 0x4cd1cef0    # 1.1E8f

    div-float/2addr v0, v1

    move/from16 v101, v3

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .end local v3    # "scale":F
    .local v101, "scale":F
    invoke-static {v0, v3, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v0

    .line 1991
    .local v0, "revealT":F
    mul-float v1, v0, v0

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v63, v63, v0

    sub-float v3, v3, v63

    mul-float/2addr v1, v3

    .line 1992
    .local v1, "smoothReveal":F
    mul-float v3, v13, v1

    .line 1993
    .local v3, "stagedWinAlpha":F
    const v30, 0x3f7fbe77    # 0.999f

    cmpl-float v30, v0, v30

    if-ltz v30, :cond_53

    .line 1994
    move/from16 v30, v0

    const/4 v0, 0x0

    .end local v0    # "revealT":F
    .local v30, "revealT":F
    iput-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->lateBitmapReveal:Z

    .line 1995
    const/16 v17, 0x0

    move/from16 v22, v3

    move-object/from16 v0, v16

    move/from16 v23, v17

    .end local v23    # "stagedPlaceholderAlpha":F
    .local v17, "stagedPlaceholderAlpha":F
    goto :goto_2f

    .line 1999
    .end local v17    # "stagedPlaceholderAlpha":F
    .end local v30    # "revealT":F
    .restart local v0    # "revealT":F
    .restart local v23    # "stagedPlaceholderAlpha":F
    :cond_53
    move/from16 v30, v0

    const/4 v0, 0x0

    .end local v0    # "revealT":F
    .restart local v30    # "revealT":F
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v34, v0, v3

    .line 2000
    .local v34, "denom":F
    cmpl-float v22, v34, v22

    if-lez v22, :cond_54

    .line 2001
    sub-float v22, v13, v3

    move/from16 v35, v1

    .end local v1    # "smoothReveal":F
    .local v35, "smoothReveal":F
    div-float v1, v22, v34

    move/from16 v22, v3

    const/4 v3, 0x0

    .end local v3    # "stagedWinAlpha":F
    .restart local v22    # "stagedWinAlpha":F
    invoke-static {v1, v3, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v0

    goto :goto_2e

    .line 2002
    .end local v22    # "stagedWinAlpha":F
    .end local v35    # "smoothReveal":F
    .restart local v1    # "smoothReveal":F
    .restart local v3    # "stagedWinAlpha":F
    :cond_54
    move/from16 v35, v1

    move/from16 v22, v3

    .end local v1    # "smoothReveal":F
    .end local v3    # "stagedWinAlpha":F
    .restart local v22    # "stagedWinAlpha":F
    .restart local v35    # "smoothReveal":F
    const/4 v0, 0x0

    :goto_2e
    nop

    .line 2003
    .end local v23    # "stagedPlaceholderAlpha":F
    .local v0, "stagedPlaceholderAlpha":F
    cmpl-float v1, v0, v24

    if-lez v1, :cond_55

    .line 2004
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getPlaceholderBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    move/from16 v23, v0

    move-object v0, v1

    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v1, "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    goto :goto_2f

    .line 2003
    .end local v1    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    :cond_55
    move/from16 v23, v0

    move-object/from16 v0, v16

    .line 2007
    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .end local v30    # "revealT":F
    .end local v34    # "denom":F
    .end local v35    # "smoothReveal":F
    .local v0, "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v23    # "stagedPlaceholderAlpha":F
    :goto_2f
    move/from16 v35, v22

    move/from16 v34, v23

    goto :goto_30

    .line 2008
    .end local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .end local v22    # "stagedWinAlpha":F
    .end local v100    # "containerScale":F
    .end local v101    # "scale":F
    .local v1, "containerScale":F
    .local v3, "scale":F
    .restart local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    :cond_56
    move/from16 v100, v1

    move/from16 v101, v3

    .end local v1    # "containerScale":F
    .end local v3    # "scale":F
    .restart local v100    # "containerScale":F
    .restart local v101    # "scale":F
    move/from16 v22, v13

    move-object/from16 v0, v16

    move/from16 v35, v22

    move/from16 v34, v23

    .line 2011
    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .end local v23    # "stagedPlaceholderAlpha":F
    .restart local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v34, "stagedPlaceholderAlpha":F
    .local v35, "stagedWinAlpha":F
    :goto_30
    iget-object v1, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusablePose:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;

    .line 2012
    .end local v29    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .local v1, "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    nop

    .line 2016
    move/from16 v3, v33

    move/from16 v33, v27

    if-eqz v41, :cond_57

    move-object/from16 v27, v8

    goto :goto_31

    :cond_57
    const/16 v27, 0x0

    .end local v27    # "targetH":F
    .local v3, "opening":Z
    .local v33, "targetH":F
    :goto_31
    if-eqz v41, :cond_58

    move-object/from16 v16, v0

    .end local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    iget-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapOpaque:Z

    if-eqz v0, :cond_59

    const/16 v29, 0x1

    goto :goto_32

    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    :cond_58
    move-object/from16 v16, v0

    .end local v0    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .restart local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    :cond_59
    const/16 v29, 0x0

    .line 2012
    :goto_32
    move-object/from16 v22, v1

    move/from16 v30, v3

    move-wide/from16 v23, v5

    move-object/from16 v28, v16

    .end local v1    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .end local v3    # "opening":Z
    .end local v5    # "time":J
    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v22, "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .local v23, "time":J
    .local v28, "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v30, "opening":Z
    invoke-virtual/range {v22 .. v38}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->update(JLandroid/view/View;Landroid/view/View;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZZFFFFFFFF)V

    .line 2028
    move-object/from16 v0, v22

    move-object/from16 v1, v25

    .end local v22    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .end local v23    # "time":J
    .end local v25    # "bgView":Landroid/view/View;
    .end local v28    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .local v0, "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .local v1, "bgView":Landroid/view/View;
    .restart local v5    # "time":J
    .restart local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_5a

    .line 2029
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    goto :goto_33

    .line 2030
    :cond_5a
    const/4 v3, 0x0

    :goto_33
    nop

    .line 2031
    .local v3, "prevBound":Landroid/view/View;
    if-eq v3, v7, :cond_5c

    .line 2032
    if-eqz v3, :cond_5b

    .line 2033
    invoke-static {v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearContainerPose(Landroid/view/View;)V

    .line 2035
    :cond_5b
    move-object/from16 v17, v3

    .end local v3    # "prevBound":Landroid/view/View;
    .local v17, "prevBound":Landroid/view/View;
    sget-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->VIEW_POSES:Ljava/util/Map;

    invoke-interface {v3, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2036
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    goto :goto_34

    .line 2031
    .end local v17    # "prevBound":Landroid/view/View;
    .restart local v3    # "prevBound":Landroid/view/View;
    :cond_5c
    move-object/from16 v17, v3

    .line 2038
    .end local v3    # "prevBound":Landroid/view/View;
    .restart local v17    # "prevBound":Landroid/view/View;
    :goto_34
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_5d

    .line 2039
    iget-object v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    goto :goto_35

    .line 2040
    :cond_5d
    const/4 v3, 0x0

    :goto_35
    nop

    .line 2041
    .local v3, "prevClipDisabled":Landroid/view/View;
    if-ne v3, v7, :cond_60

    .line 2042
    invoke-virtual {v7}, Landroid/view/View;->getClipToOutline()Z

    move-result v22

    if-nez v22, :cond_60

    if-eqz v1, :cond_5f

    .line 2043
    invoke-virtual {v1}, Landroid/view/View;->getClipToOutline()Z

    move-result v22

    if-eqz v22, :cond_5e

    goto :goto_36

    :cond_5e
    move-object/from16 v22, v0

    goto :goto_37

    .line 2042
    :cond_5f
    move-object/from16 v22, v0

    goto :goto_37

    .line 2044
    :cond_60
    :goto_36
    invoke-static {v7, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->disableContainerOutlineClipping(Landroid/view/View;Landroid/view/View;)V

    .line 2045
    move-object/from16 v22, v0

    .end local v0    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .restart local v22    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    .line 2047
    :goto_37
    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    .line 2048
    const/16 v77, 0x1

    move-object/from16 v29, v22

    move/from16 v0, v77

    goto :goto_39

    .line 1966
    .end local v3    # "prevClipDisabled":Landroid/view/View;
    .end local v16    # "stagedPlaceholderBmp":Landroid/graphics/Bitmap;
    .end local v17    # "prevBound":Landroid/view/View;
    .end local v22    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .end local v26    # "fgView":Landroid/view/View;
    .end local v30    # "opening":Z
    .end local v34    # "stagedPlaceholderAlpha":F
    .end local v35    # "stagedWinAlpha":F
    .end local v38    # "viewRadius":F
    .end local v79    # "boundsW":I
    .end local v82    # "boundsH":I
    .end local v100    # "containerScale":F
    .end local v101    # "scale":F
    .local v0, "boundsW":I
    .local v1, "boundsH":I
    .restart local v27    # "targetH":F
    .restart local v29    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .local v33, "opening":Z
    :cond_61
    move/from16 v79, v0

    move/from16 v82, v1

    move/from16 v30, v33

    move/from16 v33, v27

    .end local v0    # "boundsW":I
    .end local v1    # "boundsH":I
    .end local v27    # "targetH":F
    .restart local v30    # "opening":Z
    .local v33, "targetH":F
    .restart local v79    # "boundsW":I
    .restart local v82    # "boundsH":I
    goto :goto_38

    .line 1934
    .end local v7    # "containerView":Landroid/view/View;
    .end local v8    # "appBmp":Landroid/graphics/Bitmap;
    .end local v30    # "opening":Z
    .end local v31    # "progress":F
    .end local v32    # "targetW":F
    .end local v33    # "targetH":F
    .end local v41    # "hasUsableBmp":Z
    .end local v78    # "fromX":F
    .end local v79    # "boundsW":I
    .local v1, "boundsW":I
    .local v2, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .local v3, "opening":Z
    .local v4, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v5, "nativeAlpha":F
    .local v6, "containerView":Landroid/view/View;
    .local v9, "boundsH":I
    .local v10, "fromX":F
    .local v12, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v13, "safeCrop":Landroid/graphics/Rect;
    .local v40, "time":J
    .local v82, "progress":F
    :cond_62
    move/from16 v79, v1

    move/from16 v30, v3

    move-object v7, v6

    move/from16 v78, v10

    move-object v10, v12

    move/from16 v31, v82

    move/from16 v82, v9

    move-wide/from16 v102, v40

    move-object/from16 v40, v2

    move-object v2, v4

    move-object v4, v13

    move v13, v5

    move-wide/from16 v5, v102

    .end local v1    # "boundsW":I
    .end local v3    # "opening":Z
    .end local v6    # "containerView":Landroid/view/View;
    .end local v9    # "boundsH":I
    .end local v12    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v4, "safeCrop":Landroid/graphics/Rect;
    .local v5, "time":J
    .restart local v7    # "containerView":Landroid/view/View;
    .local v10, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v13, "nativeAlpha":F
    .restart local v30    # "opening":Z
    .restart local v31    # "progress":F
    .local v40, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v78    # "fromX":F
    .restart local v79    # "boundsW":I
    .local v82, "boundsH":I
    goto :goto_38

    .line 1932
    .end local v7    # "containerView":Landroid/view/View;
    .end local v30    # "opening":Z
    .end local v31    # "progress":F
    .end local v78    # "fromX":F
    .end local v79    # "boundsW":I
    .restart local v1    # "boundsW":I
    .local v2, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v3    # "opening":Z
    .local v4, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v5, "nativeAlpha":F
    .restart local v6    # "containerView":Landroid/view/View;
    .restart local v9    # "boundsH":I
    .local v10, "fromX":F
    .restart local v12    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v13, "safeCrop":Landroid/graphics/Rect;
    .local v40, "time":J
    .local v82, "progress":F
    :cond_63
    move/from16 v79, v1

    move/from16 v30, v3

    move-object v7, v6

    move/from16 v78, v10

    move-object v10, v12

    move/from16 v31, v82

    move/from16 v82, v9

    move-wide/from16 v102, v40

    move-object/from16 v40, v2

    move-object v2, v4

    move-object v4, v13

    move v13, v5

    move-wide/from16 v5, v102

    .line 2052
    .end local v1    # "boundsW":I
    .end local v3    # "opening":Z
    .end local v6    # "containerView":Landroid/view/View;
    .end local v9    # "boundsH":I
    .end local v12    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v4, "safeCrop":Landroid/graphics/Rect;
    .local v5, "time":J
    .restart local v7    # "containerView":Landroid/view/View;
    .local v10, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v13, "nativeAlpha":F
    .restart local v30    # "opening":Z
    .restart local v31    # "progress":F
    .local v40, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v78    # "fromX":F
    .restart local v79    # "boundsW":I
    .local v82, "boundsH":I
    :goto_38
    move/from16 v0, v77

    .end local v77    # "using3DContainer":Z
    .local v0, "using3DContainer":Z
    :goto_39
    iput-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    .line 2053
    if-nez v0, :cond_64

    .line 2054
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerContainerPose(Ljava/lang/Object;)V

    .line 2055
    const/4 v1, 0x0

    iput-object v1, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->boundPoseContainer:Ljava/lang/ref/WeakReference;

    .line 2056
    iput-object v1, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->clipDisabledContainer:Ljava/lang/ref/WeakReference;

    .line 2057
    if-nez v51, :cond_64

    const v1, 0x3f7ae148    # 0.98f

    cmpl-float v1, v13, v1

    if-ltz v1, :cond_64

    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float v1, v37, v1

    if-gtz v1, :cond_64

    .line 2058
    const/16 v53, 0x0

    invoke-static/range {v53 .. v53}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "setBgAlpha"

    invoke-static {v15, v3, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2062
    :cond_64
    move/from16 v17, v0

    .end local v0    # "using3DContainer":Z
    .local v17, "using3DContainer":Z
    iget-object v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->reusableFrame:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;

    .line 2063
    .local v0, "frame":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;
    move-object/from16 v1, p0

    move-object v3, v4

    move-object/from16 v24, v7

    move-object/from16 v16, v10

    move-object/from16 v23, v11

    move-object v12, v14

    move-object/from16 v22, v15

    move-object/from16 v18, v29

    move/from16 v8, v30

    move/from16 v7, v31

    move/from16 v14, v36

    move/from16 v15, v37

    move/from16 v9, v51

    move-object/from16 v4, v72

    move-wide v10, v5

    move-wide/from16 v5, v93

    .end local v11    # "crop":Landroid/graphics/Rect;
    .end local v29    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .end local v30    # "opening":Z
    .end local v31    # "progress":F
    .end local v36    # "bgAlpha":F
    .end local v37    # "fgAlpha":F
    .end local v51    # "isWidget":Z
    .end local v72    # "rect":Landroid/graphics/RectF;
    .end local v93    # "minimized":D
    .local v3, "safeCrop":Landroid/graphics/Rect;
    .local v4, "rect":Landroid/graphics/RectF;
    .local v5, "minimized":D
    .local v7, "progress":F
    .local v8, "opening":Z
    .local v9, "isWidget":Z
    .local v10, "time":J
    .local v12, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .local v14, "bgAlpha":F
    .local v15, "fgAlpha":F
    .local v16, "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .local v18, "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .local v22, "output":Ljava/lang/Object;
    .local v23, "crop":Landroid/graphics/Rect;
    .local v24, "containerView":Landroid/view/View;
    invoke-virtual/range {v0 .. v18}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;->set(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;Landroid/graphics/Rect;Landroid/graphics/RectF;DFZZJLio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;FFFLio/orvex/oneui/xposed/genie/AppWindowDeformation;ZLio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;)V

    .line 2080
    move-wide v5, v10

    move/from16 v1, v17

    move-object v7, v0

    move-object v0, v3

    move v3, v8

    .end local v8    # "opening":Z
    .end local v9    # "isWidget":Z
    .end local v10    # "time":J
    .end local v14    # "bgAlpha":F
    .end local v15    # "fgAlpha":F
    .end local v17    # "using3DContainer":Z
    .local v0, "safeCrop":Landroid/graphics/Rect;
    .local v1, "using3DContainer":Z
    .local v3, "opening":Z
    .local v5, "time":J
    .local v7, "frame":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Frame;
    .restart local v31    # "progress":F
    .restart local v36    # "bgAlpha":F
    .restart local v37    # "fgAlpha":F
    .restart local v51    # "isWidget":Z
    .restart local v93    # "minimized":D
    sget-object v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CURRENT_FRAME:Ljava/lang/ThreadLocal;

    invoke-virtual {v8, v7}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 2082
    if-eqz v16, :cond_67

    .line 2083
    if-eqz v3, :cond_65

    sget-object v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->OPEN_FRAMES:Ljava/util/concurrent/atomic/AtomicLong;

    goto :goto_3a

    :cond_65
    sget-object v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->CLOSE_FRAMES:Ljava/util/concurrent/atomic/AtomicLong;

    :goto_3a
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v8

    .line 2084
    .local v8, "frameCount":J
    const-wide/16 v10, 0x1

    cmp-long v10, v8, v10

    if-nez v10, :cond_67

    .line 2085
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "OneUiGenieTransitionHooks active: engine="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 2086
    if-eqz v12, :cond_66

    const-string v11, "ba31k"

    goto :goto_3b

    :cond_66
    const-string v11, "cpi-0.3.20"

    :goto_3b
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " opening="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " 3dContainer="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 2085
    invoke-static {v10}, Lio/orvex/oneui/xposed/XLog;->i(Ljava/lang/String;)V

    .line 2093
    .end local v8    # "frameCount":J
    :cond_67
    return-void

    .line 1762
    .end local v0    # "safeCrop":Landroid/graphics/Rect;
    .end local v13    # "nativeAlpha":F
    .end local v16    # "deformation":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .end local v18    # "stagedPose":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .end local v22    # "output":Ljava/lang/Object;
    .end local v23    # "crop":Landroid/graphics/Rect;
    .end local v24    # "containerView":Landroid/view/View;
    .end local v31    # "progress":F
    .end local v36    # "bgAlpha":F
    .end local v37    # "fgAlpha":F
    .end local v39    # "handoffToLiveLeash":Z
    .end local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v42    # "iconWidth":D
    .end local v66    # "springActive":Z
    .end local v67    # "swipe":Z
    .end local v68    # "screenSize":[I
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v70    # "springObj":Ljava/lang/Object;
    .end local v71    # "droplet":F
    .end local v73    # "fullRect":Landroid/graphics/RectF;
    .end local v74    # "activeStrength":D
    .end local v76    # "currentRadius":F
    .end local v78    # "fromX":F
    .end local v79    # "boundsW":I
    .end local v80    # "iconWidthF":F
    .end local v81    # "rowF":F
    .end local v82    # "boundsH":I
    .end local v83    # "edge":D
    .end local v85    # "iconEdge":D
    .end local v87    # "pose":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .end local v88    # "visible":Lio/orvex/oneui/xposed/genie/AppWindowDeformation;
    .end local v89    # "iconLeft":D
    .end local v91    # "fullEdge":D
    .end local v93    # "minimized":D
    .end local v95    # "row":D
    .end local v97    # "intensity":D
    .end local v99    # "settledAtIcon":Z
    .local v1, "boundsW":I
    .local v2, "opening":Z
    .local v3, "boundsH":I
    .local v4, "progress":F
    .local v5, "fromX":F
    .local v7, "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .local v8, "screenSize":[I
    .local v9, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v10, "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v11, "rect":Landroid/graphics/RectF;
    .local v12, "fullRect":Landroid/graphics/RectF;
    .local v14, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .local v15, "output":Ljava/lang/Object;
    :cond_68
    move/from16 v79, v1

    move/from16 v82, v3

    move/from16 v31, v4

    move/from16 v78, v5

    move-object/from16 v40, v7

    move-object/from16 v68, v8

    move-object/from16 v69, v10

    move-object v4, v11

    move-object/from16 v73, v12

    move-object v12, v14

    move-object/from16 v22, v15

    move v3, v2

    move-object v2, v9

    .line 1763
    .end local v1    # "boundsW":I
    .end local v5    # "fromX":F
    .end local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v8    # "screenSize":[I
    .end local v9    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v11    # "rect":Landroid/graphics/RectF;
    .end local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v15    # "output":Ljava/lang/Object;
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .local v3, "opening":Z
    .local v4, "rect":Landroid/graphics/RectF;
    .local v12, "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v22    # "output":Ljava/lang/Object;
    .restart local v31    # "progress":F
    .restart local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v68    # "screenSize":[I
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v73    # "fullRect":Landroid/graphics/RectF;
    .restart local v78    # "fromX":F
    .restart local v79    # "boundsW":I
    .restart local v82    # "boundsH":I
    :goto_3c
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1764
    return-void

    .line 1704
    .end local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v22    # "output":Ljava/lang/Object;
    .end local v31    # "progress":F
    .end local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v49    # "rawRect":Landroid/graphics/RectF;
    .end local v50    # "iconRect":Landroid/graphics/RectF;
    .end local v51    # "isWidget":Z
    .end local v52    # "input":Ljava/lang/Object;
    .end local v54    # "hasSource":Z
    .end local v55    # "rawAnchor":F
    .end local v56    # "maxAnchor":F
    .end local v57    # "anchor":F
    .end local v58    # "ratio":F
    .end local v59    # "remaining":F
    .end local v60    # "srcX":F
    .end local v61    # "srcY":F
    .end local v62    # "denomScale":F
    .end local v65    # "fromY":F
    .end local v68    # "screenSize":[I
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v73    # "fullRect":Landroid/graphics/RectF;
    .end local v78    # "fromX":F
    .end local v79    # "boundsW":I
    .end local v82    # "boundsH":I
    .local v1, "input":Ljava/lang/Object;
    .local v2, "rawRect":Landroid/graphics/RectF;
    .local v3, "boundsW":I
    .local v4, "boundsH":I
    .local v5, "isWidget":Z
    .restart local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v8    # "screenSize":[I
    .restart local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v15    # "output":Ljava/lang/Object;
    .restart local v30    # "opening":Z
    :cond_69
    move-object/from16 v52, v1

    move-object/from16 v49, v2

    move/from16 v79, v3

    move/from16 v82, v4

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v68, v8

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    move/from16 v3, v30

    .line 1705
    .end local v1    # "input":Ljava/lang/Object;
    .end local v2    # "rawRect":Landroid/graphics/RectF;
    .end local v4    # "boundsH":I
    .end local v5    # "isWidget":Z
    .end local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v8    # "screenSize":[I
    .end local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v15    # "output":Ljava/lang/Object;
    .end local v30    # "opening":Z
    .local v3, "opening":Z
    .restart local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v22    # "output":Ljava/lang/Object;
    .restart local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v49    # "rawRect":Landroid/graphics/RectF;
    .restart local v51    # "isWidget":Z
    .restart local v52    # "input":Ljava/lang/Object;
    .restart local v68    # "screenSize":[I
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v79    # "boundsW":I
    .restart local v82    # "boundsH":I
    :goto_3d
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1706
    return-void

    .line 1692
    .end local v3    # "opening":Z
    .end local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v22    # "output":Ljava/lang/Object;
    .end local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v49    # "rawRect":Landroid/graphics/RectF;
    .end local v51    # "isWidget":Z
    .end local v52    # "input":Ljava/lang/Object;
    .end local v68    # "screenSize":[I
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v79    # "boundsW":I
    .end local v82    # "boundsH":I
    .restart local v1    # "input":Ljava/lang/Object;
    .restart local v5    # "isWidget":Z
    .restart local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v8    # "screenSize":[I
    .restart local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v15    # "output":Ljava/lang/Object;
    .restart local v30    # "opening":Z
    :cond_6a
    move-object/from16 v52, v1

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v68, v8

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    move/from16 v3, v30

    .line 1697
    .end local v1    # "input":Ljava/lang/Object;
    .end local v5    # "isWidget":Z
    .end local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v8    # "screenSize":[I
    .end local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v15    # "output":Ljava/lang/Object;
    .end local v30    # "opening":Z
    .restart local v3    # "opening":Z
    .restart local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v22    # "output":Ljava/lang/Object;
    .restart local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v51    # "isWidget":Z
    .restart local v52    # "input":Ljava/lang/Object;
    .restart local v68    # "screenSize":[I
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :goto_3e
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1698
    return-void

    .line 1686
    .end local v3    # "opening":Z
    .end local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v22    # "output":Ljava/lang/Object;
    .end local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v51    # "isWidget":Z
    .end local v52    # "input":Ljava/lang/Object;
    .end local v68    # "screenSize":[I
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v1    # "input":Ljava/lang/Object;
    .restart local v5    # "isWidget":Z
    .restart local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v15    # "output":Ljava/lang/Object;
    .restart local v30    # "opening":Z
    :cond_6b
    move-object/from16 v52, v1

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    move/from16 v3, v30

    .line 1687
    .end local v1    # "input":Ljava/lang/Object;
    .end local v5    # "isWidget":Z
    .end local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v15    # "output":Ljava/lang/Object;
    .end local v30    # "opening":Z
    .restart local v3    # "opening":Z
    .restart local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v22    # "output":Ljava/lang/Object;
    .restart local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v51    # "isWidget":Z
    .restart local v52    # "input":Ljava/lang/Object;
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :goto_3f
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1688
    return-void

    .line 1661
    .end local v3    # "opening":Z
    .end local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v22    # "output":Ljava/lang/Object;
    .end local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v44    # "isRecents":Z
    .end local v45    # "parallelClosingFallback":Z
    .end local v46    # "allowed":Z
    .end local v47    # "rotation":F
    .end local v48    # "isFixedOrientation":Z
    .end local v51    # "isWidget":Z
    .end local v52    # "input":Ljava/lang/Object;
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v1    # "input":Ljava/lang/Object;
    .restart local v5    # "isWidget":Z
    .restart local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .restart local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v15    # "output":Ljava/lang/Object;
    :cond_6c
    move-object/from16 v52, v1

    move/from16 v51, v5

    move-object/from16 v40, v7

    move-object/from16 v69, v10

    move-object v12, v14

    move-object/from16 v22, v15

    .line 1662
    .end local v1    # "input":Ljava/lang/Object;
    .end local v5    # "isWidget":Z
    .end local v7    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v10    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v14    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v15    # "output":Ljava/lang/Object;
    .restart local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .restart local v22    # "output":Ljava/lang/Object;
    .restart local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .restart local v51    # "isWidget":Z
    .restart local v52    # "input":Ljava/lang/Object;
    .restart local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :goto_40
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1663
    return-void

    .line 1629
    .end local v12    # "ba31k":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$Ba31kConfig;
    .end local v19    # "movingCaught3D":Z
    .end local v20    # "keepCapturedAfterRemoteFinish":Z
    .end local v21    # "isMultiTargets":Z
    .end local v22    # "output":Ljava/lang/Object;
    .end local v40    # "genie":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$GenieConfig;
    .end local v51    # "isWidget":Z
    .end local v52    # "input":Ljava/lang/Object;
    .end local v69    # "existingSession":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_6d
    :goto_41
    invoke-static/range {p0 .. p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 1630
    return-void
.end method

.method private static onPlayerTargetsOrPhaseChanged(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V
    .locals 7
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 2347
    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto :goto_2

    .line 2350
    :cond_0
    iget-boolean v0, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    const/4 v1, 0x1

    if-nez v0, :cond_5

    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetPlayer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 2355
    :cond_1
    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerForward(Ljava/lang/Object;Z)Z

    move-result v0

    .line 2356
    .local v0, "opening":Z
    iget-object v2, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    iget-object v2, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->appBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    .line 2357
    .local v1, "hasBmp":Z
    :goto_0
    if-nez v1, :cond_3

    .line 2358
    iget-boolean v2, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShown:Z

    .line 2359
    .local v2, "wasShowingPlaceholder":Z
    invoke-virtual {p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetCapture()V

    .line 2360
    iput-boolean v2, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShown:Z

    .line 2361
    iput-boolean v3, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    .line 2362
    return-void

    .line 2364
    .end local v2    # "wasShowingPlaceholder":Z
    :cond_3
    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v2

    .line 2365
    .local v2, "target":Ljava/lang/Object;
    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->extractTargetTaskId(Ljava/lang/Object;)I

    move-result v4

    .line 2366
    .local v4, "taskId":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_4

    iget v6, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedTaskId:I

    if-eq v6, v5, :cond_4

    iget v5, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedTaskId:I

    if-eq v4, v5, :cond_4

    .line 2367
    invoke-virtual {p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->resetCapture()V

    .line 2368
    iput-boolean v3, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->leashOwnerRecorded:Z

    .line 2369
    return-void

    .line 2374
    :cond_4
    invoke-virtual {p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->markRefreshCapture()V

    .line 2375
    return-void

    .line 2351
    .end local v0    # "opening":Z
    .end local v1    # "hasBmp":Z
    .end local v2    # "target":Ljava/lang/Object;
    .end local v4    # "taskId":I
    :cond_5
    :goto_1
    iput-boolean v1, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    .line 2352
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clearPlayerPoseAndState(Ljava/lang/Object;)V

    .line 2353
    return-void

    .line 2348
    :cond_6
    :goto_2
    return-void
.end method

.method private static pickIconSizedRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIZ)Landroid/graphics/Rect;
    .locals 9
    .param p0, "a"    # Landroid/graphics/Rect;
    .param p1, "b"    # Landroid/graphics/Rect;
    .param p2, "boundsW"    # I
    .param p3, "boundsH"    # I
    .param p4, "isWidget"    # Z

    .line 3338
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    .line 3339
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3, p2, p3, p4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isIconSizedRect(FFIIZ)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 3340
    .local v2, "aValid":Z
    :goto_0
    if-eqz p1, :cond_1

    .line 3341
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4, p2, p3, p4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isIconSizedRect(FFIIZ)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 3342
    .local v0, "bValid":Z
    :goto_1
    if-eqz v2, :cond_3

    if-eqz v0, :cond_3

    .line 3343
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-long v5, v1

    mul-long/2addr v3, v5

    .line 3344
    .local v3, "areaA":J
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-long v5, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-long v7, v1

    mul-long/2addr v5, v7

    .line 3345
    .local v5, "areaB":J
    cmp-long v1, v3, v5

    if-gtz v1, :cond_2

    move-object v1, p0

    goto :goto_2

    :cond_2
    move-object v1, p1

    :goto_2
    return-object v1

    .line 3347
    .end local v3    # "areaA":J
    .end local v5    # "areaB":J
    :cond_3
    if-eqz v2, :cond_4

    .line 3348
    return-object p0

    .line 3350
    :cond_4
    if-eqz v0, :cond_5

    .line 3351
    return-object p1

    .line 3353
    :cond_5
    const/4 v1, 0x0

    return-object v1
.end method

.method private static prepareDelegateForEarlyRemoteFinish(Ljava/lang/Object;)V
    .locals 3
    .param p0, "delegate"    # Ljava/lang/Object;

    .line 2200
    if-eqz p0, :cond_4

    .line 2201
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2202
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2205
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 2206
    .local v0, "delegateName":Ljava/lang/String;
    const-string v1, "TaskLaunch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Recents"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2209
    :cond_1
    const-string v1, "getCurrentRunningPlayer"

    invoke-static {p0, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2210
    .local v1, "player":Ljava/lang/Object;
    if-nez v1, :cond_2

    .line 2211
    const-string v2, "appPlayer"

    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2213
    :cond_2
    invoke-static {v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->preparePlayerForEarlyRemoteFinish(Ljava/lang/Object;)V

    .line 2214
    return-void

    .line 2207
    .end local v1    # "player":Ljava/lang/Object;
    :cond_3
    :goto_0
    return-void

    .line 2203
    .end local v0    # "delegateName":Ljava/lang/String;
    :cond_4
    :goto_1
    return-void
.end method

.method private static preparePlayerForEarlyRemoteFinish(Ljava/lang/Object;)V
    .locals 4
    .param p0, "player"    # Ljava/lang/Object;

    .line 2217
    if-eqz p0, :cond_6

    .line 2218
    invoke-static {}, Lio/orvex/oneui/settings/ModulePrefs;->isModuleEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2219
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2222
    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerForward(Ljava/lang/Object;Z)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2223
    const-string v2, "isMultiTargets"

    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2224
    const-string v2, "isWidget"

    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 2225
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isRecentsTargetPlayer(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2228
    :cond_1
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->SESSIONS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 2229
    .local v1, "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    if-eqz v1, :cond_2

    iget-boolean v2, v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->isTaskLaunch:Z

    if-eqz v2, :cond_2

    .line 2230
    return-void

    .line 2232
    :cond_2
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getOrCreateSession(Ljava/lang/Object;)Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    move-result-object v2

    .line 2233
    .local v2, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iget-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    if-eqz v3, :cond_3

    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2234
    return-void

    .line 2236
    :cond_3
    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->forceCaptureForRemoteFinish(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V

    .line 2237
    iput-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->remoteFinishedWhileClosing:Z

    .line 2238
    invoke-static {v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->hasValidBitmap(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2239
    const/4 v3, 0x0

    iput-boolean v3, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->needsRefreshCapture:Z

    .line 2240
    iput-boolean v0, v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->using3DActive:Z

    .line 2242
    :cond_4
    return-void

    .line 2226
    .end local v1    # "existing":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    .end local v2    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_5
    :goto_0
    return-void

    .line 2220
    :cond_6
    :goto_1
    return-void
.end method

.method private static recordLeashHiddenOwner(Ljava/lang/Object;ZZ)Z
    .locals 5
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "opening"    # Z
    .param p2, "hidden"    # Z

    .line 2428
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2429
    return v0

    .line 2431
    :cond_0
    invoke-static {p0, p1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    .line 2432
    .local v1, "target":Ljava/lang/Object;
    if-nez v1, :cond_1

    .line 2433
    return v0

    .line 2435
    :cond_1
    const-string v2, "leash"

    invoke-static {v1, v2}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 2436
    .local v2, "leashObj":Ljava/lang/Object;
    instance-of v3, v2, Landroid/view/SurfaceControl;

    if-eqz v3, :cond_4

    move-object v3, v2

    check-cast v3, Landroid/view/SurfaceControl;

    .line 2439
    .local v3, "leash":Landroid/view/SurfaceControl;
    sget-object v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    monitor-enter v4

    .line 2440
    if-eqz p2, :cond_2

    .line 2441
    :try_start_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2442
    :cond_2
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_3

    .line 2443
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2445
    :cond_3
    :goto_0
    monitor-exit v4

    .line 2446
    const/4 v0, 0x1

    return v0

    .line 2445
    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 2437
    .end local v3    # "leash":Landroid/view/SurfaceControl;
    :cond_4
    return v0
.end method

.method private static releaseHiddenLeashOwnership(Ljava/lang/Object;)V
    .locals 3
    .param p0, "player"    # Ljava/lang/Object;

    .line 2450
    if-nez p0, :cond_0

    .line 2451
    return-void

    .line 2453
    :cond_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    monitor-enter v0

    .line 2454
    :try_start_0
    sget-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    .line 2455
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 2456
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/view/SurfaceControl;Ljava/lang/Object;>;>;"
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2457
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_1

    .line 2458
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 2461
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/view/SurfaceControl;Ljava/lang/Object;>;>;"
    :cond_2
    monitor-exit v0

    .line 2462
    return-void

    .line 2461
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static render3DContainerContents(Landroid/graphics/Canvas;Landroid/view/View;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;FF)V
    .locals 31
    .param p0, "canvas"    # Landroid/graphics/Canvas;
    .param p1, "containerView"    # Landroid/view/View;
    .param p2, "pose"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;
    .param p3, "vw"    # F
    .param p4, "vh"    # F

    .line 1281
    move-object/from16 v8, p2

    iget-object v9, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->session:Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 1282
    .local v9, "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    iget v0, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->cornerRadius:F

    .line 1283
    .local v0, "r":F
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    const/4 v10, 0x0

    if-eqz v1, :cond_0

    cmpg-float v1, v0, v10

    if-gez v1, :cond_1

    .line 1284
    :cond_0
    const/4 v0, 0x0

    .line 1286
    :cond_1
    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float v12, v1, v11

    .line 1287
    .local v12, "maxR":F
    cmpl-float v1, v0, v12

    if-lez v1, :cond_2

    .line 1288
    move v0, v12

    move v5, v0

    goto :goto_0

    .line 1287
    :cond_2
    move v5, v0

    .line 1291
    .end local v0    # "r":F
    .local v5, "r":F
    :goto_0
    iget-object v13, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->appBitmap:Landroid/graphics/Bitmap;

    .line 1292
    .local v13, "appBmp":Landroid/graphics/Bitmap;
    const/4 v15, 0x0

    if-eqz v13, :cond_4

    .line 1293
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1294
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1295
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-eq v0, v1, :cond_4

    :cond_3
    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    move v0, v15

    :goto_1
    move/from16 v16, v0

    .line 1296
    .local v16, "hasAppBmp":Z
    iget-object v0, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->placeholderBitmap:Landroid/graphics/Bitmap;

    .line 1297
    .local v0, "placeholderBmp":Landroid/graphics/Bitmap;
    const v17, 0x3b83126f    # 0.004f

    if-eqz v0, :cond_5

    .line 1298
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_5

    iget v1, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->placeholderAlpha:F

    cmpl-float v1, v1, v17

    if-lez v1, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    :cond_5
    move v1, v15

    :goto_2
    move/from16 v18, v1

    .line 1300
    .local v18, "hasPlaceholder":Z
    const v1, 0x3f7ef9db    # 0.996f

    if-eqz v16, :cond_6

    iget-boolean v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bitmapOpaque:Z

    if-eqz v2, :cond_6

    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->windowAlpha:F

    cmpl-float v2, v2, v1

    if-ltz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_3

    :cond_6
    move v2, v15

    :goto_3
    move/from16 v19, v2

    .line 1301
    .local v19, "appFullyOpaque":Z
    if-eqz v18, :cond_7

    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->placeholderAlpha:F

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_7

    const/4 v1, 0x1

    goto :goto_4

    :cond_7
    move v1, v15

    :goto_4
    move/from16 v20, v1

    .line 1302
    .local v20, "placeholderFullyOpaque":Z
    if-nez v19, :cond_9

    if-eqz v20, :cond_8

    goto :goto_5

    :cond_8
    move v1, v15

    goto :goto_6

    :cond_9
    :goto_5
    const/4 v1, 0x1

    :goto_6
    move/from16 v21, v1

    .line 1307
    .local v21, "windowFullyOpaque":Z
    const/high16 v22, 0x437f0000    # 255.0f

    const/16 v1, 0xff

    if-nez v21, :cond_15

    .line 1308
    iget-object v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgView:Landroid/view/View;

    if-eqz v2, :cond_a

    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgAlpha:F

    cmpl-float v2, v2, v17

    if-lez v2, :cond_a

    .line 1309
    iget-object v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_7

    .line 1310
    :cond_a
    const/4 v2, 0x0

    :goto_7
    nop

    .line 1311
    .local v2, "bgDrawable":Landroid/graphics/drawable/Drawable;
    instance-of v3, v2, Landroid/graphics/drawable/ColorDrawable;

    .line 1312
    .local v3, "bgIsColor":Z
    if-eqz v3, :cond_c

    .line 1313
    move-object v4, v2

    check-cast v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v23

    .line 1314
    .local v23, "baseColor":I
    ushr-int/lit8 v4, v23, 0x18

    and-int/2addr v4, v1

    .line 1315
    .local v4, "baseAlpha":I
    int-to-float v6, v4

    iget v7, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgAlpha:F

    mul-float/2addr v6, v7

    .line 1316
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v15, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1315
    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v24

    .line 1317
    .local v24, "finalAlpha":I
    if-lez v24, :cond_b

    .line 1318
    iget-object v6, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->solidBgPaint:Landroid/graphics/Paint;

    const v7, 0xffffff

    and-int v7, v23, v7

    shl-int/lit8 v25, v24, 0x18

    or-int v7, v7, v25

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1320
    move-object v6, v2

    .end local v2    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .local v6, "bgDrawable":Landroid/graphics/drawable/Drawable;
    const/4 v2, 0x0

    iget-object v7, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->solidBgPaint:Landroid/graphics/Paint;

    move/from16 v25, v1

    const/4 v1, 0x0

    move-object/from16 v26, v6

    .end local v6    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .local v26, "bgDrawable":Landroid/graphics/drawable/Drawable;
    move v6, v5

    move/from16 v28, v4

    move/from16 v27, v11

    move/from16 v10, v25

    move-object/from16 v14, v26

    move/from16 v4, p4

    move-object v11, v0

    move/from16 v26, v3

    move-object/from16 v0, p0

    move/from16 v3, p3

    .end local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v3    # "bgIsColor":Z
    .end local v4    # "baseAlpha":I
    .local v11, "placeholderBmp":Landroid/graphics/Bitmap;
    .local v14, "bgDrawable":Landroid/graphics/drawable/Drawable;
    .local v26, "bgIsColor":Z
    .local v28, "baseAlpha":I
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_8

    .line 1317
    .end local v11    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v14    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .end local v26    # "bgIsColor":Z
    .end local v28    # "baseAlpha":I
    .restart local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .restart local v2    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .restart local v3    # "bgIsColor":Z
    .restart local v4    # "baseAlpha":I
    :cond_b
    move v10, v1

    move-object v14, v2

    move/from16 v26, v3

    move/from16 v28, v4

    move/from16 v27, v11

    move/from16 v3, p3

    move/from16 v4, p4

    move-object v11, v0

    move-object/from16 v0, p0

    .end local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v2    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .end local v3    # "bgIsColor":Z
    .end local v4    # "baseAlpha":I
    .restart local v11    # "placeholderBmp":Landroid/graphics/Bitmap;
    .restart local v14    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .restart local v26    # "bgIsColor":Z
    .restart local v28    # "baseAlpha":I
    goto :goto_8

    .line 1312
    .end local v11    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v14    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .end local v23    # "baseColor":I
    .end local v24    # "finalAlpha":I
    .end local v26    # "bgIsColor":Z
    .end local v28    # "baseAlpha":I
    .restart local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .restart local v2    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .restart local v3    # "bgIsColor":Z
    :cond_c
    move/from16 v4, p4

    move v10, v1

    move-object v14, v2

    move/from16 v26, v3

    move/from16 v27, v11

    move/from16 v3, p3

    move-object v11, v0

    move-object/from16 v0, p0

    .line 1323
    .end local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v2    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .end local v3    # "bgIsColor":Z
    .restart local v11    # "placeholderBmp":Landroid/graphics/Bitmap;
    .restart local v14    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .restart local v26    # "bgIsColor":Z
    :goto_8
    if-eqz v14, :cond_d

    if-nez v26, :cond_d

    const/4 v1, 0x1

    goto :goto_9

    :cond_d
    move v1, v15

    .line 1324
    .local v1, "drawCustomBg":Z
    :goto_9
    iget-object v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->fgView:Landroid/view/View;

    .line 1325
    .local v2, "fgView":Landroid/view/View;
    const/4 v6, 0x0

    .line 1326
    .local v6, "fgDrawable":Landroid/graphics/drawable/Drawable;
    const/4 v7, 0x0

    .line 1327
    .local v7, "fgW":I
    const/16 v23, 0x0

    .line 1328
    .local v23, "fgH":I
    if-eqz v2, :cond_e

    iget v10, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->fgAlpha:F

    cmpl-float v10, v10, v17

    if-lez v10, :cond_e

    .line 1329
    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 1330
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v7

    .line 1331
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v23

    move/from16 v10, v23

    goto :goto_a

    .line 1333
    :cond_e
    move/from16 v10, v23

    .end local v23    # "fgH":I
    .local v10, "fgH":I
    :goto_a
    if-eqz v6, :cond_f

    if-lez v7, :cond_f

    if-lez v10, :cond_f

    const/16 v25, 0x1

    goto :goto_b

    :cond_f
    move/from16 v25, v15

    .line 1334
    .local v25, "drawFg":Z
    :goto_b
    if-nez v1, :cond_11

    if-eqz v25, :cond_10

    goto :goto_c

    :cond_10
    move/from16 v29, v5

    move/from16 v30, v12

    goto/16 :goto_10

    .line 1335
    :cond_11
    :goto_c
    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    move-result v15

    .line 1336
    .local v15, "iconSave":I
    cmpl-float v27, v5, v27

    if-lez v27, :cond_12

    .line 1337
    move/from16 v27, v1

    .end local v1    # "drawCustomBg":Z
    .local v27, "drawCustomBg":Z
    invoke-static {v9, v3, v4, v5}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->ensureRoundClipPath(Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;FFF)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    goto :goto_d

    .line 1336
    .end local v27    # "drawCustomBg":Z
    .restart local v1    # "drawCustomBg":Z
    :cond_12
    move/from16 v27, v1

    .line 1339
    .end local v1    # "drawCustomBg":Z
    .restart local v27    # "drawCustomBg":Z
    :goto_d
    if-eqz v27, :cond_13

    .line 1340
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    move-object/from16 v28, v2

    .end local v2    # "fgView":Landroid/view/View;
    .local v28, "fgView":Landroid/view/View;
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v29, v5

    const/4 v5, 0x0

    .end local v5    # "r":F
    .local v29, "r":F
    invoke-virtual {v14, v5, v5, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1341
    invoke-virtual {v14}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    .line 1342
    .local v1, "prevAlpha":I
    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->bgAlpha:F

    mul-float v2, v2, v22

    .line 1343
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v5, 0xff

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1342
    invoke-virtual {v14, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1344
    invoke-virtual {v14, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1345
    invoke-virtual {v14, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_e

    .line 1339
    .end local v1    # "prevAlpha":I
    .end local v28    # "fgView":Landroid/view/View;
    .end local v29    # "r":F
    .restart local v2    # "fgView":Landroid/view/View;
    .restart local v5    # "r":F
    :cond_13
    move-object/from16 v28, v2

    move/from16 v29, v5

    .line 1347
    .end local v2    # "fgView":Landroid/view/View;
    .end local v5    # "r":F
    .restart local v28    # "fgView":Landroid/view/View;
    .restart local v29    # "r":F
    :goto_e
    if-eqz v25, :cond_14

    .line 1348
    nop

    .line 1349
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getTranslationX()F

    move-result v2

    add-float/2addr v1, v2

    .line 1350
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getTranslationY()F

    move-result v5

    add-float/2addr v2, v5

    .line 1348
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1351
    nop

    .line 1352
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getScaleX()F

    move-result v1

    .line 1353
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getScaleY()F

    move-result v2

    .line 1354
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getPivotX()F

    move-result v5

    .line 1355
    move/from16 v30, v12

    .end local v12    # "maxR":F
    .local v30, "maxR":F
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getPivotY()F

    move-result v12

    .line 1351
    invoke-virtual {v0, v1, v2, v5, v12}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 1356
    const/4 v5, 0x0

    invoke-virtual {v6, v5, v5, v7, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1357
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    .line 1358
    .local v1, "prevFgAlpha":I
    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->fgAlpha:F

    mul-float v2, v2, v22

    .line 1359
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v5, 0xff

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1358
    invoke-virtual {v6, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1360
    invoke-virtual {v6, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1361
    invoke-virtual {v6, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_f

    .line 1347
    .end local v1    # "prevFgAlpha":I
    .end local v30    # "maxR":F
    .restart local v12    # "maxR":F
    :cond_14
    move/from16 v30, v12

    .line 1363
    .end local v12    # "maxR":F
    .restart local v30    # "maxR":F
    :goto_f
    invoke-virtual {v0, v15}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_10

    .line 1307
    .end local v6    # "fgDrawable":Landroid/graphics/drawable/Drawable;
    .end local v7    # "fgW":I
    .end local v10    # "fgH":I
    .end local v11    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v14    # "bgDrawable":Landroid/graphics/drawable/Drawable;
    .end local v15    # "iconSave":I
    .end local v25    # "drawFg":Z
    .end local v26    # "bgIsColor":Z
    .end local v27    # "drawCustomBg":Z
    .end local v28    # "fgView":Landroid/view/View;
    .end local v29    # "r":F
    .end local v30    # "maxR":F
    .restart local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .restart local v5    # "r":F
    .restart local v12    # "maxR":F
    :cond_15
    move/from16 v3, p3

    move/from16 v4, p4

    move-object v11, v0

    move/from16 v29, v5

    move/from16 v30, v12

    move-object/from16 v0, p0

    .line 1369
    .end local v0    # "placeholderBmp":Landroid/graphics/Bitmap;
    .end local v5    # "r":F
    .end local v12    # "maxR":F
    .restart local v11    # "placeholderBmp":Landroid/graphics/Bitmap;
    .restart local v29    # "r":F
    .restart local v30    # "maxR":F
    :goto_10
    if-eqz v18, :cond_18

    if-nez v19, :cond_18

    .line 1370
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShaderBoundBitmap:Landroid/graphics/Bitmap;

    if-ne v1, v11, :cond_16

    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShader:Landroid/graphics/BitmapShader;

    if-nez v1, :cond_17

    .line 1372
    :cond_16
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v11, v2, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShader:Landroid/graphics/BitmapShader;

    .line 1374
    iput-object v11, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShaderBoundBitmap:Landroid/graphics/Bitmap;

    .line 1376
    :cond_17
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->srcRectF:Landroid/graphics/RectF;

    .line 1377
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    .line 1376
    const/4 v6, 0x0

    invoke-virtual {v1, v6, v6, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1378
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->dstRectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v6, v6, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1379
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->srcRectF:Landroid/graphics/RectF;

    iget-object v5, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->dstRectF:Landroid/graphics/RectF;

    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v5, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 1381
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShader:Landroid/graphics/BitmapShader;

    iget-object v2, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1382
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderPaint:Landroid/graphics/Paint;

    iget-object v2, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1383
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderPaint:Landroid/graphics/Paint;

    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->placeholderAlpha:F

    mul-float v2, v2, v22

    .line 1384
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v5, 0x0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v5, 0xff

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1383
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1385
    const/4 v2, 0x0

    iget-object v7, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->placeholderPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move/from16 v6, v29

    move/from16 v5, v29

    .end local v29    # "r":F
    .restart local v5    # "r":F
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_11

    .line 1369
    .end local v5    # "r":F
    .restart local v29    # "r":F
    :cond_18
    move/from16 v5, v29

    .line 1389
    .end local v29    # "r":F
    .restart local v5    # "r":F
    :goto_11
    if-eqz v16, :cond_1c

    iget v0, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->windowAlpha:F

    cmpl-float v0, v0, v17

    if-lez v0, :cond_1c

    .line 1390
    iget-object v0, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->shaderBoundBitmap:Landroid/graphics/Bitmap;

    if-ne v0, v13, :cond_19

    iget-object v0, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapShader:Landroid/graphics/BitmapShader;

    if-nez v0, :cond_1a

    .line 1391
    :cond_19
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v13, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapShader:Landroid/graphics/BitmapShader;

    .line 1393
    iput-object v13, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->shaderBoundBitmap:Landroid/graphics/Bitmap;

    .line 1395
    :cond_1a
    iget-object v10, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->cropRect:Landroid/graphics/Rect;

    .line 1396
    .local v10, "crop":Landroid/graphics/Rect;
    const/4 v0, 0x0

    .line 1397
    .local v0, "srcL":F
    const/4 v1, 0x0

    .line 1398
    .local v1, "srcT":F
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 1399
    .local v2, "srcR":F
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 1400
    .local v6, "srcB":F
    if-eqz v10, :cond_1b

    invoke-virtual {v10}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1b

    .line 1401
    iget v7, v10, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    iget v12, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapScaleX:F

    mul-float/2addr v7, v12

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v14, v2, v12

    const/4 v15, 0x0

    invoke-static {v7, v15, v14}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v0

    .line 1402
    iget v7, v10, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    iget v14, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapScaleY:F

    mul-float/2addr v7, v14

    sub-float v14, v6, v12

    invoke-static {v7, v15, v14}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v1

    .line 1403
    iget v7, v10, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    iget v14, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapScaleX:F

    mul-float/2addr v7, v14

    add-float v14, v0, v12

    .line 1404
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    .line 1403
    invoke-static {v7, v14, v15}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v2

    .line 1405
    iget v7, v10, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    iget v14, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapScaleY:F

    mul-float/2addr v7, v14

    add-float/2addr v12, v1

    .line 1408
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    .line 1405
    invoke-static {v7, v12, v14}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->clamp(FFF)F

    move-result v6

    move v12, v0

    move v14, v1

    move v15, v2

    move v0, v6

    goto :goto_12

    .line 1410
    :cond_1b
    move v12, v0

    move v14, v1

    move v15, v2

    move v0, v6

    .end local v1    # "srcT":F
    .end local v2    # "srcR":F
    .end local v6    # "srcB":F
    .local v0, "srcB":F
    .local v12, "srcL":F
    .local v14, "srcT":F
    .local v15, "srcR":F
    :goto_12
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->srcRectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v12, v14, v15, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1411
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->dstRectF:Landroid/graphics/RectF;

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v6, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1412
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->srcRectF:Landroid/graphics/RectF;

    iget-object v6, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->dstRectF:Landroid/graphics/RectF;

    sget-object v7, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v6, v7}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 1414
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapShader:Landroid/graphics/BitmapShader;

    iget-object v2, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1415
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapPaint:Landroid/graphics/Paint;

    iget-object v2, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1416
    iget-object v1, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapPaint:Landroid/graphics/Paint;

    iget v2, v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$DrawPose;->windowAlpha:F

    mul-float v2, v2, v22

    .line 1417
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v6, 0x0

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v6, 0xff

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1416
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1418
    const/4 v2, 0x0

    iget-object v7, v9, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move v6, v5

    move/from16 v17, v0

    move-object/from16 v0, p0

    .end local v0    # "srcB":F
    .local v17, "srcB":F
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1420
    .end local v10    # "crop":Landroid/graphics/Rect;
    .end local v12    # "srcL":F
    .end local v14    # "srcT":F
    .end local v15    # "srcR":F
    .end local v17    # "srcB":F
    :cond_1c
    return-void
.end method

.method private static resolveIconRect(Ljava/lang/Object;Ljava/lang/Object;ZIIZLandroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 19
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "input"    # Ljava/lang/Object;
    .param p2, "opening"    # Z
    .param p3, "boundsW"    # I
    .param p4, "boundsH"    # I
    .param p5, "isWidget"    # Z
    .param p6, "outRect"    # Landroid/graphics/RectF;

    .line 3264
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    const/4 v7, 0x0

    if-eqz v1, :cond_0

    .line 3265
    const-string v8, "getNeedTopWindowOnly"

    invoke-static {v1, v8, v7}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    move v8, v7

    .line 3266
    .local v8, "needTopWindowOnly":Z
    :goto_0
    const-string v9, "originalView"

    invoke-static {v0, v9}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v9

    .line 3267
    .local v9, "originalView":Landroid/view/View;
    if-nez v8, :cond_c

    if-nez v9, :cond_1

    const/16 v18, 0x0

    goto/16 :goto_3

    .line 3274
    :cond_1
    const-string v11, "finalStartRect"

    invoke-static {v0, v11}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asNonEmptyRect(Ljava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v11

    .line 3275
    .local v11, "startRect":Landroid/graphics/Rect;
    const-string v12, "finalEndRect"

    invoke-static {v0, v12}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asNonEmptyRect(Ljava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v12

    .line 3276
    .local v12, "endRect":Landroid/graphics/Rect;
    invoke-static {v11, v12, v2, v3, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->pickIconSizedRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIZ)Landroid/graphics/Rect;

    move-result-object v13

    .line 3277
    .local v13, "chosen":Landroid/graphics/Rect;
    if-eqz v13, :cond_3

    .line 3278
    invoke-virtual {v5, v13}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 3279
    if-nez p2, :cond_2

    .line 3280
    const-string v6, "trackingData"

    invoke-static {v0, v6}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 3281
    .local v6, "tracking":Ljava/lang/Object;
    if-eqz v6, :cond_2

    .line 3282
    nop

    .line 3283
    const-string v7, "getOffsetX"

    const/4 v10, 0x0

    invoke-static {v6, v7, v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v7

    .line 3284
    const-string v14, "getOffsetY"

    invoke-static {v6, v14, v10}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v10

    .line 3282
    invoke-virtual {v5, v7, v10}, Landroid/graphics/RectF;->offset(FF)V

    .line 3287
    .end local v6    # "tracking":Ljava/lang/Object;
    :cond_2
    return-object v5

    .line 3290
    :cond_3
    if-eqz v1, :cond_9

    .line 3291
    const-string v14, "getStartRect"

    const-string v15, "getEndRect"

    if-eqz p2, :cond_4

    move-object v6, v14

    goto :goto_1

    :cond_4
    move-object v6, v15

    :goto_1
    const/16 v16, 0x1

    invoke-static {v1, v6}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 3292
    .local v6, "primaryInputRect":Ljava/lang/Object;
    move/from16 v17, v7

    instance-of v7, v6, Landroid/graphics/RectF;

    if-eqz v7, :cond_6

    move-object v7, v6

    check-cast v7, Landroid/graphics/RectF;

    .line 3293
    .local v7, "rf":Landroid/graphics/RectF;
    invoke-virtual {v7}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v18

    if-nez v18, :cond_5

    .line 3294
    const/16 v18, 0x0

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v10

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {v10, v0, v2, v3, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isIconSizedRect(FFIIZ)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3295
    invoke-virtual {v5, v7}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 3296
    return-object v5

    .line 3293
    :cond_5
    const/16 v18, 0x0

    goto :goto_2

    .line 3292
    .end local v7    # "rf":Landroid/graphics/RectF;
    :cond_6
    const/16 v18, 0x0

    .line 3298
    :cond_7
    :goto_2
    if-eqz p2, :cond_8

    move-object v14, v15

    :cond_8
    invoke-static {v1, v14}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3299
    .local v0, "secondaryInputRect":Ljava/lang/Object;
    instance-of v7, v0, Landroid/graphics/RectF;

    if-eqz v7, :cond_a

    move-object v7, v0

    check-cast v7, Landroid/graphics/RectF;

    .line 3300
    .restart local v7    # "rf":Landroid/graphics/RectF;
    invoke-virtual {v7}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a

    .line 3301
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v10

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v14

    invoke-static {v10, v14, v2, v3, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isIconSizedRect(FFIIZ)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 3302
    invoke-virtual {v5, v7}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 3303
    return-object v5

    .line 3290
    .end local v0    # "secondaryInputRect":Ljava/lang/Object;
    .end local v6    # "primaryInputRect":Ljava/lang/Object;
    .end local v7    # "rf":Landroid/graphics/RectF;
    :cond_9
    move/from16 v17, v7

    const/16 v16, 0x1

    const/16 v18, 0x0

    .line 3307
    :cond_a
    invoke-virtual {v9}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3308
    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_b

    .line 3309
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_b

    .line 3310
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 3311
    .local v0, "loc":[I
    invoke-virtual {v9, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 3312
    aget v6, v0, v17

    int-to-float v6, v6

    aget v7, v0, v16

    int-to-float v7, v7

    aget v10, v0, v17

    .line 3315
    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v14

    add-int/2addr v10, v14

    int-to-float v10, v10

    aget v14, v0, v16

    .line 3316
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v15

    add-int/2addr v14, v15

    int-to-float v14, v14

    .line 3312
    invoke-virtual {v5, v6, v7, v10, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3317
    return-object v5

    .line 3319
    .end local v0    # "loc":[I
    :cond_b
    return-object v18

    .line 3267
    .end local v11    # "startRect":Landroid/graphics/Rect;
    .end local v12    # "endRect":Landroid/graphics/Rect;
    .end local v13    # "chosen":Landroid/graphics/Rect;
    :cond_c
    const/16 v18, 0x0

    .line 3268
    :goto_3
    return-object v18
.end method

.method private static resolveLayerCaptureArgsApi(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .locals 11
    .param p1, "clsName"    # Ljava/lang/String;
    .param p2, "classLoader"    # Ljava/lang/ClassLoader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")V"
        }
    .end annotation

    .line 689
    .local p0, "captureCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "$LayerCaptureArgs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 690
    const/4 v1, 0x0

    invoke-static {v0, v1, p2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 691
    .local v0, "layerArgsCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "$LayerCaptureArgs$Builder"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 692
    invoke-static {v2, v1, p2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 693
    .local v2, "builderCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v3, "captureLayers"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    aput-object v0, v5, v1

    invoke-virtual {p0, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 694
    .local v3, "captureArgsMethod":Ljava/lang/reflect/Method;
    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/view/SurfaceControl;

    aput-object v6, v5, v1

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 695
    .local v5, "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const-string v6, "setSourceCrop"

    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Landroid/graphics/Rect;

    aput-object v8, v7, v1

    invoke-static {v2, v6, v7}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 696
    .local v6, "setSourceCrop":Ljava/lang/reflect/Method;
    const-string v7, "setFrameScale"

    new-array v8, v4, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v1

    .line 697
    invoke-static {v2, v7, v8}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 698
    .local v7, "setFrameScale":Ljava/lang/reflect/Method;
    const-string v8, "setChildrenOnly"

    new-array v9, v4, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v1

    .line 699
    invoke-static {v2, v8, v9}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 700
    .local v8, "setChildrenOnly":Ljava/lang/reflect/Method;
    const-string v9, "build"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-static {v2, v9, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 701
    .local v1, "build":Ljava/lang/reflect/Method;
    if-eqz v3, :cond_0

    if-eqz v5, :cond_0

    if-eqz v6, :cond_0

    if-eqz v7, :cond_0

    if-eqz v8, :cond_0

    if-eqz v1, :cond_0

    .line 707
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 708
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 709
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 710
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 711
    invoke-virtual {v8, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 712
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 713
    sput-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersArgsMethod:Ljava/lang/reflect/Method;

    .line 714
    sput-object v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsBuilderCtor:Ljava/lang/reflect/Constructor;

    .line 715
    sput-object v6, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetSourceCropMethod:Ljava/lang/reflect/Method;

    .line 716
    sput-object v7, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetFrameScaleMethod:Ljava/lang/reflect/Method;

    .line 717
    sput-object v8, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsSetChildrenOnlyMethod:Ljava/lang/reflect/Method;

    .line 718
    sput-object v1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->layerArgsBuildMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 721
    .end local v0    # "layerArgsCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "build":Ljava/lang/reflect/Method;
    .end local v2    # "builderCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "captureArgsMethod":Ljava/lang/reflect/Method;
    .end local v5    # "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v6    # "setSourceCrop":Ljava/lang/reflect/Method;
    .end local v7    # "setFrameScale":Ljava/lang/reflect/Method;
    .end local v8    # "setChildrenOnly":Ljava/lang/reflect/Method;
    :cond_0
    goto :goto_0

    .line 720
    :catchall_0
    move-exception v0

    .line 722
    :goto_0
    return-void
.end method

.method private static declared-synchronized resolveScreenCaptureApi(Ljava/lang/ClassLoader;)V
    .locals 17
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    move-object/from16 v1, p0

    const-class v2, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;

    monitor-enter v2

    .line 559
    :try_start_0
    sget-boolean v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureApiResolved:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v0, :cond_0

    .line 560
    monitor-exit v2

    return-void

    .line 562
    :cond_0
    const/4 v3, 0x1

    :try_start_1
    sput-boolean v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureApiResolved:Z

    .line 563
    invoke-static {}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->resolveSurfaceControlCloneApi()V

    .line 564
    const/4 v4, 0x3

    new-array v0, v4, [Ljava/lang/String;

    const-string v5, "android.window.ScreenCaptureInternal"

    const/4 v6, 0x0

    aput-object v5, v0, v6

    const-string v5, "android.window.ScreenCapture"

    aput-object v5, v0, v3

    const-string v5, "android.view.SurfaceControl"

    const/4 v7, 0x2

    aput-object v5, v0, v7

    move-object v5, v0

    .line 569
    .local v5, "candidates":[Ljava/lang/String;
    array-length v8, v5

    move v9, v6

    :goto_0
    if-ge v9, v8, :cond_3

    aget-object v0, v5, v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object v10, v0

    .line 571
    .local v10, "clsName":Ljava/lang/String;
    :try_start_2
    invoke-static {v10, v6, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    move-object v11, v0

    .line 572
    .local v11, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v11}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v12, v0

    move v13, v6

    :goto_1
    if-ge v13, v12, :cond_2

    aget-object v14, v0, v13

    .line 573
    .local v14, "m":Ljava/lang/reflect/Method;
    const-string v15, "captureLayers"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move/from16 v16, v7

    :try_start_3
    invoke-virtual {v14}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 574
    invoke-virtual {v14}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 575
    .local v7, "pts":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v15, v7

    if-ne v15, v4, :cond_1

    aget-object v15, v7, v6

    const-class v4, Landroid/view/SurfaceControl;

    if-ne v15, v4, :cond_1

    aget-object v4, v7, v3

    const-class v15, Landroid/graphics/Rect;

    if-ne v4, v15, :cond_1

    aget-object v4, v7, v16

    sget-object v15, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v4, v15, :cond_1

    .line 579
    invoke-virtual {v14, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 580
    sput-object v14, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->captureLayersMethod:Ljava/lang/reflect/Method;

    .line 581
    invoke-virtual {v14}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    move-object v4, v0

    .line 582
    .local v4, "retType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v0, "asBitmap"

    new-array v12, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v0, v12}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asBitmapMethod:Ljava/lang/reflect/Method;

    .line 583
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->asBitmapMethod:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 585
    :try_start_4
    const-string v0, "getHardwareBuffer"

    new-array v12, v6, [Ljava/lang/Class;

    .line 586
    invoke-virtual {v4, v0, v12}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getHardwareBufferMethod:Ljava/lang/reflect/Method;

    .line 587
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getHardwareBufferMethod:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 589
    goto :goto_2

    .line 588
    :catchall_0
    move-exception v0

    .line 591
    :goto_2
    :try_start_5
    const-string v0, "containsSecureLayers"

    new-array v12, v6, [Ljava/lang/Class;

    .line 592
    invoke-virtual {v4, v0, v12}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containsSecureLayersMethod:Ljava/lang/reflect/Method;

    .line 593
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->containsSecureLayersMethod:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 595
    goto :goto_3

    .line 594
    :catchall_1
    move-exception v0

    .line 596
    :goto_3
    :try_start_6
    invoke-static {v11, v10, v1}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->resolveLayerCaptureArgsApi(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 597
    monitor-exit v2

    return-void

    .line 572
    .end local v4    # "retType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v7    # "pts":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v14    # "m":Ljava/lang/reflect/Method;
    :cond_1
    add-int/lit8 v13, v13, 0x1

    move/from16 v7, v16

    const/4 v4, 0x3

    goto :goto_1

    .line 601
    .end local v11    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catchall_2
    move-exception v0

    goto :goto_4

    .line 572
    .restart local v11    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2
    move/from16 v16, v7

    .line 602
    .end local v11    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_4

    .line 601
    :catchall_3
    move-exception v0

    move/from16 v16, v7

    .line 569
    .end local v10    # "clsName":Ljava/lang/String;
    :goto_4
    add-int/lit8 v9, v9, 0x1

    move/from16 v7, v16

    const/4 v4, 0x3

    goto/16 :goto_0

    .line 604
    :cond_3
    monitor-exit v2

    return-void

    .line 558
    .end local v5    # "candidates":[Ljava/lang/String;
    .end local p0    # "classLoader":Ljava/lang/ClassLoader;
    :catchall_4
    move-exception v0

    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    throw v0
.end method

.method private static resolveSurfaceControlCloneApi()V
    .locals 7

    .line 608
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    const-class v3, Landroid/view/SurfaceControl;

    new-array v4, v0, [Ljava/lang/Class;

    const-class v5, Landroid/view/SurfaceControl;

    aput-object v5, v4, v1

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    .line 609
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 610
    .local v3, "copyCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 611
    sput-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyCtor:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 613
    .end local v3    # "copyCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    goto :goto_0

    .line 612
    :catchall_0
    move-exception v3

    .line 614
    :goto_0
    sget-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyCtor:Ljava/lang/reflect/Constructor;

    if-nez v3, :cond_0

    .line 616
    :try_start_1
    const-class v3, Landroid/view/SurfaceControl;

    new-array v4, v1, [Ljava/lang/Class;

    .line 617
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 618
    .local v3, "emptyCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    const-class v4, Landroid/view/SurfaceControl;

    const-string v5, "copyFrom"

    new-array v0, v0, [Ljava/lang/Class;

    const-class v6, Landroid/view/SurfaceControl;

    aput-object v6, v0, v1

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v2

    invoke-virtual {v4, v5, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 620
    .local v0, "copyFrom":Ljava/lang/reflect/Method;
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 621
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 622
    sput-object v3, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlEmptyCtor:Ljava/lang/reflect/Constructor;

    .line 623
    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->surfaceControlCopyFromMethod:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 625
    .end local v0    # "copyFrom":Ljava/lang/reflect/Method;
    .end local v3    # "emptyCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<Landroid/view/SurfaceControl;>;"
    goto :goto_1

    .line 624
    :catchall_1
    move-exception v0

    .line 627
    :cond_0
    :goto_1
    return-void
.end method

.method private static resolveViewRenderNodeField()V
    .locals 3

    .line 550
    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "mRenderNode"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 551
    .local v0, "f":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 552
    sput-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->viewRenderNodeField:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 555
    .end local v0    # "f":Ljava/lang/reflect/Field;
    goto :goto_0

    .line 553
    :catchall_0
    move-exception v0

    .line 554
    .local v0, "t":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "View.mRenderNode field unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/orvex/oneui/xposed/XLog;->d(Ljava/lang/String;)V

    .line 556
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method private static restoreHiddenLeashAlphaSafe(Ljava/lang/Object;Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;)V
    .locals 6
    .param p0, "player"    # Ljava/lang/Object;
    .param p1, "session"    # Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;

    .line 2476
    if-nez p0, :cond_0

    .line 2477
    return-void

    .line 2479
    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isPlayerForward(Ljava/lang/Object;Z)Z

    move-result v0

    .line 2480
    .local v0, "shouldRestore":Z
    const/4 v1, 0x0

    .line 2482
    .local v1, "candidateLeash":Landroid/view/SurfaceControl;
    const/4 v2, 0x1

    :try_start_0
    invoke-static {p0, v2}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->findPrimaryRemoteTarget(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v2

    .line 2483
    .local v2, "target":Ljava/lang/Object;
    if-eqz v2, :cond_1

    .line 2484
    const-string v3, "leash"

    invoke-static {v2, v3}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 2485
    .local v3, "leashObj":Ljava/lang/Object;
    instance-of v4, v3, Landroid/view/SurfaceControl;

    if-eqz v4, :cond_1

    move-object v4, v3

    check-cast v4, Landroid/view/SurfaceControl;

    .line 2486
    .local v4, "leash":Landroid/view/SurfaceControl;
    move-object v1, v4

    .line 2489
    .end local v3    # "leashObj":Ljava/lang/Object;
    .end local v4    # "leash":Landroid/view/SurfaceControl;
    :cond_1
    if-nez v1, :cond_2

    if-eqz p1, :cond_2

    iget-object v3, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedLeash:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_2

    .line 2490
    iget-object v3, p1, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;->capturedLeash:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/SurfaceControl;

    move-object v1, v3

    .line 2492
    :cond_2
    const/4 v3, 0x0

    .line 2493
    .local v3, "ownsLeash":Z
    if-eqz v1, :cond_4

    .line 2494
    sget-object v4, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2495
    :try_start_1
    sget-object v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, p0, :cond_3

    .line 2496
    const/4 v3, 0x1

    .line 2497
    sget-object v5, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->HIDDEN_LEASH_OWNERS:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2499
    :cond_3
    monitor-exit v4

    goto :goto_0

    :catchall_0
    move-exception v5

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "shouldRestore":Z
    .end local v1    # "candidateLeash":Landroid/view/SurfaceControl;
    .end local p0    # "player":Ljava/lang/Object;
    .end local p1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :try_start_2
    throw v5

    .line 2501
    .restart local v0    # "shouldRestore":Z
    .restart local v1    # "candidateLeash":Landroid/view/SurfaceControl;
    .restart local p0    # "player":Ljava/lang/Object;
    .restart local p1    # "session":Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks$PlayerGenieSession;
    :cond_4
    :goto_0
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->releaseHiddenLeashOwnership(Ljava/lang/Object;)V

    .line 2502
    if-eqz v0, :cond_5

    if-eqz v3, :cond_5

    if-eqz v1, :cond_5

    .line 2505
    invoke-virtual {v1}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 2506
    new-instance v4, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v4}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 2507
    .local v4, "tx":Landroid/view/SurfaceControl$Transaction;
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v1, v5}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 2508
    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 2509
    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2513
    .end local v2    # "target":Ljava/lang/Object;
    .end local v3    # "ownsLeash":Z
    .end local v4    # "tx":Landroid/view/SurfaceControl$Transaction;
    :cond_5
    goto :goto_1

    .line 2511
    :catchall_1
    move-exception v2

    .line 2512
    .local v2, "ignored":Ljava/lang/Throwable;
    invoke-static {p0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->releaseHiddenLeashOwnership(Ljava/lang/Object;)V

    .line 2514
    .end local v2    # "ignored":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method

.method private static safeReleaseSurfaceControl(Landroid/view/SurfaceControl;)V
    .locals 1
    .param p0, "sc"    # Landroid/view/SurfaceControl;

    .line 675
    if-nez p0, :cond_0

    .line 676
    return-void

    .line 679
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 680
    invoke-virtual {p0}, Landroid/view/SurfaceControl;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 683
    :cond_1
    goto :goto_0

    .line 682
    :catchall_0
    move-exception v0

    .line 684
    :goto_0
    return-void
.end method

.method private static scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 2
    .param p0, "target"    # Ljava/lang/Object;
    .param p1, "getter"    # Ljava/lang/String;
    .param p2, "setter"    # Ljava/lang/String;
    .param p3, "factor"    # F
    .param p4, "minVal"    # F

    .line 1585
    const/high16 v0, 0x7fc00000    # Float.NaN

    invoke-static {p0, p1, v0}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->getFloat(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result v0

    .line 1586
    .local v0, "cur":F
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    .line 1587
    mul-float v1, v0, p3

    invoke-static {p4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, p2, v1}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1589
    :cond_0
    return-void
.end method

.method private static selectRemoteTargetFromArray([Ljava/lang/Object;ILjava/util/List;ZZ)Ljava/lang/Object;
    .locals 10
    .param p0, "apps"    # [Ljava/lang/Object;
    .param p1, "targetMode"    # I
    .param p3, "opening"    # Z
    .param p4, "allowModeFallback"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/List<",
            "*>;ZZ)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 3116
    .local p2, "appeared":Ljava/util/List;, "Ljava/util/List<*>;"
    const/4 v0, 0x0

    .line 3117
    .local v0, "modeMatch":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 3119
    .local v1, "nonHomeFallback":Ljava/lang/Object;
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_7

    .line 3120
    aget-object v4, p0, v2

    .line 3121
    .local v4, "candidate":Ljava/lang/Object;
    if-eqz v4, :cond_6

    invoke-static {v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->isExcludedSystemTarget(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 3122
    goto :goto_2

    .line 3124
    :cond_0
    const-string v5, "leash"

    invoke-static {v4, v5}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 3125
    .local v5, "leashObj":Ljava/lang/Object;
    instance-of v6, v5, Landroid/view/SurfaceControl;

    if-eqz v6, :cond_6

    move-object v6, v5

    check-cast v6, Landroid/view/SurfaceControl;

    .local v6, "leash":Landroid/view/SurfaceControl;
    invoke-virtual {v6}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v7

    if-nez v7, :cond_1

    .line 3126
    goto :goto_2

    .line 3128
    :cond_1
    if-eqz p2, :cond_2

    invoke-interface {p2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 3129
    return-object v4

    .line 3131
    :cond_2
    const-string v7, "mode"

    invoke-static {v4, v7}, Lio/orvex/oneui/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 3132
    .local v7, "modeObj":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/Number;

    if-eqz v8, :cond_3

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    .local v8, "n":Ljava/lang/Number;
    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v9

    goto :goto_1

    .end local v8    # "n":Ljava/lang/Number;
    :cond_3
    const/4 v9, -0x1

    .line 3133
    .local v9, "mode":I
    :goto_1
    if-ne v9, p1, :cond_4

    if-nez v0, :cond_4

    .line 3134
    move-object v0, v4

    .line 3136
    :cond_4
    if-eqz p4, :cond_6

    if-nez v1, :cond_6

    if-eqz p3, :cond_5

    if-eq v9, v3, :cond_6

    .line 3137
    :cond_5
    move-object v1, v4

    .line 3119
    .end local v4    # "candidate":Ljava/lang/Object;
    .end local v5    # "leashObj":Ljava/lang/Object;
    .end local v6    # "leash":Landroid/view/SurfaceControl;
    .end local v7    # "modeObj":Ljava/lang/Object;
    .end local v9    # "mode":I
    :cond_6
    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 3140
    .end local v2    # "i":I
    :cond_7
    if-eqz v0, :cond_8

    move-object v2, v0

    goto :goto_3

    :cond_8
    move-object v2, v1

    :goto_3
    return-object v2
.end method

.method private static setRenderNodeClipToBounds(Landroid/view/View;Z)V
    .locals 2
    .param p0, "view"    # Landroid/view/View;
    .param p1, "clipToBounds"    # Z

    .line 3179
    if-eqz p0, :cond_2

    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->viewRenderNodeField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    goto :goto_1

    .line 3183
    :cond_0
    :try_start_0
    sget-object v0, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->viewRenderNodeField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3184
    .local v0, "rnObj":Ljava/lang/Object;
    instance-of v1, v0, Landroid/graphics/RenderNode;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/graphics/RenderNode;

    .line 3185
    .local v1, "rn":Landroid/graphics/RenderNode;
    invoke-virtual {v1, p1}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3188
    .end local v0    # "rnObj":Ljava/lang/Object;
    .end local v1    # "rn":Landroid/graphics/RenderNode;
    :cond_1
    goto :goto_0

    .line 3187
    :catchall_0
    move-exception v0

    .line 3189
    :goto_0
    return-void

    .line 3180
    :cond_2
    :goto_1
    return-void
.end method

.method private static tuneBa31kSpringConfig(Ljava/lang/Object;DD)V
    .locals 5
    .param p0, "springConfig"    # Ljava/lang/Object;
    .param p1, "speed"    # D
    .param p3, "bounce"    # D

    .line 1552
    invoke-static {p1, p2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1555
    :cond_0
    mul-double v0, p1, p1

    double-to-float v0, v0

    .line 1556
    .local v0, "speedSq":F
    const-string v1, "getStiffnessX"

    const-string v2, "setStiffnessX"

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v1, v2, v0, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1557
    const-string v1, "getStiffnessY"

    const-string v2, "setStiffnessY"

    invoke-static {p0, v1, v2, v0, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1558
    const-string v1, "getRectStiffness"

    const-string v2, "setRectStiffness"

    invoke-static {p0, v1, v2, v0, v3}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1560
    const-wide v1, 0x3fc0a3d70a3d70a4L    # 0.13

    mul-double/2addr v1, p3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v1

    double-to-float v1, v3

    .line 1561
    .local v1, "dampScale":F
    const-string v2, "getDampingX"

    const-string v3, "setDampingX"

    const v4, 0x3f428f5c    # 0.76f

    invoke-static {p0, v2, v3, v1, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1562
    const-string v2, "getDampingY"

    const-string v3, "setDampingY"

    invoke-static {p0, v2, v3, v1, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1563
    const-string v2, "getRectDamping"

    const-string v3, "setRectDamping"

    invoke-static {p0, v2, v3, v1, v4}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1564
    return-void

    .line 1553
    .end local v0    # "speedSq":F
    .end local v1    # "dampScale":F
    :cond_1
    :goto_0
    return-void
.end method

.method private static tuneCpiGenieSpringConfig(Ljava/lang/Object;D)V
    .locals 9
    .param p0, "springConfig"    # Ljava/lang/Object;
    .param p1, "closeResponse"    # D

    .line 1567
    invoke-static {p1, p2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1570
    :cond_0
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v0, p1

    .line 1571
    .local v0, "frequency":D
    mul-double v2, v0, v0

    double-to-float v2, v2

    .line 1572
    .local v2, "rectStiffness":F
    const/high16 v3, 0x42480000    # 50.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "setRectStiffness"

    invoke-static {p0, v4, v3}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1573
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "setRectDamping"

    invoke-static {p0, v5, v4}, Lio/orvex/oneui/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1575
    const-wide v4, 0x3fd5810624dd2f1bL    # 0.336

    div-double/2addr v4, p1

    .line 1576
    .local v4, "speedRatio":D
    mul-double v6, v4, v4

    double-to-float v6, v6

    .line 1577
    .local v6, "speedSq":F
    sub-float v3, v6, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v7, 0x3a83126f    # 0.001f

    cmpl-float v3, v3, v7

    if-lez v3, :cond_1

    .line 1578
    const-string v3, "getStiffnessX"

    const-string v7, "setStiffnessX"

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p0, v3, v7, v6, v8}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1579
    const-string v3, "getStiffnessY"

    const-string v7, "setStiffnessY"

    invoke-static {p0, v3, v7, v6, v8}, Lio/orvex/oneui/xposed/hooks/OneUiGenieTransitionHooks;->scaleFloatProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 1581
    :cond_1
    return-void

    .line 1568
    .end local v0    # "frequency":D
    .end local v2    # "rectStiffness":F
    .end local v4    # "speedRatio":D
    .end local v6    # "speedSq":F
    :cond_2
    :goto_0
    return-void
.end method
