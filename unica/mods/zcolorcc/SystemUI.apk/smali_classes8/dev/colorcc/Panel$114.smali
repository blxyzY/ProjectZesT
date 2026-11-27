.class public final synthetic Ldev/colorcc/Panel$114;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:[Z

.field public final synthetic f$5:I

.field public final synthetic f$6:I

.field public final synthetic f$7:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;III[ZIII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$114;->f$0:Ldev/colorcc/Panel;

    iput p2, p0, Ldev/colorcc/Panel$114;->f$1:I

    iput p3, p0, Ldev/colorcc/Panel$114;->f$2:I

    iput p4, p0, Ldev/colorcc/Panel$114;->f$3:I

    iput-object p5, p0, Ldev/colorcc/Panel$114;->f$4:[Z

    iput p6, p0, Ldev/colorcc/Panel$114;->f$5:I

    iput p7, p0, Ldev/colorcc/Panel$114;->f$6:I

    iput p8, p0, Ldev/colorcc/Panel$114;->f$7:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$114;->f$0:Ldev/colorcc/Panel;

    iget v1, p0, Ldev/colorcc/Panel$114;->f$1:I

    iget v2, p0, Ldev/colorcc/Panel$114;->f$2:I

    iget v3, p0, Ldev/colorcc/Panel$114;->f$3:I

    iget-object v4, p0, Ldev/colorcc/Panel$114;->f$4:[Z

    iget v5, p0, Ldev/colorcc/Panel$114;->f$5:I

    iget v6, p0, Ldev/colorcc/Panel$114;->f$6:I

    iget v7, p0, Ldev/colorcc/Panel$114;->f$7:I

    invoke-virtual/range {v0 .. v7}, Ldev/colorcc/Panel;->lambda$refreshRing$91$dev-colorcc-Panel(III[ZIII)V

    return-void
.end method
