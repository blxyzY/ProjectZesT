.class public final synthetic Ldev/colorcc/Panel$Sheet$44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$44;->f$0:Ldev/colorcc/Panel$Sheet;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Sheet$44;->f$0:Ldev/colorcc/Panel$Sheet;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Sheet;->lambda$new$15$dev-colorcc-Panel$Sheet(Ljava/lang/Float;)V

    return-void
.end method
