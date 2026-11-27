.class public final synthetic Ldev/colorcc/Panel$Sheet$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;

.field public final synthetic f$1:Landroid/net/wifi/WifiManager;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;Landroid/net/wifi/WifiManager;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$11;->f$0:Ldev/colorcc/Panel$Sheet;

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet$11;->f$1:Landroid/net/wifi/WifiManager;

    iput-object p3, p0, Ldev/colorcc/Panel$Sheet$11;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$11;->f$0:Ldev/colorcc/Panel$Sheet;

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet$11;->f$1:Landroid/net/wifi/WifiManager;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$11;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel$Sheet;->lambda$listWifi$39$dev-colorcc-Panel$Sheet(Landroid/net/wifi/WifiManager;Ljava/lang/String;)V

    return-void
.end method
