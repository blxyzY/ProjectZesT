.class Ldev/colorcc/Hook$19;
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

    .line 662
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 4

    .line 682
    invoke-static {}, Ldev/colorcc/Hook;->access$1000()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "shade blur made in "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {}, Ldev/colorcc/Hook;->access$1400()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms on "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 683
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ", skipped"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 682
    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 684
    :cond_1
    invoke-static {}, Ldev/colorcc/Hook;->access$1000()Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    sget p0, Ldev/colorcc/Hook;->themeLogs:I

    if-lez p0, :cond_2

    .line 685
    sget p0, Ldev/colorcc/Hook;->themeLogs:I

    sub-int/2addr p0, v0

    sput p0, Ldev/colorcc/Hook;->themeLogs:I

    .line 686
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "after light or dark switched, Samsung\'s picture: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/colorcc/Hook;->describe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_2
    const/4 p0, 0x0

    .line 688
    invoke-static {p0}, Ldev/colorcc/Hook;->access$1002(Z)Z

    .line 689
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 690
    invoke-virtual {v1}, Ldev/colorcc/Panel;->replacesStockGrid()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_7

    iget-object v2, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object v2, v2, p0

    .line 691
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "QUICK_PANEL"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_2

    .line 694
    :cond_3
    invoke-virtual {v1}, Ldev/colorcc/Panel;->locked()Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Ldev/colorcc/Glass;->SHADE_COLOURS:Landroid/graphics/ColorFilter;

    goto :goto_1

    .line 695
    :cond_4
    invoke-static {}, Ldev/colorcc/Hook;->samsungLive()Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    goto :goto_1

    :cond_5
    invoke-virtual {v1}, Ldev/colorcc/Panel;->windowBlurUsable()Z

    move-result v2

    if-eqz v2, :cond_6

    sget-object v2, Ldev/colorcc/Glass;->LIVE_COLOURS:Landroid/graphics/ColorFilter;

    goto :goto_1

    :cond_6
    sget-object v2, Ldev/colorcc/Glass;->SHADE_COLOURS:Landroid/graphics/ColorFilter;

    .line 696
    :goto_1
    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 697
    iget-object v2, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v2}, Ldev/colorcc/Hook;->access$1502(Ljava/lang/Object;)Ljava/lang/Object;

    .line 698
    iget-object v2, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object p0, v2, p0

    invoke-static {p0}, Ldev/colorcc/Hook;->access$1602(Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-static {p0}, Ldev/colorcc/Hook;->access$1702(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 700
    invoke-static {v0}, Ldev/colorcc/Hook;->access$1802(Z)Z

    .line 702
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Ldev/colorcc/Hook$19$0;

    invoke-direct {p0, v1}, Ldev/colorcc/Hook$19$0;-><init>(Ldev/colorcc/Panel;)V

    invoke-virtual {v1, p0}, Ldev/colorcc/Panel;->post(Ljava/lang/Runnable;)Z

    .line 703
    invoke-static {}, Ldev/colorcc/Hook;->access$1900()Z

    move-result p0

    if-nez p0, :cond_7

    .line 704
    invoke-static {v0}, Ldev/colorcc/Hook;->access$1902(Z)Z

    .line 705
    const-string p0, "shade blur coloured"

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_7
    :goto_2
    return-void
.end method

.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 2

    .line 664
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "QUICK_PANEL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ldev/colorcc/Hook;->access$1002(Z)Z

    .line 665
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldev/colorcc/Hook;->access$1402(J)J

    .line 666
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p0

    .line 668
    invoke-static {}, Ldev/colorcc/Hook;->access$1000()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Ldev/colorcc/Hook;->stillAsked:Z

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ldev/colorcc/Panel;->locked()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 669
    sput-boolean v0, Ldev/colorcc/Hook;->stillAsked:Z

    .line 670
    sget-boolean v0, Ldev/colorcc/Hook;->oneUi8:Z

    if-eqz v0, :cond_0

    const-string v0, "One UI 8 asked for a still picture: its window blur is not live here"

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 675
    :cond_0
    invoke-static {}, Ldev/colorcc/Hook;->access$1000()Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ldev/colorcc/Panel;->liveBackground()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ldev/colorcc/Hook;->samsungLive()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ldev/colorcc/Panel;->locked()Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    const/4 p0, 0x0

    .line 676
    invoke-virtual {p1, p0}, Ldev/colorcc/MethodHook$Param;->setResult(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method
