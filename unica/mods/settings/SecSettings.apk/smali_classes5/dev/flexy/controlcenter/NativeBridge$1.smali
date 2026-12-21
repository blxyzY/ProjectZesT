.class Ldev/flexy/controlcenter/NativeBridge$1;
.super Landroid/database/ContentObserver;
.source "NativeBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NativeBridge;->onInstall(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 0

    .line 113
    invoke-static {}, Ldev/flexy/controlcenter/NativeBridge;->syncSplitState()V

    .line 114
    return-void
.end method
