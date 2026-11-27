.class Ldev/colorcc/Hook$18;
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

    .line 636
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 5

    .line 638
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p0

    .line 639
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ldev/colorcc/Hook;->access$902(F)F

    :cond_0
    if-eqz p0, :cond_5

    .line 641
    invoke-virtual {p0}, Ldev/colorcc/Panel;->replacesStockGrid()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto/16 :goto_3

    .line 644
    :cond_1
    invoke-static {}, Ldev/colorcc/Hook;->access$1000()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_3

    invoke-static {}, Ldev/colorcc/Hook;->access$1100()[F

    move-result-object v0

    iget v3, p0, Ldev/colorcc/Panel;->blur:I

    iget v4, p0, Ldev/colorcc/Panel;->blurCustom:F

    invoke-static {v0, v3, v4}, Ldev/colorcc/Logic;->level([FIF)F

    move-result v0

    invoke-virtual {p0}, Ldev/colorcc/Panel;->locked()Z

    move-result p0

    if-eqz p0, :cond_2

    move p0, v1

    goto :goto_0

    :cond_2
    const/high16 p0, 0x40200000    # 2.5f

    :goto_0
    mul-float/2addr v0, p0

    goto :goto_1

    .line 645
    :cond_3
    invoke-static {}, Ldev/colorcc/Hook;->access$1200()[F

    move-result-object v0

    iget v3, p0, Ldev/colorcc/Panel;->blur:I

    iget p0, p0, Ldev/colorcc/Panel;->blurCustom:F

    invoke-static {v0, v3, p0}, Ldev/colorcc/Logic;->level([FIF)F

    move-result p0

    sget v0, Ldev/colorcc/Hook;->peekClear:F

    mul-float/2addr p0, v0

    sget v0, Ldev/colorcc/Hook;->blurArrived:F

    mul-float/2addr v0, p0

    .line 646
    :goto_1
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v3, "radius"

    invoke-static {p0, v3}, Ldev/colorcc/XpHelpers;->getFloatField(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0

    .line 647
    iget-object v4, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    mul-float/2addr v0, p0

    invoke-static {v4, v3, v0}, Ldev/colorcc/XpHelpers;->setFloatField(Ljava/lang/Object;Ljava/lang/String;F)V

    .line 648
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ldev/colorcc/Hook;->access$1000()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "captured "

    goto :goto_2

    :cond_4
    const-string v4, "window "

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " made "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 649
    iget-object p1, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object p1, p1, v2

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_5

    invoke-static {}, Ldev/colorcc/Hook;->access$1300()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 650
    invoke-static {p0}, Ldev/colorcc/Hook;->access$1302(Ljava/lang/String;)Ljava/lang/String;

    .line 651
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "shade blur "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_5
    :goto_3
    return-void
.end method
