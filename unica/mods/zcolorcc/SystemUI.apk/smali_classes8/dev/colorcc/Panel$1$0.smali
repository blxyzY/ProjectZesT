.class public final synthetic Ldev/colorcc/Panel$1$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$1;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$1;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$1$0;->f$0:Ldev/colorcc/Panel$1;

    iput p2, p0, Ldev/colorcc/Panel$1$0;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$1$0;->f$0:Ldev/colorcc/Panel$1;

    iget p0, p0, Ldev/colorcc/Panel$1$0;->f$1:I

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$1;->lambda$onDisplayChanged$0$dev-colorcc-Panel$1(I)V

    return-void
.end method
