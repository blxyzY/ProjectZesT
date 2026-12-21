.class Ldev/flexy/controlcenter/ZestCcExtras$1;
.super Ljava/lang/Object;
.source "ZestCcExtras.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ZestCcExtras;->animateStackState(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$notifCenter:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 357
    iput-object p1, p0, Ldev/flexy/controlcenter/ZestCcExtras$1;->val$notifCenter:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 360
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p1}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfputsStackProgress(F)V

    .line 361
    iget-object p1, p0, Ldev/flexy/controlcenter/ZestCcExtras$1;->val$notifCenter:Landroid/view/View;

    invoke-static {p1}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$smtriggerRelayout(Landroid/view/View;)V

    .line 362
    return-void
.end method
