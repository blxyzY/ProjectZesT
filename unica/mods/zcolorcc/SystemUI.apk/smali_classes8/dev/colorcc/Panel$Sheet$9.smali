.class public final synthetic Ldev/colorcc/Panel$Sheet$9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;

.field public final synthetic f$1:Landroid/net/wifi/WifiManager;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$9;->f$0:Ldev/colorcc/Panel$Sheet;

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet$9;->f$1:Landroid/net/wifi/WifiManager;

    iput-object p3, p0, Ldev/colorcc/Panel$Sheet$9;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ldev/colorcc/Panel$Sheet$9;->f$3:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$9;->f$0:Ldev/colorcc/Panel$Sheet;

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet$9;->f$1:Landroid/net/wifi/WifiManager;

    iget-object v2, p0, Ldev/colorcc/Panel$Sheet$9;->f$2:Ljava/lang/String;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$9;->f$3:Ljava/lang/Integer;

    invoke-virtual {v0, v1, v2, p0}, Ldev/colorcc/Panel$Sheet;->lambda$listWifi$37$dev-colorcc-Panel$Sheet(Landroid/net/wifi/WifiManager;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method
