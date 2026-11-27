.class final Ldev/colorcc/Motion;
.super Ljava/lang/Object;
.source "Motion.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/colorcc/Motion$Value;,
        Ldev/colorcc/Motion$Listener;
    }
.end annotation


# instance fields
.field private final active:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/colorcc/Motion$Value;",
            ">;"
        }
    .end annotation
.end field

.field private final choreographer:Landroid/view/Choreographer;

.field private final frame:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/colorcc/Motion$Value;",
            ">;"
        }
    .end annotation
.end field

.field private lastNanos:J

.field private final onFailure:Ljava/lang/Runnable;

.field private scheduled:Z


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Motion;->choreographer:Landroid/view/Choreographer;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Motion;->frame:Ljava/util/List;

    .line 81
    iput-object p1, p0, Ldev/colorcc/Motion;->onFailure:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Ldev/colorcc/Motion;Ldev/colorcc/Motion$Value;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Ldev/colorcc/Motion;->start(Ldev/colorcc/Motion$Value;)V

    return-void
.end method

.method static synthetic access$100(Ldev/colorcc/Motion;)Ljava/util/List;
    .locals 0

    .line 9
    iget-object p0, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    return-object p0
.end method

.method private start(Ldev/colorcc/Motion$Value;)V
    .locals 2

    .line 89
    invoke-static {p1}, Ldev/colorcc/Motion$Value;->access$200(Ldev/colorcc/Motion$Value;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 90
    invoke-static {p1, v1}, Ldev/colorcc/Motion$Value;->access$202(Ldev/colorcc/Motion$Value;Z)Z

    .line 91
    iget-object v0, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    :cond_0
    iget-boolean p1, p0, Ldev/colorcc/Motion;->scheduled:Z

    if-nez p1, :cond_1

    .line 94
    iput-boolean v1, p0, Ldev/colorcc/Motion;->scheduled:Z

    const-wide/16 v0, 0x0

    .line 95
    iput-wide v0, p0, Ldev/colorcc/Motion;->lastNanos:J

    .line 96
    iget-object p1, p0, Ldev/colorcc/Motion;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 4

    .line 117
    :try_start_0
    iget-wide v0, p0, Ldev/colorcc/Motion;->lastNanos:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const v0, 0x3c088889

    goto :goto_0

    :cond_0
    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    .line 118
    :goto_0
    iput-wide p1, p0, Ldev/colorcc/Motion;->lastNanos:J

    .line 119
    iget-object p1, p0, Ldev/colorcc/Motion;->frame:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 120
    iget-object p1, p0, Ldev/colorcc/Motion;->frame:Ljava/util/List;

    iget-object p2, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 121
    iget-object p1, p0, Ldev/colorcc/Motion;->frame:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/colorcc/Motion$Value;

    .line 122
    invoke-static {p2}, Ldev/colorcc/Motion$Value;->access$200(Ldev/colorcc/Motion$Value;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 123
    :cond_1
    invoke-static {p2}, Ldev/colorcc/Motion$Value;->access$300(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Logic$Spring;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldev/colorcc/Logic$Spring;->step(F)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    .line 124
    invoke-static {p2, v1}, Ldev/colorcc/Motion$Value;->access$202(Ldev/colorcc/Motion$Value;Z)Z

    .line 125
    iget-object v1, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 127
    :cond_2
    invoke-static {p2}, Ldev/colorcc/Motion$Value;->access$400(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Motion$Listener;

    move-result-object v1

    invoke-static {p2}, Ldev/colorcc/Motion$Value;->access$300(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Logic$Spring;

    move-result-object v2

    iget v2, v2, Ldev/colorcc/Logic$Spring;->value:F

    invoke-static {p2}, Ldev/colorcc/Motion$Value;->access$300(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Logic$Spring;

    move-result-object p2

    iget p2, p2, Ldev/colorcc/Logic$Spring;->velocity:F

    invoke-interface {v1, v2, p2}, Ldev/colorcc/Motion$Listener;->onValue(FF)V

    goto :goto_1

    .line 129
    :cond_3
    iget-object p1, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p2, p1, 0x1

    iput-boolean p2, p0, Ldev/colorcc/Motion;->scheduled:Z

    if-nez p1, :cond_4

    .line 130
    iget-object p1, p0, Ldev/colorcc/Motion;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    .line 132
    invoke-virtual {p0}, Ldev/colorcc/Motion;->stopAll()V

    .line 133
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "motion stopped: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 134
    iget-object p0, p0, Ldev/colorcc/Motion;->onFailure:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method settleAll()V
    .locals 2

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 110
    invoke-virtual {p0}, Ldev/colorcc/Motion;->stopAll()V

    .line 111
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/colorcc/Motion$Value;

    invoke-static {v0}, Ldev/colorcc/Motion$Value;->access$300(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Logic$Spring;

    move-result-object v1

    iget v1, v1, Ldev/colorcc/Logic$Spring;->target:F

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method stopAll()V
    .locals 3

    .line 101
    iget-object v0, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/colorcc/Motion$Value;

    invoke-static {v1, v2}, Ldev/colorcc/Motion$Value;->access$202(Ldev/colorcc/Motion$Value;Z)Z

    goto :goto_0

    .line 102
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Motion;->active:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 103
    iget-boolean v0, p0, Ldev/colorcc/Motion;->scheduled:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Motion;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 104
    :cond_1
    iput-boolean v2, p0, Ldev/colorcc/Motion;->scheduled:Z

    return-void
.end method

.method value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;
    .locals 1

    .line 85
    new-instance v0, Ldev/colorcc/Motion$Value;

    invoke-direct {v0, p0, p1, p2}, Ldev/colorcc/Motion$Value;-><init>(Ldev/colorcc/Motion;[FLdev/colorcc/Motion$Listener;)V

    return-object v0
.end method
