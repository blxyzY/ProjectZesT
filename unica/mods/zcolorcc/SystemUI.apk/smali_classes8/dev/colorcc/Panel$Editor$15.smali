.class public final synthetic Ldev/colorcc/Panel$Editor$15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Disc;

.field public final synthetic f$1:Landroid/widget/FrameLayout;

.field public final synthetic f$2:Ldev/colorcc/Panel$CardFace;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Disc;Landroid/widget/FrameLayout;Ldev/colorcc/Panel$CardFace;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$15;->f$0:Ldev/colorcc/Panel$Disc;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$15;->f$1:Landroid/widget/FrameLayout;

    iput-object p3, p0, Ldev/colorcc/Panel$Editor$15;->f$2:Ldev/colorcc/Panel$CardFace;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$15;->f$0:Ldev/colorcc/Panel$Disc;

    iget-object v1, p0, Ldev/colorcc/Panel$Editor$15;->f$1:Landroid/widget/FrameLayout;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$15;->f$2:Ldev/colorcc/Panel$CardFace;

    invoke-static {v0, v1, p0, p1}, Ldev/colorcc/Panel$Editor;->lambda$pinCell$43(Ldev/colorcc/Panel$Disc;Landroid/widget/FrameLayout;Ldev/colorcc/Panel$CardFace;Ljava/lang/Object;)V

    return-void
.end method
