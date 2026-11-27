.class public final synthetic Ldev/colorcc/Panel$Card$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Card;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Card;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Card$1;->f$0:Ldev/colorcc/Panel$Card;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Card$1;->f$0:Ldev/colorcc/Panel$Card;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Card;->lambda$bind$1$dev-colorcc-Panel$Card(Ljava/lang/Object;)V

    return-void
.end method
