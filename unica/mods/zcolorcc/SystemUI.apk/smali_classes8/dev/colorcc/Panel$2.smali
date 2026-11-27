.class Ldev/colorcc/Panel$2;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 450
    iput-object p1, p0, Ldev/colorcc/Panel$2;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onSensorChanged$0$dev-colorcc-Panel$2(Landroid/hardware/SensorEvent;)V
    .locals 0

    .line 451
    iget-object p0, p0, Ldev/colorcc/Panel$2;->this$0:Ldev/colorcc/Panel;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$800(Ldev/colorcc/Panel;[F)V

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 2

    .line 451
    iget-object v0, p0, Ldev/colorcc/Panel$2;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$2$0;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$2$0;-><init>(Ldev/colorcc/Panel$2;Landroid/hardware/SensorEvent;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method
