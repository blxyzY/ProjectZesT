.class public final synthetic Ldev/colorcc/Panel$Editor$55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$55;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Editor$55;->f$0:Ljava/lang/String;

    invoke-static {p0}, Ldev/colorcc/Panel$Editor;->lambda$tileFor$40(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
