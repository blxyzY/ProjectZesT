.class Ldev/colorcc/Hook$7;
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

    .line 468
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 6

    .line 470
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 471
    invoke-virtual {p0}, Ldev/colorcc/Panel;->replacesStockGrid()Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_2

    .line 473
    :cond_0
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v0, "direction"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 474
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LEFT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RIGHT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_2

    .line 475
    :cond_1
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    iget-object v1, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 476
    iget-object v3, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v4, "maxDragWidth"

    invoke-static {v3, v4}, Ldev/colorcc/XpHelpers;->getFloatField(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 477
    iget-object v4, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string v5, "flingAnimationUtils"

    invoke-static {v4, v5}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "mMinVelocityPxPerSecond"

    invoke-static {v4, v5}, Ldev/colorcc/XpHelpers;->getFloatField(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v4

    .line 479
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v4, v5, v4

    if-gez v4, :cond_2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v3

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    const/4 v4, 0x0

    cmpl-float v4, v1, v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    move v2, v0

    .line 480
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "swipe let go: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " px at "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " px/s"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_3

    .line 481
    const-string p0, ", slow past half way: changes page"

    goto :goto_1

    :cond_3
    const-string p0, ""

    :goto_1
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 480
    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    if-eqz v2, :cond_4

    .line 483
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->copySign(FF)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, p0, v0

    :cond_4
    :goto_2
    return-void
.end method
