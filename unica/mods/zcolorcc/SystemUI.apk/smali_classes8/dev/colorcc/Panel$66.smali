.class public final synthetic Ldev/colorcc/Panel$66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Motion$Listener;


# instance fields
.field public final synthetic f$0:Landroid/util/FloatProperty;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/util/FloatProperty;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$66;->f$0:Landroid/util/FloatProperty;

    iput-object p2, p0, Ldev/colorcc/Panel$66;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onValue(FF)V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$66;->f$0:Landroid/util/FloatProperty;

    iget-object p0, p0, Ldev/colorcc/Panel$66;->f$1:Landroid/view/View;

    invoke-static {v0, p0, p1, p2}, Ldev/colorcc/Panel;->lambda$spring$23(Landroid/util/FloatProperty;Landroid/view/View;FF)V

    return-void
.end method
