.class final Ldev/colorcc/Motion$Value;
.super Ljava/lang/Object;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Value"
.end annotation


# instance fields
.field private final listener:Ldev/colorcc/Motion$Listener;

.field private running:Z

.field private final spring:Ldev/colorcc/Logic$Spring;

.field final synthetic this$0:Ldev/colorcc/Motion;


# direct methods
.method constructor <init>(Ldev/colorcc/Motion;[FLdev/colorcc/Motion$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 19
    iput-object p1, p0, Ldev/colorcc/Motion$Value;->this$0:Ldev/colorcc/Motion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance p1, Ldev/colorcc/Logic$Spring;

    invoke-direct {p1, p2}, Ldev/colorcc/Logic$Spring;-><init>([F)V

    iput-object p1, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    .line 21
    iput-object p3, p0, Ldev/colorcc/Motion$Value;->listener:Ldev/colorcc/Motion$Listener;

    return-void
.end method

.method static synthetic access$200(Ldev/colorcc/Motion$Value;)Z
    .locals 0

    .line 14
    iget-boolean p0, p0, Ldev/colorcc/Motion$Value;->running:Z

    return p0
.end method

.method static synthetic access$202(Ldev/colorcc/Motion$Value;Z)Z
    .locals 0

    .line 14
    iput-boolean p1, p0, Ldev/colorcc/Motion$Value;->running:Z

    return p1
.end method

.method static synthetic access$300(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Logic$Spring;
    .locals 0

    .line 14
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    return-object p0
.end method

.method static synthetic access$400(Ldev/colorcc/Motion$Value;)Ldev/colorcc/Motion$Listener;
    .locals 0

    .line 14
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->listener:Ldev/colorcc/Motion$Listener;

    return-object p0
.end method


# virtual methods
.method kick(F)V
    .locals 2

    .line 53
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v1, v0, Ldev/colorcc/Logic$Spring;->velocity:F

    add-float/2addr v1, p1

    iput v1, v0, Ldev/colorcc/Logic$Spring;->velocity:F

    .line 54
    iget-object p1, p0, Ldev/colorcc/Motion$Value;->this$0:Ldev/colorcc/Motion;

    invoke-static {p1, p0}, Ldev/colorcc/Motion;->access$000(Ldev/colorcc/Motion;Ldev/colorcc/Motion$Value;)V

    return-void
.end method

.method running()Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Ldev/colorcc/Motion$Value;->running:Z

    return p0
.end method

.method shift(F)V
    .locals 2

    .line 67
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v1, v0, Ldev/colorcc/Logic$Spring;->value:F

    add-float/2addr v1, p1

    iput v1, v0, Ldev/colorcc/Logic$Spring;->value:F

    .line 68
    iget-object p1, p0, Ldev/colorcc/Motion$Value;->listener:Ldev/colorcc/Motion$Listener;

    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v0, v0, Ldev/colorcc/Logic$Spring;->value:F

    iget-object v1, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v1, v1, Ldev/colorcc/Logic$Spring;->velocity:F

    invoke-interface {p1, v0, v1}, Ldev/colorcc/Motion$Listener;->onValue(FF)V

    .line 69
    iget-object p1, p0, Ldev/colorcc/Motion$Value;->this$0:Ldev/colorcc/Motion;

    invoke-static {p1, p0}, Ldev/colorcc/Motion;->access$000(Ldev/colorcc/Motion;Ldev/colorcc/Motion$Value;)V

    return-void
.end method

.method snap(F)V
    .locals 2

    .line 42
    iget-boolean v0, p0, Ldev/colorcc/Motion$Value;->running:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v0, v0, Ldev/colorcc/Logic$Spring;->value:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v0, v0, Ldev/colorcc/Logic$Spring;->target:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iput p1, v0, Ldev/colorcc/Logic$Spring;->target:F

    .line 44
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iput p1, v0, Ldev/colorcc/Logic$Spring;->value:F

    .line 45
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    const/4 v1, 0x0

    iput v1, v0, Ldev/colorcc/Logic$Spring;->velocity:F

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Ldev/colorcc/Motion$Value;->running:Z

    .line 47
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->this$0:Ldev/colorcc/Motion;

    invoke-static {v0}, Ldev/colorcc/Motion;->access$100(Ldev/colorcc/Motion;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 48
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->listener:Ldev/colorcc/Motion$Listener;

    invoke-interface {p0, p1, v1}, Ldev/colorcc/Motion$Listener;->onValue(FF)V

    return-void
.end method

.method to(F)V
    .locals 1

    .line 35
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget v0, v0, Ldev/colorcc/Logic$Spring;->target:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    return-void

    .line 36
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iput p1, v0, Ldev/colorcc/Logic$Spring;->target:F

    .line 37
    iget-object p1, p0, Ldev/colorcc/Motion$Value;->this$0:Ldev/colorcc/Motion;

    invoke-static {p1, p0}, Ldev/colorcc/Motion;->access$000(Ldev/colorcc/Motion;Ldev/colorcc/Motion$Value;)V

    return-void
.end method

.method track(F)V
    .locals 1

    .line 59
    iget-boolean v0, p0, Ldev/colorcc/Motion$Value;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iput p1, v0, Ldev/colorcc/Logic$Spring;->value:F

    .line 61
    iget-object v0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iput p1, v0, Ldev/colorcc/Logic$Spring;->target:F

    .line 62
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    const/4 p1, 0x0

    iput p1, p0, Ldev/colorcc/Logic$Spring;->velocity:F

    return-void
.end method

.method tune([F)V
    .locals 0

    .line 31
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    invoke-virtual {p0, p1}, Ldev/colorcc/Logic$Spring;->tune([F)V

    return-void
.end method

.method value()F
    .locals 0

    .line 24
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget p0, p0, Ldev/colorcc/Logic$Spring;->value:F

    return p0
.end method

.method velocity()F
    .locals 0

    .line 25
    iget-object p0, p0, Ldev/colorcc/Motion$Value;->spring:Ldev/colorcc/Logic$Spring;

    iget p0, p0, Ldev/colorcc/Logic$Spring;->velocity:F

    return p0
.end method
