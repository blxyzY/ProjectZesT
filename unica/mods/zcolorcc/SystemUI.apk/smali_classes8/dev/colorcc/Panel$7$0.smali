.class public final synthetic Ldev/colorcc/Panel$7$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$7;

.field public final synthetic f$1:Landroid/net/NetworkCapabilities;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$7;Landroid/net/NetworkCapabilities;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$7$0;->f$0:Ldev/colorcc/Panel$7;

    iput-object p2, p0, Ldev/colorcc/Panel$7$0;->f$1:Landroid/net/NetworkCapabilities;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$7$0;->f$0:Ldev/colorcc/Panel$7;

    iget-object p0, p0, Ldev/colorcc/Panel$7$0;->f$1:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$7;->lambda$onCapabilitiesChanged$0$dev-colorcc-Panel$7(Landroid/net/NetworkCapabilities;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
