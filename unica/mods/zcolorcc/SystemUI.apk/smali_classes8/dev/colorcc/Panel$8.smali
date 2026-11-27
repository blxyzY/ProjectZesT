.class Ldev/colorcc/Panel$8;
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

    .line 3034
    iput-object p1, p0, Ldev/colorcc/Panel$8;->this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3036
    invoke-static {}, Ldev/colorcc/Glass;->blending()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3037
    :cond_0
    iget-object v0, p0, Ldev/colorcc/Panel$8;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$4500(Landroid/view/View;)V

    .line 3038
    iget-object v0, p0, Ldev/colorcc/Panel$8;->this$0:Ldev/colorcc/Panel;

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method
