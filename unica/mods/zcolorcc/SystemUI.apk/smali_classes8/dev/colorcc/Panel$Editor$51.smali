.class public final synthetic Ldev/colorcc/Panel$Editor$51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Slider$Listener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Editor;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Editor;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$51;->f$0:Ldev/colorcc/Panel$Editor;

    iput p2, p0, Ldev/colorcc/Panel$Editor$51;->f$1:I

    return-void
.end method


# virtual methods
.method public final onChange(FZ)V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$51;->f$0:Ldev/colorcc/Panel$Editor;

    iget p0, p0, Ldev/colorcc/Panel$Editor$51;->f$1:I

    invoke-virtual {v0, p0, p1, p2}, Ldev/colorcc/Panel$Editor;->lambda$new$7$dev-colorcc-Panel$Editor(IFZ)V

    return-void
.end method
