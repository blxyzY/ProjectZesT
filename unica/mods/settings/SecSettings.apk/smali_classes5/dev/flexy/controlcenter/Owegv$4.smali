.class Ldev/flexy/controlcenter/Owegv$4;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->open(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$style:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 303
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$4;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$4;->val$style:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 306
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$4;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$4;->val$style:Landroid/widget/TextView;

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Owegv;->access$000(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 307
    return-void
.end method
