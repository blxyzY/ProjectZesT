.class public final synthetic Ldev/colorcc/Panel$ArtTint$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Motion$Listener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$ArtTint;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$ArtTint;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$ArtTint$0;->f$0:Ldev/colorcc/Panel$ArtTint;

    return-void
.end method


# virtual methods
.method public final onValue(FF)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$ArtTint$0;->f$0:Ldev/colorcc/Panel$ArtTint;

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$ArtTint;->lambda$new$0$dev-colorcc-Panel$ArtTint(FF)V

    return-void
.end method
