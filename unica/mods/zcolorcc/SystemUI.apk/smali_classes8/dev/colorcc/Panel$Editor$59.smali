.class public final synthetic Ldev/colorcc/Panel$Editor$59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Editor;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Editor;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$59;->f$0:Ldev/colorcc/Panel$Editor;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$59;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$59;->f$0:Ldev/colorcc/Panel$Editor;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$59;->f$1:Ljava/util/List;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$Editor;->lambda$appTiles$33$dev-colorcc-Panel$Editor(Ljava/util/List;)V

    return-void
.end method
