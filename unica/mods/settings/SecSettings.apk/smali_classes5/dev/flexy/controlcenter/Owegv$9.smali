.class Ldev/flexy/controlcenter/Owegv$9;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->chooseLicense(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 498
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 501
    if-nez p2, :cond_0

    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$800(Landroid/app/Activity;)V

    goto :goto_0

    .line 502
    :cond_0
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$900(Landroid/app/Activity;)V

    .line 503
    :goto_0
    return-void
.end method
