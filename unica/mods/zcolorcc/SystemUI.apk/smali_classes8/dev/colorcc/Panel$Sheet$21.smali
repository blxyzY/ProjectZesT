.class public final synthetic Ldev/colorcc/Panel$Sheet$21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Landroid/media/MediaRoute2Info;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$21;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet$21;->f$1:Landroid/media/MediaRoute2Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$21;->f$0:Ljava/lang/Object;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$21;->f$1:Landroid/media/MediaRoute2Info;

    invoke-static {v0, p0}, Ldev/colorcc/Panel$Sheet;->lambda$listOutputs$20(Ljava/lang/Object;Landroid/media/MediaRoute2Info;)V

    return-void
.end method
