.class public final synthetic Ldev/colorcc/Panel$Sheet$19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$19;->f$0:Ldev/colorcc/Panel$Sheet;

    iput-object p2, p0, Ldev/colorcc/Panel$Sheet$19;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$19;->f$0:Ldev/colorcc/Panel$Sheet;

    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$19;->f$1:Ljava/util/Set;

    check-cast p1, Landroid/media/MediaRoute2Info;

    check-cast p2, Landroid/media/MediaRoute2Info;

    invoke-virtual {v0, p0, p1, p2}, Ldev/colorcc/Panel$Sheet;->lambda$listOutputs$18$dev-colorcc-Panel$Sheet(Ljava/util/Set;Landroid/media/MediaRoute2Info;Landroid/media/MediaRoute2Info;)I

    move-result p0

    return p0
.end method
