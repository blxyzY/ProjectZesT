.class Ldev/colorcc/Hook$27;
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

    .line 901
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 1

    .line 903
    new-instance p0, Ljava/lang/ref/WeakReference;

    iget-object v0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p0}, Ldev/colorcc/Hook;->access$2802(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 904
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    invoke-static {p0}, Ldev/colorcc/Hook;->access$2700(Ljava/lang/Object;)V

    return-void
.end method
