.class public final synthetic Ldev/colorcc/Panel$128;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Ldev/colorcc/Panel$Body;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;Ldev/colorcc/Panel$Body;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$128;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$128;->f$1:Ldev/colorcc/Panel$Body;

    iput-object p3, p0, Ldev/colorcc/Panel$128;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$128;->f$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$128;->f$1:Ldev/colorcc/Panel$Body;

    iget-object p0, p0, Ldev/colorcc/Panel$128;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0}, Ldev/colorcc/Panel;->lambda$swell$73$dev-colorcc-Panel(Ldev/colorcc/Panel$Body;Ljava/lang/Runnable;)V

    return-void
.end method
