.class public final synthetic Ldev/colorcc/Panel$Segmented$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Segmented;

.field public final synthetic f$1:Ljava/util/function/IntConsumer;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Segmented;Ljava/util/function/IntConsumer;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Segmented$0;->f$0:Ldev/colorcc/Panel$Segmented;

    iput-object p2, p0, Ldev/colorcc/Panel$Segmented$0;->f$1:Ljava/util/function/IntConsumer;

    iput p3, p0, Ldev/colorcc/Panel$Segmented$0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Segmented$0;->f$0:Ldev/colorcc/Panel$Segmented;

    iget-object v1, p0, Ldev/colorcc/Panel$Segmented$0;->f$1:Ljava/util/function/IntConsumer;

    iget p0, p0, Ldev/colorcc/Panel$Segmented$0;->f$2:I

    invoke-virtual {v0, v1, p0, p1}, Ldev/colorcc/Panel$Segmented;->lambda$new$1$dev-colorcc-Panel$Segmented(Ljava/util/function/IntConsumer;ILandroid/view/View;)V

    return-void
.end method
