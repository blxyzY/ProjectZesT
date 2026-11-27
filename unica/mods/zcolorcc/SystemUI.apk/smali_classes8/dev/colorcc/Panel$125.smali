.class public final synthetic Ldev/colorcc/Panel$125;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Ldev/colorcc/Panel$Disc;

.field public final synthetic f$3:Ldev/colorcc/Panel$Body;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;[ILdev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Body;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$125;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$125;->f$1:[I

    iput-object p3, p0, Ldev/colorcc/Panel$125;->f$2:Ldev/colorcc/Panel$Disc;

    iput-object p4, p0, Ldev/colorcc/Panel$125;->f$3:Ldev/colorcc/Panel$Body;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$125;->f$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$125;->f$1:[I

    iget-object v2, p0, Ldev/colorcc/Panel$125;->f$2:Ldev/colorcc/Panel$Disc;

    iget-object p0, p0, Ldev/colorcc/Panel$125;->f$3:Ldev/colorcc/Panel$Body;

    invoke-virtual {v0, v1, v2, p0, p1}, Ldev/colorcc/Panel;->lambda$pinView$75$dev-colorcc-Panel([ILdev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Body;Ljava/lang/Object;)V

    return-void
.end method
