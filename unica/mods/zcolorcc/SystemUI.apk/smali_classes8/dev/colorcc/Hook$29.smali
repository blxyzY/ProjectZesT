.class Ldev/colorcc/Hook$29;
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

    .line 933
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 2

    .line 935
    invoke-static {}, Ldev/colorcc/Hook;->access$3100()Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    move p0, v0

    .line 936
    :goto_0
    iget-object v1, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v1}, Ldev/colorcc/Hook;->access$3102(Ljava/lang/Object;)Ljava/lang/Object;

    .line 937
    iget-object p1, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object p1, p1, v0

    invoke-static {p1}, Ldev/colorcc/Hook;->access$3202(Ljava/lang/Object;)Ljava/lang/Object;

    .line 938
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object p1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 939
    invoke-virtual {p1}, Ldev/colorcc/Panel;->rememberSamsungLive()V

    :cond_1
    return-void
.end method
