.class public final synthetic Ldev/colorcc/Panel$Sheet$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/wifi/WifiManager;


# direct methods
.method public synthetic constructor <init>(Landroid/net/wifi/WifiManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$10;->f$0:Landroid/net/wifi/WifiManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$10;->f$0:Landroid/net/wifi/WifiManager;

    invoke-static {p0}, Ldev/colorcc/Panel$Sheet;->lambda$listWifi$38(Landroid/net/wifi/WifiManager;)V

    return-void
.end method
