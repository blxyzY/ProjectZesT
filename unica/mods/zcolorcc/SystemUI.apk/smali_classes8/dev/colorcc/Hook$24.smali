.class Ldev/colorcc/Hook$24;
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

    .line 858
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 3

    .line 860
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    .line 861
    iget-object v0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    iget-object v0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    instance-of v0, v0, Ldev/colorcc/Glass;

    if-nez v0, :cond_1

    invoke-static {p0}, Ldev/colorcc/Hook;->access$2000(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 862
    :cond_0
    iget-object v0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    const-string v2, "colorccUnder"

    invoke-static {p0, v2, v0}, Ldev/colorcc/XpHelpers;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    const/4 p1, 0x0

    aput-object p1, p0, v1

    :cond_1
    :goto_0
    return-void
.end method
