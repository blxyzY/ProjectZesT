.class public final synthetic Ldev/colorcc/Panel$Editor$65;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Slider$Listener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Editor;

.field public final synthetic f$1:Ldev/colorcc/Slider$Listener;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Editor;Ldev/colorcc/Slider$Listener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$65;->f$0:Ldev/colorcc/Panel$Editor;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$65;->f$1:Ldev/colorcc/Slider$Listener;

    return-void
.end method


# virtual methods
.method public final onChange(FZ)V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$65;->f$0:Ldev/colorcc/Panel$Editor;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$65;->f$1:Ldev/colorcc/Slider$Listener;

    invoke-virtual {v0, p0, p1, p2}, Ldev/colorcc/Panel$Editor;->lambda$tuneLine$25$dev-colorcc-Panel$Editor(Ldev/colorcc/Slider$Listener;FZ)V

    return-void
.end method
