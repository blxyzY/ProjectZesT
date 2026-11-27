.class final Ldev/colorcc/Panel$Rewind;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Rewind"
.end annotation


# instance fields
.field private final out:Ldev/colorcc/Motion$Listener;

.field private reach:F

.field private run:Landroid/animation/ValueAnimator;

.field private final show:Ldev/colorcc/Motion$Value;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Ldev/colorcc/Motion$Value;Ldev/colorcc/Motion$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 4993
    iput-object p1, p0, Ldev/colorcc/Panel$Rewind;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 4991
    iput p1, p0, Ldev/colorcc/Panel$Rewind;->reach:F

    .line 4994
    iput-object p2, p0, Ldev/colorcc/Panel$Rewind;->show:Ldev/colorcc/Motion$Value;

    .line 4995
    iput-object p3, p0, Ldev/colorcc/Panel$Rewind;->out:Ldev/colorcc/Motion$Listener;

    return-void
.end method


# virtual methods
.method synthetic lambda$onAnimationUpdate$0$dev-colorcc-Panel$Rewind(FF)V
    .locals 2

    .line 5019
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind;->out:Ldev/colorcc/Motion$Listener;

    iget p0, p0, Ldev/colorcc/Panel$Rewind;->reach:F

    neg-float p0, p0

    sget-object v1, Ldev/colorcc/Logic$Spring;->MENU:[F

    invoke-static {v1, p2}, Ldev/colorcc/Logic;->springSpeed([FF)F

    move-result p2

    mul-float/2addr p0, p2

    invoke-interface {v0, p1, p0}, Ldev/colorcc/Motion$Listener;->onValue(FF)V

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 5016
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 5017
    iget v0, p0, Ldev/colorcc/Panel$Rewind;->reach:F

    sget-object v1, Ldev/colorcc/Logic$Spring;->MENU:[F

    invoke-static {v1, p1}, Ldev/colorcc/Logic;->springAt([FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 5018
    iget-object v1, p0, Ldev/colorcc/Panel$Rewind;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1, v0}, Ldev/colorcc/Motion$Value;->track(F)V

    .line 5019
    iget-object v1, p0, Ldev/colorcc/Panel$Rewind;->this$0:Ldev/colorcc/Panel;

    new-instance v2, Ldev/colorcc/Panel$Rewind$0;

    invoke-direct {v2, p0, v0, p1}, Ldev/colorcc/Panel$Rewind$0;-><init>(Ldev/colorcc/Panel$Rewind;FF)V

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method start()V
    .locals 8

    .line 4999
    invoke-virtual {p0}, Ldev/colorcc/Panel$Rewind;->stop()V

    .line 5000
    sget-object v0, Ldev/colorcc/Logic$Spring;->MENU:[F

    .line 5001
    iget-object v1, p0, Ldev/colorcc/Panel$Rewind;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v1}, Ldev/colorcc/Motion$Value;->value()F

    move-result v1

    invoke-static {v0}, Ldev/colorcc/Logic;->springPeak([F)F

    move-result v2

    invoke-static {v0, v2}, Ldev/colorcc/Logic;->springAt([FF)F

    move-result v3

    .line 5002
    iget-object v4, p0, Ldev/colorcc/Panel$Rewind;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v4}, Ldev/colorcc/Motion$Value;->running()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v4, :cond_0

    iget-object v4, p0, Ldev/colorcc/Panel$Rewind;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v4}, Ldev/colorcc/Motion$Value;->velocity()F

    move-result v4

    cmpl-float v4, v4, v6

    if-lez v4, :cond_0

    cmpg-float v4, v1, v3

    if-gez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v7

    :goto_0
    if-eqz v4, :cond_1

    .line 5003
    invoke-static {v0, v1}, Ldev/colorcc/Logic;->springTimeOf([FF)F

    move-result v2

    :cond_1
    if-eqz v4, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    div-float v0, v1, v3

    .line 5004
    :goto_1
    iput v0, p0, Ldev/colorcc/Panel$Rewind;->reach:F

    .line 5005
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind;->show:Ldev/colorcc/Motion$Value;

    invoke-virtual {v0, v1}, Ldev/colorcc/Motion$Value;->snap(F)V

    const/4 v0, 0x2

    .line 5006
    new-array v0, v0, [F

    aput v2, v0, v7

    aput v6, v0, v5

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v1

    const v1, 0x3fb33333    # 1.4f

    div-float/2addr v2, v1

    .line 5009
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 5010
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 5011
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 5012
    iget-object p0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method stop()V
    .locals 1

    .line 5023
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    return-void

    .line 5024
    :cond_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 5025
    iget-object v0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 5026
    iput-object v0, p0, Ldev/colorcc/Panel$Rewind;->run:Landroid/animation/ValueAnimator;

    return-void
.end method
