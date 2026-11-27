.class public final synthetic Ldev/colorcc/Panel$Player$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Slider$Listener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Player;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Player;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Player$11;->f$0:Ldev/colorcc/Panel$Player;

    return-void
.end method


# virtual methods
.method public final onChange(FZ)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Player$11;->f$0:Ldev/colorcc/Panel$Player;

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Panel$Player;->lambda$new$7$dev-colorcc-Panel$Player(FZ)V

    return-void
.end method
