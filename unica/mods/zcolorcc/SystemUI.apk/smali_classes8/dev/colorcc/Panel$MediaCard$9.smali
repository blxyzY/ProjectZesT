.class public final synthetic Ldev/colorcc/Panel$MediaCard$9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$MediaCard;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$MediaCard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$MediaCard$9;->f$0:Ldev/colorcc/Panel$MediaCard;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$MediaCard$9;->f$0:Ldev/colorcc/Panel$MediaCard;

    check-cast p1, Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$MediaCard;->lambda$new$9$dev-colorcc-Panel$MediaCard(Landroid/media/session/MediaController$TransportControls;)V

    return-void
.end method
