.class Ldev/colorcc/Panel$5;
.super Landroid/content/BroadcastReceiver;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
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

    .line 531
    iput-object p1, p0, Ldev/colorcc/Panel$5;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0(Ldev/colorcc/Panel;)V
    .locals 0

    .line 533
    invoke-static {p0}, Ldev/colorcc/Panel;->access$1700(Ldev/colorcc/Panel;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 533
    iget-object p1, p0, Ldev/colorcc/Panel$5;->this$0:Ldev/colorcc/Panel;

    new-instance p2, Ldev/colorcc/Panel$5$0;

    invoke-direct {p2, p1}, Ldev/colorcc/Panel$5$0;-><init>(Ldev/colorcc/Panel;)V

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    .line 534
    iget-object p0, p0, Ldev/colorcc/Panel$5;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$1600(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Player;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Ldev/colorcc/Panel$5$1;

    invoke-direct {p2, p1}, Ldev/colorcc/Panel$5$1;-><init>(Ldev/colorcc/Panel$Player;)V

    invoke-static {p0, p2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method
