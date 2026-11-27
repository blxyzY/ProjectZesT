.class Ldev/colorcc/Hook$30;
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

    .line 948
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 4

    const-string p0, "light mode: Samsung\'s shade blur dimmed for the panel, "

    .line 964
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object v0

    .line 965
    sget-boolean v1, Ldev/colorcc/Hook;->oneUi8:Z

    if-eqz v1, :cond_1

    invoke-static {}, Ldev/colorcc/Hook;->access$3400()Z

    move-result v1

    if-nez v1, :cond_1

    sget-boolean v1, Ldev/colorcc/Glass;->dark:Z

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ldev/colorcc/Panel;->replacesStockGrid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 966
    :cond_0
    invoke-static {}, Ldev/colorcc/Hook;->access$2900()F

    move-result v0

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/high16 v1, 0x42cc0000    # 102.0f

    mul-float/2addr v0, v1

    sget v1, Ldev/colorcc/Hook;->blurArrived:F

    mul-float/2addr v0, v1

    sget v1, Ldev/colorcc/Hook;->peekClear:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x1

    .line 968
    :try_start_0
    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object p1

    const-string v2, "setBackgroundColor"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 969
    invoke-static {}, Ldev/colorcc/Hook;->access$3500()Z

    move-result p1

    if-nez p1, :cond_1

    if-eqz v0, :cond_1

    .line 970
    invoke-static {v1}, Ldev/colorcc/Hook;->access$3502(Z)Z

    .line 971
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 974
    invoke-static {v1}, Ldev/colorcc/Hook;->access$3402(Z)Z

    .line 975
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "light mode dim not set, the panel stays light there: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 2

    .line 950
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 951
    invoke-static {}, Ldev/colorcc/Hook;->access$3300()I

    move-result v1

    if-le p0, v1, :cond_0

    .line 952
    invoke-static {p0}, Ldev/colorcc/Hook;->access$3302(I)I

    return-void

    :cond_0
    if-nez p0, :cond_1

    .line 953
    invoke-static {}, Ldev/colorcc/Hook;->access$3300()I

    move-result p0

    if-lez p0, :cond_1

    .line 954
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    const-string p1, "shouldBlockWindowBlur"

    invoke-static {p0, p1}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "getValue"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 955
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "window blur peaked at "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ldev/colorcc/Hook;->access$3300()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", blocked "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 956
    invoke-static {v0}, Ldev/colorcc/Hook;->access$3302(I)I

    :cond_1
    return-void
.end method
