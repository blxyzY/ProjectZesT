.class Ldev/colorcc/Hook$22;
.super Ldev/colorcc/MethodHook;
.source "Hook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Hook;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 745
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 5

    .line 752
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p0

    .line 753
    iget-object v0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "mFlingAnimator"

    invoke-static {v0, v1}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 755
    iget-object v1, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ldev/colorcc/Panel;->showing()Z

    move-result p0

    if-eqz p0, :cond_2

    instance-of p0, v0, Landroid/animation/Animator;

    if-eqz p0, :cond_2

    const-string p0, "running"

    .line 756
    invoke-virtual {p1, p0}, Ldev/colorcc/MethodHook$Param;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-ne v0, p0, :cond_0

    goto :goto_0

    .line 757
    :cond_0
    check-cast v0, Landroid/animation/Animator;

    .line 759
    const-string p0, "from"

    invoke-virtual {p1, p0}, Ldev/colorcc/MethodHook$Param;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x43480000    # 200.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-long p0, p0

    .line 761
    invoke-virtual {v0}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long v1, v1, v3

    if-lez v1, :cond_2

    invoke-virtual {v0}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v1

    cmp-long v1, v1, p0

    if-ltz v1, :cond_1

    goto :goto_0

    .line 764
    :cond_1
    invoke-virtual {v0, p0, p1}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    :cond_2
    :goto_0
    return-void
.end method

.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 1

    .line 747
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v0, "mFlingAnimator"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "running"

    invoke-virtual {p1, v0, p0}, Ldev/colorcc/MethodHook$Param;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    .line 748
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v0, "mExpandedFraction"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getFloatField(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const-string v0, "from"

    invoke-virtual {p1, v0, p0}, Ldev/colorcc/MethodHook$Param;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
