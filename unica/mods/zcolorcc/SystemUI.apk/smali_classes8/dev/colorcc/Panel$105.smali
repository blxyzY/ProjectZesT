.class public final synthetic Ldev/colorcc/Panel$105;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$105;->f$0:Ldev/colorcc/Panel;

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$105;->f$0:Ldev/colorcc/Panel;

    invoke-virtual {p0}, Ldev/colorcc/Panel;->lambda$new$0$dev-colorcc-Panel()Z

    move-result p0

    return p0
.end method
