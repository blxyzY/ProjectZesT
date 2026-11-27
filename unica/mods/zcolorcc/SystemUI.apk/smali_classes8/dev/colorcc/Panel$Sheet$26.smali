.class public final synthetic Ldev/colorcc/Panel$Sheet$26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;

.field public final synthetic f$1:Landroid/bluetooth/BluetoothDevice;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;Landroid/bluetooth/BluetoothDevice;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$26;->f$0:Ldev/colorcc/Panel$Sheet;

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet$26;->f$1:Landroid/bluetooth/BluetoothDevice;

    iput-boolean p3, p0, Ldev/colorcc/Panel$Sheet$26;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$26;->f$0:Ldev/colorcc/Panel$Sheet;

    iget-object v1, p0, Ldev/colorcc/Panel$Sheet$26;->f$1:Landroid/bluetooth/BluetoothDevice;

    iget-boolean p0, p0, Ldev/colorcc/Panel$Sheet$26;->f$2:Z

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel$Sheet;->lambda$listBluetooth$35$dev-colorcc-Panel$Sheet(Landroid/bluetooth/BluetoothDevice;Z)V

    return-void
.end method
