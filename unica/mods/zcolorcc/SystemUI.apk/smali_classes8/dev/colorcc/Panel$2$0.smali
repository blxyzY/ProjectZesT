.class public final synthetic Ldev/colorcc/Panel$2$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$2;

.field public final synthetic f$1:Landroid/hardware/SensorEvent;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$2;Landroid/hardware/SensorEvent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$2$0;->f$0:Ldev/colorcc/Panel$2;

    iput-object p2, p0, Ldev/colorcc/Panel$2$0;->f$1:Landroid/hardware/SensorEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$2$0;->f$0:Ldev/colorcc/Panel$2;

    iget-object p0, p0, Ldev/colorcc/Panel$2$0;->f$1:Landroid/hardware/SensorEvent;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$2;->lambda$onSensorChanged$0$dev-colorcc-Panel$2(Landroid/hardware/SensorEvent;)V

    return-void
.end method
