.class public final synthetic Ldev/colorcc/Panel$MediaCard$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    check-cast p1, Landroid/media/session/MediaController$TransportControls;

    invoke-static {p1}, Ldev/colorcc/Panel$MediaCard;->lambda$new$5(Landroid/media/session/MediaController$TransportControls;)V

    return-void
.end method
