.class public final synthetic Ldev/colorcc/Panel$MediaCard$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$MediaCard;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$MediaCard;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$MediaCard$10;->f$0:Ldev/colorcc/Panel$MediaCard;

    iput-object p2, p0, Ldev/colorcc/Panel$MediaCard$10;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$MediaCard$10;->f$0:Ldev/colorcc/Panel$MediaCard;

    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard$10;->f$1:Landroid/view/View;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$MediaCard;->lambda$new$2$dev-colorcc-Panel$MediaCard(Landroid/view/View;)V

    return-void
.end method
