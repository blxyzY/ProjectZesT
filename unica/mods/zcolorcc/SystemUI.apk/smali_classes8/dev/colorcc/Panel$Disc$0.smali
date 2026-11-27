.class public final synthetic Ldev/colorcc/Panel$Disc$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Disc;

.field public final synthetic f$1:Ldev/colorcc/Panel$Cropped;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Cropped;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Disc$0;->f$0:Ldev/colorcc/Panel$Disc;

    iput-object p2, p0, Ldev/colorcc/Panel$Disc$0;->f$1:Ldev/colorcc/Panel$Cropped;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Disc$0;->f$0:Ldev/colorcc/Panel$Disc;

    iget-object p0, p0, Ldev/colorcc/Panel$Disc$0;->f$1:Ldev/colorcc/Panel$Cropped;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$Disc;->lambda$animateIcon$2$dev-colorcc-Panel$Disc(Ldev/colorcc/Panel$Cropped;)V

    return-void
.end method
