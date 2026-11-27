.class public final synthetic Ldev/colorcc/Panel$TorchBeam$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Motion$Listener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$TorchBeam;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$TorchBeam;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$TorchBeam$0;->f$0:Ldev/colorcc/Panel$TorchBeam;

    return-void
.end method


# virtual methods
.method public final onValue(FF)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$TorchBeam$0;->f$0:Ldev/colorcc/Panel$TorchBeam;

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$TorchBeam;->lambda$new$0$dev-colorcc-Panel$TorchBeam(FF)V

    return-void
.end method
