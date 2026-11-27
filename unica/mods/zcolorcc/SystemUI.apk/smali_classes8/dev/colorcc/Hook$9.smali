.class Ldev/colorcc/Hook$9;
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

    .line 504
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 0

    .line 506
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    const-string p1, "fraction"

    invoke-static {p0, p1}, Ldev/colorcc/XpHelpers;->getFloatField(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ldev/colorcc/Hook;->access$702(F)F

    .line 507
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 508
    invoke-static {}, Ldev/colorcc/Hook;->access$700()F

    move-result p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel;->onShadeExpansion(F)V

    :cond_0
    return-void
.end method
