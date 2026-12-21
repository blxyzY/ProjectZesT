.class final Ldev/flexy/controlcenter/Privacy;
.super Ljava/lang/Object;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Privacy$Use;
    }
.end annotation


# static fields
.field private static final ANIM_MS:J = 0x104L

.field private static final BEHIND:I = -0x1000000

.field private static final BLUR_PT:F = 22.0f

.field static final CAMERA:I = 0x0

.field private static final CAP:F = 0.705f

.field private static final CHEVRON:I = 0x3bffffff

.field private static final CHEVRON_H:F = 11.5f

.field private static final CHEVRON_W:F = 6.5f

.field private static final CIRCLE:F = 19.5f

.field private static final CLIP:Landroid/graphics/Path;

.field private static final COLOR:[I

.field private static final DIM:I = 0x40000000

.field private static final FADE_IN_MS:J = 0x104L

.field private static final FADE_OUT_MS:J = 0x208L

.field private static final FINGERS:[[F

.field private static final GAP:F = 10.0f

.field private static final GAP_END:[F

.field private static final GLYPH:[Ljava/lang/String;

.field private static final HAND_DY:F = 0.57f

.field private static final HAND_X:F = 10.85f

.field private static final ICON:F = 20.0f

.field private static final ICONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final INK:[[F

.field private static final KIND:F = 13.0f

.field private static final KIND_COLOR:I = -0x33000001

.field private static final LABELS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAUNCHABLE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final LINE:I = 0x28ffffff

.field private static final LINE_Y:F = 107.5f

.field private static final LIST_PITCH:F = 44.0f

.field private static final LIST_Y:F = 132.25f

.field static final LOCATION:I = 0x2

.field private static final LOCATION_NOTED_MS:J = 0x1f40L

.field static final MIC:I = 0x1

.field private static final NAME:F = 15.5f

.field private static final OPS:[Ljava/lang/String;

.field private static final OPS_MONITOR:[Ljava/lang/String;

.field private static final OP_FLAGS_ALL:I = 0x1f

.field private static final PALM_CX:F = -0.959f

.field private static final PALM_CY:F = 3.639f

.field private static final PALM_RX:F = 5.86f

.field private static final PALM_RY:F = 5.443f

.field private static final PANEL_L:F = 17.75f

.field private static final PANEL_R:F = 375.25f

.field private static final POLL:Ljava/lang/Runnable;

.field private static final POLL_LATER:Ljava/lang/Runnable;

.field private static final QUERY_MS:J = 0x3e8L

.field private static final R:Landroid/graphics/RectF;

.field private static final RECENT_MS:J = 0x1d4c0L

.field private static final REFRESH:Ljava/lang/Runnable;

.field private static final ROW_CX:F = 196.5f

.field private static final ROW_MAX_TEXT:F = 170.0f

.field private static final ROW_NAME:F = 15.0f

.field private static final ROW_Y:F = 67.0f

.field private static final SEEN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final TITLE:F = 17.0f

.field private static final TITLE_Y:F = 89.0f

.field private static askedAt:J

.field private static volatile asking:Z

.field private static bg:Landroid/os/Handler;

.field private static glyphsAdded:Z

.field private static handPath:Landroid/graphics/Path;

.field private static monitorOps:Z

.field private static node:Landroid/graphics/RenderNode;

.field private static open:Z

.field private static pressRow:Z

.field private static rowA:F

.field private static rowAt:J

.field private static final rowHit:Landroid/graphics/RectF;

.field private static rowShown:Z

.field private static rowUse:Ldev/flexy/controlcenter/Privacy$Use;

.field private static stepAt:J

.field private static t:F

.field private static thread:Landroid/os/HandlerThread;

.field private static volatile uses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;"
        }
    .end annotation
.end field

.field private static viewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldev/flexy/controlcenter/CCView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 61
    const-string v0, "android:fine_location"

    const-string v1, "android:coarse_location"

    const-string v2, "android:camera"

    const-string v3, "android:record_audio"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    .line 64
    const-string v5, "android:monitor_location"

    const-string v6, "android:monitor_location_high_power"

    const-string v1, "android:camera"

    const-string v2, "android:record_audio"

    const-string v3, "android:fine_location"

    const-string v4, "android:coarse_location"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->OPS_MONITOR:[Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->SEEN:Ljava/util/Map;

    .line 79
    const/16 v0, -0x60f6

    const v1, -0xf57b01

    const v2, -0xcf2ea8

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    .line 80
    const-string v0, "mic.fill"

    const-string v1, "location.fill"

    const-string v2, "video.fill"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    .line 82
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    .line 129
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 130
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    .line 131
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    .line 132
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    .line 137
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 143
    new-instance v0, Ldev/flexy/controlcenter/Privacy$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->REFRESH:Ljava/lang/Runnable;

    .line 152
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->monitorOps:Z

    .line 154
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    .line 161
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    .line 162
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    .line 221
    new-instance v0, Ldev/flexy/controlcenter/Privacy$3;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$3;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->POLL:Ljava/lang/Runnable;

    .line 231
    new-instance v0, Ldev/flexy/controlcenter/Privacy$4;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$4;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->POLL_LATER:Ljava/lang/Runnable;

    .line 567
    const/4 v0, 0x3

    new-array v1, v0, [F

    fill-array-data v1, :array_3

    new-array v2, v0, [F

    fill-array-data v2, :array_4

    new-array v3, v0, [F

    fill-array-data v3, :array_5

    new-array v4, v0, [F

    fill-array-data v4, :array_6

    filled-new-array {v1, v2, v3, v4}, [[F

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    .line 573
    new-array v0, v0, [F

    fill-array-data v0, :array_7

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    return-void

    :array_0
    .array-data 4
        0x41280000    # 10.5f
        0x40e00000    # 7.0f
    .end array-data

    :array_1
    .array-data 4
        0x40e00000    # 7.0f
        0x41280000    # 10.5f
    .end array-data

    :array_2
    .array-data 4
        0x41100000    # 9.0f
        0x41080000    # 8.5f
    .end array-data

    :array_3
    .array-data 4
        -0x3f248b44    # -6.858f
        0x3ff3b646    # 1.904f
        -0x3f4676c9    # -5.798f
    .end array-data

    :array_4
    .array-data 4
        -0x3f77be77    # -4.258f
        0x3ff45a1d    # 1.909f
        -0x3ef9db23    # -8.384f
    .end array-data

    :array_5
    .array-data 4
        -0x40328f5c    # -1.605f
        0x3ff1a9fc    # 1.888f
        -0x3eeeb021    # -9.082f
    .end array-data

    :array_6
    .array-data 4
        0x3f753f7d    # 0.958f
        0x3ffa1cac    # 1.954f
        -0x3f03645a    # -7.894f
    .end array-data

    :array_7
    .array-data 4
        -0x42e45a1d    # -0.038f
        -0x40b0e560    # -0.809f
        -0x40b60419    # -0.789f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 56
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->query(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/List;
    .locals 1

    .line 56
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$202(Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 56
    sput-object p0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Ljava/util/List;Ljava/util/List;)Z
    .locals 0

    .line 56
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Privacy;->same(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 56
    sput-boolean p0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    return p0
.end method

.method static synthetic access$500()Ljava/lang/Runnable;
    .locals 1

    .line 56
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->POLL_LATER:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$600(Ldev/flexy/controlcenter/CCView;)V
    .locals 0

    .line 56
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    return-void
.end method

.method static synthetic access$700()Ljava/lang/Runnable;
    .locals 1

    .line 56
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->POLL:Ljava/lang/Runnable;

    return-object v0
.end method

.method private static addGlyphs()V
    .locals 7

    .line 408
    const-string v0, "video.fill"

    const-string v1, "location.fill"

    const-string v2, "mic.fill"

    sget-boolean v3, Ldev/flexy/controlcenter/Privacy;->glyphsAdded:Z

    if-eqz v3, :cond_0

    .line 409
    return-void

    .line 411
    :cond_0
    const/4 v3, 0x1

    sput-boolean v3, Ldev/flexy/controlcenter/Privacy;->glyphsAdded:Z

    .line 413
    :try_start_0
    invoke-static {v2}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-nez v4, :cond_1

    .line 414
    const-string v4, "M395-435q-35-35-35-85v-240q0-50 35-85t85-35q50 0 85 35t35 85v240q0 50-35 85t-85 35q-50 0-85-35Zm45 275v-83q-92-13-157.5-78T203-479q-2-17 9-29t28-12q17 0 28.5 11.5T284-480q14 70 69.5 115T480-320q72 0 127-45.5T676-480q4-17 15.5-28.5T720-520q17 0 28 12t9 29q-14 91-79 157t-158 79v83q0 17-11.5 28.5T480-120q-17 0-28.5-11.5T440-160Z"

    invoke-static {v2, v3, v4, v6, v5}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 416
    :cond_1
    invoke-static {v1}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 417
    const-string v2, "M402-402 143-507q-13-5-19-15.5t-6-21.5q0-11 6.5-21.5T144-581l614-228q12-5 23-2t19 11q8 8 11 19t-2 23L581-144q-5 13-15.5 19.5T544-118q-11 0-21.5-6T507-143L402-402Z"

    invoke-static {v1, v3, v2, v6, v5}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 419
    :cond_2
    invoke-static {v0}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 420
    const-string v1, "M160-160q-33 0-56.5-23.5T80-240v-480q0-33 23.5-56.5T160-800h480q33 0 56.5 23.5T720-720v180l126-126q10-10 22-5t12 19v344q0 14-12 19t-22-5L720-420v180q0 33-23.5 56.5T640-160H160Z"

    invoke-static {v0, v3, v1, v6, v5}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 424
    :cond_3
    goto :goto_0

    .line 422
    :catchall_0
    move-exception v0

    .line 423
    const-string v1, "privacy glyphs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 425
    :goto_0
    return-void
.end method

.method private static ask(Ldev/flexy/controlcenter/CCView;)V
    .locals 6

    .line 170
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 171
    sget-boolean v2, Ldev/flexy/controlcenter/Privacy;->asking:Z

    if-nez v2, :cond_3

    sget-wide v2, Ldev/flexy/controlcenter/Privacy;->askedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    goto :goto_2

    .line 174
    :cond_0
    sput-wide v0, Ldev/flexy/controlcenter/Privacy;->askedAt:J

    .line 175
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    .line 176
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 177
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 178
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 180
    :goto_0
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    if-nez v0, :cond_2

    .line 181
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "cc-privacy"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    .line 182
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 183
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    .line 185
    :cond_2
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/Privacy$2;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/Privacy$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    goto :goto_1

    .line 215
    :catchall_0
    move-exception p0

    .line 216
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    .line 217
    const-string v0, "privacy thread"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 219
    :goto_1
    return-void

    .line 172
    :cond_3
    :goto_2
    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 404
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static drawIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;FF)V
    .locals 5

    .line 691
    if-nez p1, :cond_0

    .line 692
    return-void

    .line 694
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 695
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    invoke-static {v1, p2, p3}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 696
    sget-object p3, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 697
    const/high16 p3, 0x437f0000    # 255.0f

    mul-float/2addr p4, p3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 698
    instance-of p4, p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p4, :cond_3

    .line 700
    check-cast p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 701
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p4

    const/high16 v1, 0x42d80000    # 108.0f

    mul-float/2addr p4, v1

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr p4, v1

    .line 702
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p4, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 703
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    sub-float/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 704
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    .line 705
    invoke-virtual {p1}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 706
    invoke-virtual {p1}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 707
    if-eqz v2, :cond_1

    .line 708
    add-int v3, v1, p4

    add-int v4, p2, p4

    invoke-virtual {v2, v1, p2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 709
    invoke-virtual {v2, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 710
    invoke-virtual {v2, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 712
    :cond_1
    if-eqz p1, :cond_2

    .line 713
    add-int v2, v1, p4

    add-int/2addr p4, p2

    invoke-virtual {p1, v1, p2, v2, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 714
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 715
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 717
    :cond_2
    goto :goto_0

    .line 718
    :cond_3
    iget p4, p2, Landroid/graphics/RectF;->left:F

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    iget v1, p2, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p2, Landroid/graphics/RectF;->right:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p4, v1, v2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 719
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 720
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 722
    :goto_0
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 723
    return-void
.end method

.method private static drawPanel(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    .locals 24

    .line 639
    move-object/from16 v6, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v13

    .line 640
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 641
    const/high16 v0, 0x418e0000    # 17.75f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v12

    .line 642
    const v0, 0x43bba000    # 375.25f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v11

    .line 643
    add-float v0, v12, v11

    const/high16 v16, 0x40000000    # 2.0f

    div-float v17, v0, v16

    .line 644
    const/4 v0, -0x1

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    .line 645
    const/high16 v0, 0x42b20000    # 89.0f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    .line 646
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 647
    const v1, 0x412d999a    # 10.85f

    mul-float/2addr v1, v13

    add-float/2addr v1, v12

    const v2, 0x3f11eb85    # 0.57f

    mul-float/2addr v2, v13

    add-float/2addr v2, v0

    invoke-virtual {v14, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 648
    invoke-virtual {v14, v13, v13}, Landroid/graphics/Canvas;->scale(FF)V

    .line 649
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->hand()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v6, v10}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v14, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 650
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 651
    const/high16 v1, 0x41880000    # 17.0f

    const/16 v2, 0x28a

    invoke-virtual {v6, v1, v2, v10}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 652
    const-string v2, "\u041a\u043e\u043d\u0444\u0438\u0434\u0435\u043d\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    const-string v3, "Privacy"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41ec0000    # 29.5f

    mul-float/2addr v3, v13

    add-float/2addr v3, v12

    const v4, 0x413fc28f    # 11.985f

    mul-float/2addr v4, v13

    div-float v4, v4, v16

    add-float/2addr v0, v4

    invoke-virtual {v14, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 653
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const/high16 v1, 0x42d70000    # 107.5f

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v2

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v13}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v1, v3

    invoke-virtual {v0, v12, v2, v11, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 654
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const v1, 0x28ffffff

    invoke-static {v1, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 655
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 656
    const/16 v18, 0x0

    move/from16 v8, v18

    :goto_0
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_1

    const/4 v0, 0x6

    if-ge v8, v0, :cond_1

    .line 657
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ldev/flexy/controlcenter/Privacy$Use;

    .line 658
    int-to-float v0, v8

    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v0, v1

    const v1, 0x43044000    # 132.25f

    add-float/2addr v0, v1

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v19

    .line 659
    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr v0, v13

    .line 660
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    mul-float v2, v13, v16

    add-float/2addr v2, v12

    div-float v3, v0, v16

    sub-float v4, v19, v3

    add-float/2addr v0, v2

    add-float v3, v19, v3

    invoke-virtual {v1, v2, v4, v0, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 661
    iget-object v0, v7, Ldev/flexy/controlcenter/Privacy$Use;->icon:Landroid/graphics/drawable/Drawable;

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const/high16 v2, 0x40900000    # 4.5f

    mul-float/2addr v2, v13

    invoke-static {v14, v0, v1, v2, v15}, Ldev/flexy/controlcenter/Privacy;->drawIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;FF)V

    .line 662
    const/high16 v0, 0x41700000    # 15.0f

    const/16 v5, 0x190

    invoke-virtual {v6, v0, v5, v10}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v0

    .line 663
    const/high16 v1, 0x41fc0000    # 31.5f

    mul-float/2addr v1, v13

    add-float/2addr v1, v12

    .line 664
    const/high16 v2, 0x41040000    # 8.25f

    mul-float/2addr v2, v13

    sub-float v20, v17, v2

    .line 665
    iget-object v2, v7, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v13

    sub-float v3, v20, v3

    sub-float/2addr v3, v1

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v0, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 666
    const v3, 0x41293333    # 10.575f

    mul-float/2addr v3, v13

    div-float v3, v3, v16

    add-float v3, v19, v3

    invoke-virtual {v14, v2, v1, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 667
    const/high16 v0, 0x41980000    # 19.0f

    mul-float v21, v13, v0

    .line 668
    div-float v4, v21, v16

    add-float v22, v20, v4

    sget-object v0, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    iget v1, v7, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget v0, v0, v1

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v22

    move/from16 v3, v19

    move v14, v5

    move/from16 v5, v23

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 669
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    iget v1, v7, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v0, v0, v1

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v2, v7, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v1, v1, v2

    aget v1, v1, v18

    mul-float/2addr v1, v13

    const v2, 0x3f7851ec    # 0.97f

    mul-float/2addr v1, v2

    sget-object v3, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v4, v7, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget v3, v3, v4

    mul-float/2addr v3, v13

    mul-float/2addr v2, v3

    move-object v3, v7

    move-object/from16 v7, p1

    move v4, v8

    move-object v8, v0

    move-object v0, v9

    move/from16 v9, v22

    move v5, v10

    move/from16 v10, v19

    move/from16 v22, v11

    move v11, v1

    move v1, v12

    move v12, v2

    move v2, v13

    move v13, v5

    invoke-static/range {v7 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 671
    const v7, -0x33000001    # -1.3421772E8f

    invoke-static {v7, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v6, v8, v14, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v7

    .line 672
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, v3, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    invoke-static {v9}, Ldev/flexy/controlcenter/Privacy;->kind(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v3, v3, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eqz v3, :cond_0

    const-string v3, ""

    goto :goto_1

    :cond_0
    const-string v3, ", \u043d\u0435\u0434\u0430\u0432\u043d\u043e"

    const-string v9, ", recently"

    invoke-static {v3, v9}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 673
    add-float v20, v20, v21

    const/high16 v8, 0x41000000    # 8.0f

    mul-float v13, v2, v8

    add-float v8, v20, v13

    .line 674
    sub-float v11, v22, v8

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v7, v11, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 675
    const v9, 0x4112a3d7    # 9.165f

    mul-float v13, v2, v9

    div-float v13, v13, v16

    add-float v9, v19, v13

    move-object/from16 v10, p1

    invoke-virtual {v10, v3, v8, v9, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 656
    add-int/lit8 v8, v4, 0x1

    move-object v9, v0

    move v12, v1

    move v13, v2

    move-object v14, v10

    move/from16 v11, v22

    move v10, v5

    goto/16 :goto_0

    .line 677
    :cond_1
    return-void
.end method

.method static drawRow(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    .locals 27

    .line 493
    move-object/from16 v0, p0

    const/4 v7, 0x0

    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->addGlyphs()V

    .line 494
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 495
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 496
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v8, v3

    goto :goto_0

    :cond_0
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    move-object v8, v1

    .line 497
    :goto_0
    if-eqz v8, :cond_1

    .line 498
    sput-object v8, Ldev/flexy/controlcenter/Privacy;->rowUse:Ldev/flexy/controlcenter/Privacy$Use;

    .line 500
    :cond_1
    const/4 v1, 0x0

    if-eqz v8, :cond_2

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    move v2, v1

    .line 501
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 502
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v6

    const v9, 0x3c23d70a    # 0.01f

    cmpg-float v6, v6, v9

    const-wide/16 v9, 0x0

    if-lez v6, :cond_6

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_4

    .line 505
    :cond_3
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpl-float v6, v6, v2

    if-eqz v6, :cond_7

    .line 506
    sget-wide v11, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    cmp-long v6, v11, v9

    if-nez v6, :cond_4

    move-wide v11, v9

    goto :goto_2

    :cond_4
    sget-wide v11, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    sub-long v11, v4, v11

    const-wide/16 v13, 0x32

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    .line 507
    :goto_2
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpl-float v6, v2, v6

    if-lez v6, :cond_5

    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    long-to-float v11, v11

    const/high16 v12, 0x43820000    # 260.0f

    div-float/2addr v11, v12

    add-float/2addr v6, v11

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    goto :goto_3

    .line 508
    :cond_5
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    long-to-float v11, v11

    const/high16 v12, 0x44020000    # 520.0f

    div-float/2addr v11, v12

    sub-float/2addr v6, v11

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    :goto_3
    sput v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    goto :goto_5

    .line 504
    :cond_6
    :goto_4
    sput v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    .line 510
    :cond_7
    :goto_5
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpl-float v2, v6, v2

    if-eqz v2, :cond_9

    .line 512
    sput-wide v4, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    .line 513
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v0, :cond_8

    .line 514
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 516
    :cond_8
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 517
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_6

    .line 519
    :cond_9
    sput-wide v9, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    .line 521
    :goto_6
    sget v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_a

    .line 522
    sput-object v3, Ldev/flexy/controlcenter/Privacy;->rowUse:Ldev/flexy/controlcenter/Privacy$Use;

    .line 524
    :cond_a
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->rowUse:Ldev/flexy/controlcenter/Privacy$Use;

    .line 525
    if-eqz v9, :cond_d

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_8

    .line 529
    :cond_b
    sget v1, Ldev/flexy/controlcenter/Privacy;->rowA:F

    sget v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    mul-float/2addr v1, v2

    sget v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v2, v10

    const/high16 v3, 0x40400000    # 3.0f

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    .line 530
    mul-float v11, p2, v1

    .line 531
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v12

    .line 532
    const/high16 v1, 0x42860000    # 67.0f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v20

    .line 533
    const v1, 0x43448000    # 196.5f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 534
    const/4 v13, -0x1

    invoke-static {v13, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    const/high16 v3, 0x41780000    # 15.5f

    const/16 v4, 0x1fe

    invoke-virtual {v0, v3, v4, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v15

    .line 535
    iget-object v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v12

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v15, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v14

    .line 536
    invoke-virtual {v15, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v21

    .line 537
    const/high16 v2, 0x419c0000    # 19.5f

    mul-float v22, v12, v2

    .line 538
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v23, v12, v2

    add-float v2, v22, v23

    add-float v2, v2, v21

    add-float v2, v2, v23

    const/high16 v3, 0x40d00000    # 6.5f

    mul-float v24, v12, v3

    add-float v25, v2, v24

    .line 539
    div-float v2, v25, v10

    sub-float v26, v1, v2

    .line 540
    div-float v5, v22, v10

    add-float v16, v26, v5

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget v1, v1, v2

    invoke-static {v1, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, v16

    move/from16 v4, v20

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 541
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    iget v1, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v0, v0, v1

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v1, v1, v2

    aget v1, v1, v7

    mul-float v17, v1, v12

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    aget v1, v1, v2

    mul-float v18, v1, v12

    .line 542
    invoke-static {v13, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 541
    move-object/from16 v13, p1

    move-object v1, v14

    move-object v14, v0

    move-object v0, v15

    move/from16 v15, v16

    move/from16 v16, v20

    invoke-static/range {v13 .. v19}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 543
    add-float v22, v26, v22

    add-float v3, v22, v23

    .line 544
    const v4, 0x412ed70a

    mul-float/2addr v4, v12

    div-float/2addr v4, v10

    add-float v4, v20, v4

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 545
    const-string v14, "chevron.right"

    add-float v3, v3, v21

    add-float v3, v3, v23

    div-float v0, v24, v10

    add-float v15, v3, v0

    const/high16 v0, 0x41380000    # 11.5f

    mul-float v18, v12, v0

    .line 546
    const v0, 0x3bffffff

    invoke-static {v0, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 545
    move-object/from16 v13, p1

    move/from16 v16, v20

    move/from16 v17, v24

    invoke-static/range {v13 .. v19}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 547
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v12

    sub-float v3, v26, v1

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v12, v4

    sub-float v4, v20, v12

    add-float v26, v26, v25

    add-float v1, v26, v1

    add-float v5, v20, v12

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 548
    if-eqz v8, :cond_c

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_c

    goto :goto_7

    :cond_c
    move v2, v7

    :goto_7
    sput-boolean v2, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    .line 552
    goto :goto_9

    .line 526
    :cond_d
    :goto_8
    sput-boolean v7, Ldev/flexy/controlcenter/Privacy;->rowShown:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 527
    return-void

    .line 549
    :catchall_0
    move-exception v0

    .line 550
    sput-boolean v7, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    .line 551
    const-string v1, "privacy row"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 553
    :goto_9
    return-void
.end method

.method private static ease(F)F
    .locals 2

    .line 487
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float v1, p0, p0

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    return v0
.end method

.method private static hand()Landroid/graphics/Path;
    .locals 13

    .line 581
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->handPath:Landroid/graphics/Path;

    .line 582
    if-eqz v0, :cond_0

    .line 583
    return-object v0

    .line 585
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 586
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 587
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/high16 v6, 0x43340000    # 180.0f

    const/4 v7, 0x2

    const v8, 0x4068e560    # 3.639f

    const/4 v9, 0x1

    if-ge v5, v3, :cond_1

    aget-object v10, v2, v5

    .line 588
    aget v11, v10, v4

    .line 589
    aget v9, v10, v9

    .line 590
    aget v7, v10, v7

    .line 591
    new-instance v10, Landroid/graphics/Path;

    invoke-direct {v10}, Landroid/graphics/Path;-><init>()V

    .line 592
    invoke-virtual {v10, v11, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 593
    const/high16 v12, 0x40000000    # 2.0f

    div-float v12, v9, v12

    add-float/2addr v12, v7

    invoke-virtual {v10, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 594
    add-float v12, v11, v9

    add-float/2addr v9, v7

    invoke-virtual {v0, v11, v7, v12, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 595
    invoke-virtual {v10, v0, v6, v6, v4}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 596
    invoke-virtual {v10, v12, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 597
    invoke-virtual {v10}, Landroid/graphics/Path;->close()V

    .line 598
    sget-object v6, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v1, v10, v6}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 587
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 600
    :cond_1
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    aget-object v2, v2, v4

    aget v2, v2, v4

    .line 601
    sget-object v3, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    aget-object v3, v3, v9

    aget v3, v3, v4

    .line 602
    sget-object v5, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    aget-object v5, v5, v7

    aget v5, v5, v4

    .line 603
    sget-object v10, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    const/4 v11, 0x3

    aget-object v10, v10, v11

    aget v10, v10, v4

    sget-object v12, Ldev/flexy/controlcenter/Privacy;->FINGERS:[[F

    aget-object v11, v12, v11

    aget v11, v11, v9

    add-float/2addr v10, v11

    .line 604
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 605
    invoke-virtual {v11, v2, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 606
    sget-object v12, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    aget v12, v12, v4

    invoke-virtual {v11, v2, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 607
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    aget v2, v2, v4

    invoke-virtual {v11, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 608
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    aget v2, v2, v9

    invoke-virtual {v11, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 609
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    aget v2, v2, v9

    invoke-virtual {v11, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 610
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    aget v2, v2, v7

    invoke-virtual {v11, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 611
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->GAP_END:[F

    aget v2, v2, v7

    invoke-virtual {v11, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 612
    invoke-virtual {v11, v10, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 613
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 614
    sget-object v2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v1, v11, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 615
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 616
    const v3, -0x40191688    # -1.8039999f

    const v5, 0x41114fdf    # 9.082f

    const v7, -0x3f25cac0    # -6.8190002f

    const v9, 0x409cd4fe    # 4.901f

    invoke-virtual {v0, v7, v3, v9, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 617
    invoke-virtual {v2, v9, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 618
    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v6, v4}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 619
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 620
    sget-object v0, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 621
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 622
    const v2, 0x3f6e978d    # 0.932f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const v4, 0x40bda1cb    # 5.926f

    const v5, -0x40bae148    # -0.77f

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 623
    sget-object v2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 624
    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 625
    const v2, 0x3fc4bc6a    # 1.537f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const v4, 0x403db22d    # 2.964f

    const v5, 0x40b049ba    # 5.509f

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 626
    sget-object v2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 627
    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 628
    const v2, 0x40a3d70a    # 5.12f

    const v3, -0x40616873    # -1.239f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 629
    const v2, 0x40d9999a    # 6.8f

    const v3, -0x411b22d1    # -0.447f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 630
    const v2, 0x408cf5c3    # 4.405f

    const v3, 0x40c14fdf    # 6.041f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 631
    const v2, 0x3fd16873    # 1.636f

    const v3, 0x4097851f    # 4.735f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 632
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 633
    sget-object v2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 634
    sput-object v1, Ldev/flexy/controlcenter/Privacy;->handPath:Landroid/graphics/Path;

    .line 635
    return-object v1
.end method

.method private static kind(I)Ljava/lang/String;
    .locals 1

    .line 680
    packed-switch p0, :pswitch_data_0

    .line 686
    const-string p0, "\u0413\u0435\u043e\u043f\u043e\u0437\u0438\u0446\u0438\u044f"

    const-string v0, "Location"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 684
    :pswitch_0
    const-string p0, "\u041c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v0, "Microphone"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 682
    :pswitch_1
    const-string p0, "\u041a\u0430\u043c\u0435\u0440\u0430"

    const-string v0, "Camera"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$query$0(Ldev/flexy/controlcenter/Privacy$Use;Ldev/flexy/controlcenter/Privacy$Use;)I
    .locals 2

    .line 369
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eq v0, v1, :cond_1

    .line 370
    iget-boolean p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0

    .line 372
    :cond_1
    iget v0, p0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget v1, p1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    if-eq v0, v1, :cond_2

    .line 373
    iget p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget p1, p1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    sub-int/2addr p0, p1

    return p0

    .line 375
    :cond_2
    iget-wide v0, p1, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    iget-wide p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static lastAccess(Ljava/lang/Object;)J
    .locals 5

    .line 391
    const-wide/16 v0, -0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getLastAccessTime"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v3, 0x1f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 392
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_0

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-wide v0

    .line 393
    :catchall_0
    move-exception v2

    .line 395
    :try_start_1
    const-string v2, "getTime"

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 396
    instance-of v2, p0, Ljava/lang/Long;

    if-eqz v2, :cond_1

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    return-wide v0

    .line 397
    :catchall_1
    move-exception p0

    .line 398
    return-wide v0
.end method

.method private static lastDuration(Ljava/lang/Object;)J
    .locals 5

    .line 382
    const-wide/16 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getLastDuration"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v3, 0x1f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 383
    instance-of v2, p0, Ljava/lang/Long;

    if-eqz v2, :cond_0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-wide v0

    .line 384
    :catchall_0
    move-exception p0

    .line 385
    return-wide v0
.end method

.method static onDraw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .locals 7

    .line 431
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 433
    sput-boolean v2, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 434
    sput v3, Ldev/flexy/controlcenter/Privacy;->t:F

    .line 436
    :cond_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    .line 438
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 440
    :cond_1
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->step(Ldev/flexy/controlcenter/CCView;)V

    .line 441
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v0, v0, v4

    if-lez v0, :cond_5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 446
    :cond_2
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    if-nez v0, :cond_3

    .line 447
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v5, "cc-privacy"

    invoke-direct {v0, v5}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    .line 449
    :cond_3
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    invoke-virtual {v0, v2, v2, v5, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 450
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 452
    :try_start_1
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 454
    :try_start_2
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 455
    nop

    .line 456
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->ease(F)F

    move-result v0

    .line 457
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    const/high16 v5, 0x41b00000    # 22.0f

    mul-float/2addr v2, v5

    mul-float/2addr v2, v0

    .line 458
    sget-object v5, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    cmpl-float v1, v2, v1

    if-lez v1, :cond_4

    sget-object v1, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v2, v2, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v5, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 459
    const/high16 v1, -0x1000000

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 460
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 463
    goto :goto_2

    .line 454
    :catchall_0
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 455
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 461
    :catchall_1
    move-exception v0

    .line 462
    const-string v1, "privacy blur"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    .line 443
    :cond_5
    :goto_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->drawFrame(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V

    .line 466
    :goto_2
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->holdGlow(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V

    .line 467
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_6

    .line 469
    :try_start_3
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->ease(F)F

    move-result v0

    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/Privacy;->drawPanel(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 472
    goto :goto_3

    .line 470
    :catchall_2
    move-exception p1

    .line 471
    const-string v0, "privacy panel"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 474
    :cond_6
    :goto_3
    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz p1, :cond_7

    sget p1, Ldev/flexy/controlcenter/Privacy;->t:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_8

    :cond_7
    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-nez p1, :cond_9

    sget p1, Ldev/flexy/controlcenter/Privacy;->t:F

    cmpl-float p1, p1, v3

    if-lez p1, :cond_9

    .line 475
    :cond_8
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 477
    :cond_9
    return-void
.end method

.method private static query(Landroid/content/Context;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 257
    const-class v0, Landroid/app/AppOpsManager;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/app/AppOpsManager;

    .line 258
    const-class v0, Landroid/app/AppOpsManager;

    const-string v3, "getPackagesForOps"

    const-class v4, [Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 260
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->monitorOps:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    .line 262
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->OPS_MONITOR:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 263
    :catchall_0
    move-exception v0

    .line 264
    sput-boolean v4, Ldev/flexy/controlcenter/Privacy;->monitorOps:Z

    .line 265
    const-string v5, "privacy monitor ops"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 266
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 267
    :goto_0
    goto :goto_1

    .line 269
    :cond_0
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 271
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 272
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 273
    if-eqz v0, :cond_10

    .line 274
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 275
    const-string v8, "getPackageName"

    invoke-static {v7, v8}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 276
    const-string v9, "getUid"

    invoke-static {v7, v9}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 277
    if-eqz v8, :cond_f

    const v10, 0x186a0

    rem-int v10, v9, v10

    const/16 v11, 0x2710

    if-lt v10, v11, :cond_f

    const-string v10, "com.android.systemui"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    .line 278
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 279
    goto :goto_2

    .line 281
    :cond_1
    const-string v10, "getOps"

    invoke-static {v7, v10}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 282
    if-nez v7, :cond_2

    .line 283
    goto :goto_2

    .line 285
    :cond_2
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 286
    const-string v11, "getOpStr"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 287
    if-nez v11, :cond_3

    .line 288
    goto :goto_3

    .line 290
    :cond_3
    const-string v12, "camera"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    const/4 v13, 0x2

    if-eqz v12, :cond_4

    move v12, v4

    goto :goto_4

    :cond_4
    const-string v12, "record_audio"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    const/4 v12, 0x1

    goto :goto_4

    :cond_5
    move v12, v13

    .line 291
    :goto_4
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v15, "isRunning"

    invoke-static {v10, v15}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v14

    .line 292
    invoke-static {v10}, Ldev/flexy/controlcenter/Privacy;->lastAccess(Ljava/lang/Object;)J

    move-result-wide v15

    .line 293
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v4, "|"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 294
    move-object v6, v0

    const-wide/16 v0, 0x0

    if-ne v12, v13, :cond_6

    if-nez v14, :cond_6

    const-string v13, "monitor"

    invoke-virtual {v11, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_6

    cmp-long v11, v15, v0

    if-lez v11, :cond_6

    sub-long v17, v2, v15

    const-wide/16 v19, 0x1f40

    cmp-long v11, v17, v19

    if-gtz v11, :cond_6

    .line 297
    const/4 v14, 0x1

    .line 299
    :cond_6
    if-eqz v14, :cond_7

    .line 300
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->SEEN:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 304
    :cond_7
    cmp-long v11, v15, v0

    if-lez v11, :cond_8

    invoke-static {v10}, Ldev/flexy/controlcenter/Privacy;->lastDuration(Ljava/lang/Object;)J

    move-result-wide v10

    invoke-static {v0, v1, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    add-long/2addr v15, v10

    move-wide v10, v15

    goto :goto_5

    :cond_8
    move-wide v10, v0

    .line 305
    :goto_5
    sget-object v13, Ldev/flexy/controlcenter/Privacy;->SEEN:Ljava/util/Map;

    invoke-interface {v13, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Long;

    .line 306
    if-eqz v13, :cond_9

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_6

    :cond_9
    move-wide v0, v10

    .line 307
    :goto_6
    const-wide/16 v10, 0x0

    cmp-long v10, v0, v10

    if-lez v10, :cond_d

    sub-long v10, v2, v0

    const-wide/32 v15, 0x1d4c0

    cmp-long v10, v10, v15

    if-gtz v10, :cond_d

    const-wide/32 v10, 0xea60

    add-long/2addr v10, v2

    cmp-long v10, v0, v10

    if-lez v10, :cond_a

    .line 308
    move-object/from16 v1, p0

    move-object v0, v6

    const/4 v4, 0x0

    goto/16 :goto_3

    .line 310
    :cond_a
    move-wide v15, v0

    .line 312
    :goto_7
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Privacy$Use;

    .line 313
    if-nez v0, :cond_b

    .line 314
    new-instance v0, Ldev/flexy/controlcenter/Privacy$Use;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$Use;-><init>()V

    .line 315
    iput-object v8, v0, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    .line 316
    iput v9, v0, Ldev/flexy/controlcenter/Privacy$Use;->uid:I

    .line 317
    iput v12, v0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    .line 318
    invoke-interface {v5, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    :cond_b
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    or-int/2addr v1, v14

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    .line 321
    iget-wide v10, v0, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    if-eqz v14, :cond_c

    move-wide v12, v2

    goto :goto_8

    :cond_c
    move-wide v12, v15

    :goto_8
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    iput-wide v10, v0, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    .line 322
    move-object/from16 v1, p0

    move-object v0, v6

    const/4 v4, 0x0

    goto/16 :goto_3

    .line 307
    :cond_d
    move-object/from16 v1, p0

    move-object v0, v6

    const/4 v4, 0x0

    goto/16 :goto_3

    .line 323
    :cond_e
    move-object v6, v0

    move-object/from16 v1, p0

    const/4 v4, 0x0

    goto/16 :goto_2

    .line 277
    :cond_f
    move-object v6, v0

    move-object/from16 v1, p0

    const/4 v4, 0x0

    goto/16 :goto_2

    .line 325
    :cond_10
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 326
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 327
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ldev/flexy/controlcenter/Privacy$Use;

    .line 329
    sget-object v5, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    monitor-enter v5

    .line 330
    :try_start_1
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    iget-object v6, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 331
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 332
    if-nez v0, :cond_12

    .line 333
    iget-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_a

    :cond_11
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 334
    sget-object v5, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    monitor-enter v5

    .line 335
    :try_start_2
    sget-object v6, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    iget-object v7, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v6, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    monitor-exit v5

    goto :goto_b

    :catchall_1
    move-exception v0

    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 338
    :cond_12
    :goto_b
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_13

    .line 339
    goto :goto_9

    .line 343
    :cond_13
    sget-object v6, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    monitor-enter v6

    .line 344
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    iget-object v5, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 345
    sget-object v5, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    iget-object v7, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    .line 346
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 347
    if-nez v0, :cond_15

    .line 349
    :try_start_4
    iget-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const/4 v7, 0x0

    :try_start_5
    invoke-virtual {v1, v0, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 350
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 351
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 355
    move-object/from16 v21, v5

    move-object v5, v0

    move-object/from16 v0, v21

    goto :goto_d

    .line 352
    :catchall_2
    move-exception v0

    goto :goto_c

    :catchall_3
    move-exception v0

    const/4 v7, 0x0

    .line 353
    :goto_c
    iget-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    .line 354
    const/4 v5, 0x0

    .line 356
    :goto_d
    sget-object v6, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    monitor-enter v6

    .line 357
    :try_start_6
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    iget-object v9, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v8, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    if-eqz v5, :cond_14

    .line 359
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    iget-object v9, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v8, v9, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    :cond_14
    monitor-exit v6

    goto :goto_e

    :catchall_4
    move-exception v0

    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw v0

    .line 347
    :cond_15
    const/4 v7, 0x0

    .line 363
    :goto_e
    iput-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    .line 364
    iput-object v5, v4, Ldev/flexy/controlcenter/Privacy$Use;->icon:Landroid/graphics/drawable/Drawable;

    .line 365
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 366
    goto/16 :goto_9

    .line 346
    :catchall_5
    move-exception v0

    :try_start_7
    monitor-exit v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    throw v0

    .line 331
    :catchall_6
    move-exception v0

    :try_start_8
    monitor-exit v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    throw v0

    .line 368
    :cond_16
    new-instance v0, Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 377
    return-object v2
.end method

.method private static same(Ljava/util/List;Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;)Z"
        }
    .end annotation

    .line 243
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 244
    return v2

    .line 246
    :cond_0
    move v0, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 247
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    .line 248
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Privacy$Use;

    .line 249
    iget-object v4, v1, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    iget-object v5, v3, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, v1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget v5, v3, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    if-ne v4, v5, :cond_2

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    iget-boolean v3, v3, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eq v1, v3, :cond_1

    goto :goto_1

    .line 246
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 250
    :cond_2
    :goto_1
    return v2

    .line 253
    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method static statusArrow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFI)F
    .locals 9

    .line 773
    nop

    .line 774
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    .line 775
    iget v1, v1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 776
    nop

    .line 777
    const/4 v0, 0x1

    goto :goto_1

    .line 779
    :cond_0
    goto :goto_0

    .line 774
    :cond_1
    const/4 v0, 0x0

    .line 780
    :goto_1
    invoke-static {p1}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 781
    if-nez v0, :cond_2

    .line 782
    return p2

    .line 784
    :cond_2
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->addGlyphs()V

    .line 785
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p1

    .line 786
    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, p1, v0

    .line 787
    const v0, 0x40f66666    # 7.7f

    mul-float/2addr v0, p1

    sub-float v0, p2, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v8, v5, v1

    sub-float/2addr v0, v8

    .line 788
    const-string v2, "location.fill"

    const/high16 v1, 0x41280000    # 10.5f

    mul-float v6, p1, v1

    move-object v1, p0

    move v3, v0

    move v4, p3

    move v7, p4

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 789
    sub-float/2addr v0, v8

    return v0

    .line 790
    :catchall_0
    move-exception p0

    .line 791
    const-string p1, "privacy arrow"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 792
    return p2
.end method

.method private static step(Ldev/flexy/controlcenter/CCView;)V
    .locals 6

    .line 480
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 481
    sget-wide v2, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    const/4 v2, 0x0

    if-nez p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    sget-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    sub-long v3, v0, v3

    long-to-float p0, v3

    const/high16 v3, 0x43820000    # 260.0f

    div-float/2addr p0, v3

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 482
    :goto_0
    sput-wide v0, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 483
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz v0, :cond_1

    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    add-float/2addr v0, p0

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_1

    :cond_1
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    sub-float/2addr v0, p0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :goto_1
    sput p0, Ldev/flexy/controlcenter/Privacy;->t:F

    .line 484
    return-void
.end method

.method static touch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 730
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 731
    sget-boolean v2, Ldev/flexy/controlcenter/Privacy;->open:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_6

    sget v2, Ldev/flexy/controlcenter/Privacy;->t:F

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_0

    goto :goto_2

    .line 739
    :cond_0
    const v2, 0x3f7d70a4    # 0.99f

    if-nez v1, :cond_2

    .line 740
    sget-boolean v1, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    if-eqz v1, :cond_1

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result p0

    cmpl-float p0, p0, v2

    if-lez p0, :cond_1

    sget-object p0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    .line 741
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v5, v0

    :goto_0
    sput-boolean v5, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 742
    sget-boolean p0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    return p0

    .line 744
    :cond_2
    sget-boolean v6, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    if-nez v6, :cond_3

    .line 745
    return v0

    .line 747
    :cond_3
    if-ne v1, v5, :cond_4

    .line 748
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 749
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v6, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result p1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_5

    .line 750
    sput-boolean v5, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 751
    sput-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 752
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_1

    .line 754
    :cond_4
    const/4 p0, 0x3

    if-ne v1, p0, :cond_5

    .line 755
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 757
    :cond_5
    :goto_1
    return v5

    .line 732
    :cond_6
    :goto_2
    if-ne v1, v5, :cond_7

    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz p1, :cond_7

    .line 733
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 734
    sput-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 735
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 737
    :cond_7
    return v5

    .line 758
    :catchall_0
    move-exception p0

    .line 759
    const-string p1, "privacy touch"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 760
    return v0
.end method
