.class public final synthetic Ldev/colorcc/Panel$Editor$13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Editor;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Editor;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$13;->f$0:Ldev/colorcc/Panel$Editor;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$13;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$13;->f$0:Ldev/colorcc/Panel$Editor;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$13;->f$1:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel$Editor;->lambda$samsungSpec$34$dev-colorcc-Panel$Editor(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
