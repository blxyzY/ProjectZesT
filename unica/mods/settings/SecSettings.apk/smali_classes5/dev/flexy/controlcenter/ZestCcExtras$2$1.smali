.class Ldev/flexy/controlcenter/ZestCcExtras$2$1;
.super Ljava/lang/Object;
.source "ZestCcExtras.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ZestCcExtras$2;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/ZestCcExtras$2;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/ZestCcExtras$2;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Ldev/flexy/controlcenter/ZestCcExtras$2$1;->this$0:Ldev/flexy/controlcenter/ZestCcExtras$2;

    iput-object p2, p0, Ldev/flexy/controlcenter/ZestCcExtras$2$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 466
    iget-object v0, p0, Ldev/flexy/controlcenter/ZestCcExtras$2$1;->val$v:Landroid/view/View;

    invoke-static {v0}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$smcloseNotifCenterNow(Landroid/view/View;)V

    .line 467
    return-void
.end method
