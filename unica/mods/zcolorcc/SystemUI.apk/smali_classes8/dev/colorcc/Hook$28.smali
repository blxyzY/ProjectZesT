.class Ldev/colorcc/Hook$28;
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

    .line 919
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 1

    .line 921
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 922
    invoke-virtual {p0}, Ldev/colorcc/Panel;->replacesStockGrid()Z

    move-result p0

    if-eqz p0, :cond_1

    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    instance-of p0, p0, Ljava/lang/Float;

    if-nez p0, :cond_0

    goto :goto_0

    .line 923
    :cond_0
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-static {p0}, Ldev/colorcc/Hook;->access$2902(F)F

    .line 924
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    invoke-static {p0}, Ldev/colorcc/Hook;->access$3000(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
