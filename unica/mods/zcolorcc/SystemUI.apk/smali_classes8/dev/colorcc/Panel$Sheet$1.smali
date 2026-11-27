.class Ldev/colorcc/Panel$Sheet$1;
.super Landroid/content/BroadcastReceiver;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel$Sheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Sheet;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Sheet;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3441
    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$1;->this$1:Ldev/colorcc/Panel$Sheet;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    .line 3442
    invoke-static {p0}, Ldev/colorcc/Panel$Sheet;->access$5600(Ldev/colorcc/Panel$Sheet;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 3442
    iget-object p1, p0, Ldev/colorcc/Panel$Sheet$1;->this$1:Ldev/colorcc/Panel$Sheet;

    iget-object p1, p1, Ldev/colorcc/Panel$Sheet;->this$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$1;->this$1:Ldev/colorcc/Panel$Sheet;

    new-instance p2, Ldev/colorcc/Panel$Sheet$1$0;

    invoke-direct {p2, p0}, Ldev/colorcc/Panel$Sheet$1$0;-><init>(Ldev/colorcc/Panel$Sheet;)V

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method
