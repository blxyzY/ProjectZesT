.class Ldev/colorcc/Panel$1;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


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

    .line 281
    iput-object p1, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDisplayChanged$0$dev-colorcc-Panel$1(I)V
    .locals 2

    .line 290
    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$500(Ldev/colorcc/Panel;)Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "getBrightness"

    invoke-static {v0, v1, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$600(Ldev/colorcc/Panel;)F

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$700(Ldev/colorcc/Panel;)F

    move-result v1

    invoke-static {p1, v0, v1}, Ldev/colorcc/Logic;->toSlider(FFF)F

    move-result p1

    .line 291
    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldev/colorcc/Slider;->setValue(F)V

    .line 292
    iget-object p0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$200(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Sheet;

    move-result-object p0

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Sheet;->showBrightness(F)V

    return-void
.end method

.method public onDisplayAdded(I)V
    .locals 0

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 2

    if-nez p1, :cond_1

    .line 288
    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$000(Ldev/colorcc/Panel;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$100(Ldev/colorcc/Panel;)Ldev/colorcc/Slider;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Slider;->isPressed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$200(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Sheet;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Panel$Sheet;->access$300(Ldev/colorcc/Panel$Sheet;)Ldev/colorcc/Slider;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Slider;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 289
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$1;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$1$0;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$1$0;-><init>(Ldev/colorcc/Panel$1;I)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    return-void
.end method
