.class final Ldev/flexy/pixelstatusicons/NativeIconsBridge$1;
.super Landroid/database/ContentObserver;

# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

# virtual methods
.method public final onChange(Z)V
    .locals 1
    invoke-static {}, Ldev/flexy/pixelstatusicons/NativeIconsBridge;->refreshState()V
    invoke-static {}, Landroid/os/Process;->myPid()I
    move-result v0
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    return-void
.end method
