.class public final synthetic Ldev/colorcc/Panel$Editor$8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Disc;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Disc;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$8;->f$0:Ldev/colorcc/Panel$Disc;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Editor$8;->f$0:Ldev/colorcc/Panel$Disc;

    invoke-static {p0, p1}, Ldev/colorcc/Panel$Editor;->lambda$face$27(Ldev/colorcc/Panel$Disc;Ljava/lang/Object;)V

    return-void
.end method
