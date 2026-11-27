.class public final synthetic Ldev/colorcc/Panel$21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Bound;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Bound;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$21;->f$0:Ldev/colorcc/Panel$Bound;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$21;->f$0:Ldev/colorcc/Panel$Bound;

    invoke-static {p0}, Ldev/colorcc/Panel;->lambda$unbindTiles$76(Ldev/colorcc/Panel$Bound;)V

    return-void
.end method
