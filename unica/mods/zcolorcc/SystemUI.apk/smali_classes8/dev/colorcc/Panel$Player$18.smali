.class public final synthetic Ldev/colorcc/Panel$Player$18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Player;

.field public final synthetic f$1:Landroid/media/session/PlaybackState$CustomAction;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Player;Landroid/media/session/PlaybackState$CustomAction;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Player$18;->f$0:Ldev/colorcc/Panel$Player;

    iput-object p2, p0, Ldev/colorcc/Panel$Player$18;->f$1:Landroid/media/session/PlaybackState$CustomAction;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Player$18;->f$0:Ldev/colorcc/Panel$Player;

    iget-object p0, p0, Ldev/colorcc/Panel$Player$18;->f$1:Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {v0, p0, p1}, Ldev/colorcc/Panel$Player;->lambda$showActions$21$dev-colorcc-Panel$Player(Landroid/media/session/PlaybackState$CustomAction;Landroid/view/View;)V

    return-void
.end method
