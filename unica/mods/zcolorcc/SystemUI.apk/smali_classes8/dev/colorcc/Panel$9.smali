.class Ldev/colorcc/Panel$9;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3139
    iput-object p1, p0, Ldev/colorcc/Panel$9;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$dev-colorcc-Panel$9()V
    .locals 2

    .line 3142
    iget-object v0, p0, Ldev/colorcc/Panel$9;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$4600(Ldev/colorcc/Panel;)Z

    move-result v0

    .line 3143
    iget-object v1, p0, Ldev/colorcc/Panel$9;->this$0:Ldev/colorcc/Panel;

    if-eqz v0, :cond_0

    .line 3142
    invoke-static {v1}, Ldev/colorcc/Panel;->access$4700(Ldev/colorcc/Panel;)V

    return-void

    .line 3143
    :cond_0
    invoke-static {v1, p0}, Ldev/colorcc/Panel;->access$4800(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method public run()V
    .locals 2

    .line 3141
    iget-object v0, p0, Ldev/colorcc/Panel$9;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$9$0;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$9$0;-><init>(Ldev/colorcc/Panel$9;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method
