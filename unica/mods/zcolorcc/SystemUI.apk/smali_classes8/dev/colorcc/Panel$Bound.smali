.class final Ldev/colorcc/Panel$Bound;
.super Ljava/lang/Object;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bound"
.end annotation


# instance fields
.field final apply:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final callback:Ljava/lang/Object;

.field held:Ljava/lang/Object;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field final tile:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 5063
    iput-object p1, p0, Ldev/colorcc/Panel$Bound;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5064
    iput-object p2, p0, Ldev/colorcc/Panel$Bound;->tile:Ljava/lang/Object;

    .line 5065
    iput-object p3, p0, Ldev/colorcc/Panel$Bound;->apply:Ljava/util/function/Consumer;

    .line 5066
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 5067
    const-string v0, "com.android.systemui.plugins.qs.QSTile$Callback"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x1

    .line 5068
    new-array v2, v2, [Ljava/lang/Class;

    aput-object v0, v2, v1

    new-instance v0, Ldev/colorcc/Panel$Bound$0;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Bound$0;-><init>(Ldev/colorcc/Panel$Bound;)V

    invoke-static {p1, v2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Bound;->callback:Ljava/lang/Object;

    .line 5080
    const-string p0, "addCallback"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 5081
    const-string p0, "getState"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {p2, p0, p1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 5082
    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method deliver(Ljava/lang/Object;)V
    .locals 1

    .line 5095
    iget-object v0, p0, Ldev/colorcc/Panel$Bound;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$000(Ldev/colorcc/Panel;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldev/colorcc/Panel$Bound;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$8600(Ldev/colorcc/Panel;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 5100
    iput-object v0, p0, Ldev/colorcc/Panel$Bound;->held:Ljava/lang/Object;

    .line 5101
    iget-object p0, p0, Ldev/colorcc/Panel$Bound;->apply:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 5096
    :cond_1
    :goto_0
    iput-object p1, p0, Ldev/colorcc/Panel$Bound;->held:Ljava/lang/Object;

    .line 5097
    iget-object p0, p0, Ldev/colorcc/Panel$Bound;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$8708(Ldev/colorcc/Panel;)I

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Bound([Ljava/lang/Object;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 5075
    aget-object p1, p1, v0

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Bound;->deliver(Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$new$1$dev-colorcc-Panel$Bound([Ljava/lang/Object;)V
    .locals 2

    .line 5075
    iget-object v0, p0, Ldev/colorcc/Panel$Bound;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Bound$2;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$Bound$2;-><init>(Ldev/colorcc/Panel$Bound;[Ljava/lang/Object;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$2$dev-colorcc-Panel$Bound(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 5069
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "hashCode"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_1
    const-string v0, "equals"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_2
    const-string v0, "onStateChanged"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    move v3, v1

    goto :goto_0

    :sswitch_3
    const-string v0, "toString"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    move v3, v2

    :goto_0
    const/4 p2, 0x0

    packed-switch v3, :pswitch_data_0

    return-object p2

    .line 5070
    :pswitch_0
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5071
    :pswitch_1
    aget-object p0, p3, v2

    if-ne p1, p0, :cond_4

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 5075
    :pswitch_2
    iget-object p1, p0, Ldev/colorcc/Panel$Bound;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$7200(Ldev/colorcc/Panel;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Ldev/colorcc/Panel$Bound$1;

    invoke-direct {v0, p0, p3}, Ldev/colorcc/Panel$Bound$1;-><init>(Ldev/colorcc/Panel$Bound;[Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object p2

    .line 5072
    :pswitch_3
    const-string p0, "ColorCC.Callback"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x69e9ad94 -> :sswitch_3
        -0x545e539e -> :sswitch_2
        -0x4d378041 -> :sswitch_1
        0x8cdac1b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method release()V
    .locals 2

    .line 5105
    iget-object v0, p0, Ldev/colorcc/Panel$Bound;->held:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 5106
    iput-object v1, p0, Ldev/colorcc/Panel$Bound;->held:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 5107
    iget-object p0, p0, Ldev/colorcc/Panel$Bound;->apply:Ljava/util/function/Consumer;

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
