.class Ldev/colorcc/Panel$7;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel;->watchVpn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1300
    iput-object p1, p0, Ldev/colorcc/Panel$7;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$onCapabilitiesChanged$1(Ldev/colorcc/Panel;)V
    .locals 0

    .line 1303
    invoke-static {p0}, Ldev/colorcc/Panel;->access$3900(Ldev/colorcc/Panel;)V

    return-void
.end method

.method static synthetic lambda$onLost$2(Ldev/colorcc/Panel;)V
    .locals 0

    .line 1308
    invoke-static {p0}, Ldev/colorcc/Panel;->access$3900(Ldev/colorcc/Panel;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCapabilitiesChanged$0$dev-colorcc-Panel$7(Landroid/net/NetworkCapabilities;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1302
    iget-object p0, p0, Ldev/colorcc/Panel$7;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$4000(Ldev/colorcc/Panel;Landroid/net/NetworkCapabilities;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 2

    .line 1302
    iget-object v0, p0, Ldev/colorcc/Panel$7;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$3800(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ldev/colorcc/Panel$7$0;

    invoke-direct {v1, p0, p2}, Ldev/colorcc/Panel$7$0;-><init>(Ldev/colorcc/Panel$7;Landroid/net/NetworkCapabilities;)V

    invoke-static {v1}, Ldev/colorcc/Panel;->access$3700(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1303
    iget-object p0, p0, Ldev/colorcc/Panel$7;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$7$1;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$7$1;-><init>(Ldev/colorcc/Panel;)V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 1

    .line 1307
    iget-object v0, p0, Ldev/colorcc/Panel$7;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$3800(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1308
    iget-object p0, p0, Ldev/colorcc/Panel$7;->this$0:Ldev/colorcc/Panel;

    new-instance p1, Ldev/colorcc/Panel$7$2;

    invoke-direct {p1, p0}, Ldev/colorcc/Panel$7$2;-><init>(Ldev/colorcc/Panel;)V

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method
