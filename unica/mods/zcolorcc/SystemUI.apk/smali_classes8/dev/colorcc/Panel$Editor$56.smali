.class public final synthetic Ldev/colorcc/Panel$Editor$56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$56;->f$0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Editor$56;->f$0:Ljava/lang/Object;

    invoke-static {p0}, Ldev/colorcc/Panel$Editor;->lambda$tileFor$41(Ljava/lang/Object;)V

    return-void
.end method
