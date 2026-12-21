.class final Ldev/flexy/controlcenter/Settle;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# static fields
.field static final INSTANCE:Ldev/flexy/controlcenter/Settle;

.field static active:Z

.field static downOk:Z

.field static downX:F

.field static downY:F

.field static from:F

.field static pendingState:I

.field static pendingView:Landroid/view/View;

.field static startMs:J

.field static to:F

.field static tracker:Landroid/view/VelocityTracker;

.field static until:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldev/flexy/controlcenter/Settle;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Settle;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Settle;->INSTANCE:Ldev/flexy/controlcenter/Settle;

    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/Settle;->pendingState:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static back(Landroid/view/MotionEvent;)V
    .registers 5

    return-void

    sget-boolean v0, Ldev/flexy/controlcenter/NcOpen;->open:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    sget-boolean v0, Ldev/flexy/controlcenter/PanelSwitch;->hios:Z

    if-eqz v0, :cond_46

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_46

    sget-boolean v0, Ldev/flexy/controlcenter/Settle;->active:Z

    if-nez v0, :cond_46

    sget-boolean v0, Ldev/flexy/controlcenter/Settle;->downOk:Z

    if-eqz v0, :cond_46

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_46

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sget v1, Ldev/flexy/controlcenter/Settle;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    sget v2, Ldev/flexy/controlcenter/Settle;->downY:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v3, v2, v1

    if-lez v3, :cond_46

    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-gez v3, :cond_46

    const/high16 v3, 0x42f00000    # 120.0f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_46

    const/4 v3, 0x0

    invoke-static {v3}, Ldev/flexy/controlcenter/Settle;->goTo(F)V
    :try_end_46
    .catchall {:try_start_5 .. :try_end_46} :catchall_47

    :cond_46
    return-void

    :catchall_47
    move-exception v0

    return-void
.end method

.method static blocks()Z
    .registers 4

    const/4 v0, 0x0
    return v0

    sget-boolean v0, Ldev/flexy/controlcenter/Settle;->active:Z

    if-nez v0, :cond_e

    sget-wide v0, Ldev/flexy/controlcenter/Settle;->until:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-gez v0, :cond_10

    :cond_e
    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method static finish()V
    .registers 9

    sget-boolean v0, Ldev/flexy/controlcenter/Settle;->active:Z

    if-eqz v0, :cond_2f

    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Settle;->active:Z

    sget v0, Ldev/flexy/controlcenter/Settle;->to:F

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_11

    const/4 v2, 0x1

    :cond_11
    sget v4, Ldev/flexy/controlcenter/Settle;->pendingState:I

    sget-object v3, Ldev/flexy/controlcenter/Settle;->pendingView:Landroid/view/View;

    if-eq v4, v2, :cond_23

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x190

    add-long/2addr v5, v7

    sput-wide v5, Ldev/flexy/controlcenter/Settle;->until:J

    invoke-static {v2}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    :cond_23
    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->drive(F)V

    if-nez v3, :cond_2c

    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->root()Landroid/view/View;

    move-result-object v3

    :cond_2c
    invoke-static {v3, v2}, Ldev/flexy/controlcenter/ControlCenter;->onSplitState(Landroid/view/View;I)V

    :cond_2f
    return-void
.end method

.method static goTo(F)V
    .registers 5

    return-void

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/Settle;->active:Z

    const/4 v1, -0x1

    sput v1, Ldev/flexy/controlcenter/Settle;->pendingState:I

    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/Settle;->pendingView:Landroid/view/View;

    sput v0, Ldev/flexy/controlcenter/Settle;->from:F

    sput p0, Ldev/flexy/controlcenter/Settle;->to:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Ldev/flexy/controlcenter/Settle;->startMs:J

    const/4 v1, 0x2

    sput v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/Settle;->INSTANCE:Ldev/flexy/controlcenter/Settle;

    invoke-virtual {v1, v2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method static horizRight(Landroid/view/MotionEvent;)Z
    .registers 5

    sget-boolean v0, Ldev/flexy/controlcenter/Settle;->downOk:Z

    if-eqz v0, :cond_32

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_32

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sget v1, Ldev/flexy/controlcenter/Settle;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    sget v2, Ldev/flexy/controlcenter/Settle;->downY:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v2, v1

    if-lez v1, :cond_32

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_32

    const/high16 v1, 0x41a00000    # 20.0f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_32

    const/4 v0, 0x1

    return v0

    :cond_32
    const/4 v0, 0x0

    return v0
.end method

.method static note(Landroid/view/MotionEvent;)V
    .registers 3

    return-void

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_a

    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/Settle;->downOk:Z

    goto :goto_14

    :cond_a
    const/4 v1, 0x1

    if-eq v0, v1, :cond_10

    const/4 v1, 0x3

    if-ne v0, v1, :cond_20

    :cond_10
    const/4 v1, 0x0

    sput-boolean v1, Ldev/flexy/controlcenter/Settle;->downOk:Z

    return-void

    :goto_14
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/Settle;->downX:F

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/Settle;->downY:F

    :cond_20
    return-void
.end method

.method static start(F)V
    .registers 9

    return-void

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v2

    mul-float/2addr v2, p0

    div-float/2addr v2, v1

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v3

    add-float/2addr v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    cmpl-float v5, v2, v3

    if-lez v5, :cond_21

    const/high16 v4, 0x3f800000    # 1.0f

    :cond_21
    const/4 v5, 0x1

    sput-boolean v5, Ldev/flexy/controlcenter/Settle;->active:Z

    const/4 v5, -0x1

    sput v5, Ldev/flexy/controlcenter/Settle;->pendingState:I

    const/4 v5, 0x0

    sput-object v5, Ldev/flexy/controlcenter/Settle;->pendingView:Landroid/view/View;

    sput v0, Ldev/flexy/controlcenter/Settle;->from:F

    sput v4, Ldev/flexy/controlcenter/Settle;->to:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sput-wide v6, Ldev/flexy/controlcenter/Settle;->startMs:J

    const/4 v5, 0x2

    sput v5, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v5

    sget-object v6, Ldev/flexy/controlcenter/Settle;->INSTANCE:Ldev/flexy/controlcenter/Settle;

    invoke-virtual {v5, v6}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method static touch(Landroid/view/MotionEvent;)V
    .registers 5

    return-void

    :try_start_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1e

    sget-boolean v1, Ldev/flexy/controlcenter/Settle;->active:Z

    if-eqz v1, :cond_d

    invoke-static {}, Ldev/flexy/controlcenter/Settle;->finish()V

    :cond_d
    sget-object v1, Ldev/flexy/controlcenter/Settle;->tracker:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    :cond_14
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/Settle;->tracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    goto :goto_4d

    :cond_1e
    sget-object v1, Ldev/flexy/controlcenter/Settle;->tracker:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_4d

    invoke-virtual {v1, p0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2b

    const/4 v2, 0x3

    if-ne v0, v2, :cond_4d

    :cond_2b
    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/Settle;->tracker:Landroid/view/VelocityTracker;

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_4d

    sget-boolean v1, Ldev/flexy/controlcenter/Settle;->active:Z

    if-nez v1, :cond_4d

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_4d

    invoke-static {v2}, Ldev/flexy/controlcenter/Settle;->start(F)V
    :try_end_4d
    .catchall {:try_start_0 .. :try_end_4d} :catchall_4e

    :cond_4d
    :goto_4d
    return-void

    :catchall_4e
    move-exception v0

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 9

    sget-boolean v0, Ldev/flexy/controlcenter/Settle;->active:Z

    if-eqz v0, :cond_35

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/Settle;->startMs:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x438c0000    # 280.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float v2, v1, v0

    mul-float v3, v2, v2

    mul-float/2addr v3, v2

    sub-float v3, v1, v3

    sget v4, Ldev/flexy/controlcenter/Settle;->from:F

    sget v5, Ldev/flexy/controlcenter/Settle;->to:F

    sub-float/2addr v5, v4

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/ControlCenter;->drive(F)V

    cmpl-float v2, v1, v0

    if-lez v2, :cond_32

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void

    :cond_32
    invoke-static {}, Ldev/flexy/controlcenter/Settle;->finish()V

    :cond_35
    return-void
.end method
