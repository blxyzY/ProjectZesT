.class public final synthetic Ldev/colorcc/Panel$Pager$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Pager;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Ldev/colorcc/Panel$Disc;

.field public final synthetic f$4:Ldev/colorcc/Panel$Body;

.field public final synthetic f$5:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Pager;[ILandroid/widget/TextView;Ldev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Body;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Pager$1;->f$0:Ldev/colorcc/Panel$Pager;

    iput-object p2, p0, Ldev/colorcc/Panel$Pager$1;->f$1:[I

    iput-object p3, p0, Ldev/colorcc/Panel$Pager$1;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Ldev/colorcc/Panel$Pager$1;->f$3:Ldev/colorcc/Panel$Disc;

    iput-object p5, p0, Ldev/colorcc/Panel$Pager$1;->f$4:Ldev/colorcc/Panel$Body;

    iput-object p6, p0, Ldev/colorcc/Panel$Pager$1;->f$5:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Pager$1;->f$0:Ldev/colorcc/Panel$Pager;

    iget-object v1, p0, Ldev/colorcc/Panel$Pager$1;->f$1:[I

    iget-object v2, p0, Ldev/colorcc/Panel$Pager$1;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Ldev/colorcc/Panel$Pager$1;->f$3:Ldev/colorcc/Panel$Disc;

    iget-object v4, p0, Ldev/colorcc/Panel$Pager$1;->f$4:Ldev/colorcc/Panel$Body;

    iget-object v5, p0, Ldev/colorcc/Panel$Pager$1;->f$5:Landroid/widget/LinearLayout;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Ldev/colorcc/Panel$Pager;->lambda$tileView$4$dev-colorcc-Panel$Pager([ILandroid/widget/TextView;Ldev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Body;Landroid/widget/LinearLayout;Ljava/lang/Object;)V

    return-void
.end method
