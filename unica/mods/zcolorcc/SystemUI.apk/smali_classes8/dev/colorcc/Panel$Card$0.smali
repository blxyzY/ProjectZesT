.class public final synthetic Ldev/colorcc/Panel$Card$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Card;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Card;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Card$0;->f$0:Ldev/colorcc/Panel$Card;

    iput-object p2, p0, Ldev/colorcc/Panel$Card$0;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Card$0;->f$0:Ldev/colorcc/Panel$Card;

    iget-object p0, p0, Ldev/colorcc/Panel$Card$0;->f$1:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$Card;->lambda$bind$0$dev-colorcc-Panel$Card(Ljava/lang/Object;)V

    return-void
.end method
