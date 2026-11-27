.class Ldev/colorcc/Panel$Player$3;
.super Landroid/view/ViewOutlineProvider;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Player;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Player;

.field final synthetic val$this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Player;Ldev/colorcc/Panel;)V
    .locals 0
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

    .line 6806
    iput-object p1, p0, Ldev/colorcc/Panel$Player$3;->this$1:Ldev/colorcc/Panel$Player;

    iput-object p2, p0, Ldev/colorcc/Panel$Player$3;->val$this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 6808
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p0, p0, Ldev/colorcc/Panel$Player$3;->this$1:Ldev/colorcc/Panel$Player;

    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 p1, 0x41c00000    # 24.0f

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    int-to-float v5, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
