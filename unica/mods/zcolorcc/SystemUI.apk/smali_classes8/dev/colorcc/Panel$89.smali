.class public final synthetic Ldev/colorcc/Panel$89;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Sheet;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$89;->f$0:Ldev/colorcc/Panel$Sheet;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$89;->f$0:Ldev/colorcc/Panel$Sheet;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Sheet;->close()V

    return-void
.end method
