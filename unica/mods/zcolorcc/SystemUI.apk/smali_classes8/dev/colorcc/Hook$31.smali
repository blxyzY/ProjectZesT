.class Ldev/colorcc/Hook$31;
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

    .line 985
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 3

    .line 987
    invoke-virtual {p1}, Ldev/colorcc/MethodHook$Param;->getResult()Ljava/lang/Object;

    move-result-object p0

    .line 988
    const-string v0, "first"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 989
    invoke-static {}, Ldev/colorcc/Hook;->access$3600()I

    move-result v1

    if-le v0, v1, :cond_0

    .line 990
    invoke-static {v0}, Ldev/colorcc/Hook;->access$3602(I)I

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    .line 991
    invoke-static {}, Ldev/colorcc/Hook;->access$3600()I

    move-result v1

    if-lez v1, :cond_1

    .line 992
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "depth blur peaked at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ldev/colorcc/Hook;->access$3600()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 993
    invoke-static {v1}, Ldev/colorcc/Hook;->access$3602(I)I

    .line 995
    :cond_1
    :goto_0
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object v1

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    .line 996
    invoke-virtual {v1}, Ldev/colorcc/Panel;->replacesStockGrid()Z

    move-result v2

    if-eqz v2, :cond_3

    iget v1, v1, Ldev/colorcc/Panel;->blur:I

    if-eqz v1, :cond_2

    goto :goto_1

    .line 997
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    int-to-float v0, v0

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "second"

    .line 998
    invoke-static {p0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 997
    invoke-static {v1, p0}, Ldev/colorcc/XpHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ldev/colorcc/MethodHook$Param;->setResult(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method
