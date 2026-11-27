.class public final synthetic Ldev/colorcc/Panel$Editor$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Slider$Listener;

.field public final synthetic f$1:F

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Slider$Listener;FZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$7;->f$0:Ldev/colorcc/Slider$Listener;

    iput p2, p0, Ldev/colorcc/Panel$Editor$7;->f$1:F

    iput-boolean p3, p0, Ldev/colorcc/Panel$Editor$7;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$7;->f$0:Ldev/colorcc/Slider$Listener;

    iget v1, p0, Ldev/colorcc/Panel$Editor$7;->f$1:F

    iget-boolean p0, p0, Ldev/colorcc/Panel$Editor$7;->f$2:Z

    invoke-static {v0, v1, p0}, Ldev/colorcc/Panel$Editor;->lambda$tuneLine$24(Ldev/colorcc/Slider$Listener;FZ)V

    return-void
.end method
