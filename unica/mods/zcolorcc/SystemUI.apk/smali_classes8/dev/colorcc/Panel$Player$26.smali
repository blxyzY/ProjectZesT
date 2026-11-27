.class public final synthetic Ldev/colorcc/Panel$Player$26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Player$26;->f$0:Ldev/colorcc/Panel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Player$26;->f$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel$Player;->lambda$new$2(Ldev/colorcc/Panel;)V

    return-void
.end method
