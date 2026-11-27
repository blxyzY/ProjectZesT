.class public final synthetic Ldev/colorcc/Panel$Sheet$25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$25;->f$0:Ldev/colorcc/Panel$Sheet;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$25;->f$0:Ldev/colorcc/Panel$Sheet;

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    check-cast p2, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->lambda$listBluetooth$34$dev-colorcc-Panel$Sheet(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothDevice;)I

    move-result p0

    return p0
.end method
