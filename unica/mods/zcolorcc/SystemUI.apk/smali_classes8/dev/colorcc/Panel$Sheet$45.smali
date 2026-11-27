.class public final synthetic Ldev/colorcc/Panel$Sheet$45;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$45;->f$0:Ldev/colorcc/Panel$Sheet;

    iput p2, p0, Ldev/colorcc/Panel$Sheet$45;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$45;->f$0:Ldev/colorcc/Panel$Sheet;

    iget p0, p0, Ldev/colorcc/Panel$Sheet$45;->f$1:I

    invoke-virtual {v0, p0, p1}, Ldev/colorcc/Panel$Sheet;->lambda$streamButton$28$dev-colorcc-Panel$Sheet(ILandroid/view/View;)V

    return-void
.end method
