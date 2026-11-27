.class Ldev/colorcc/Panel$Player$1;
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

    .line 6761
    iput-object p1, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    iput-object p2, p0, Ldev/colorcc/Panel$Player$1;->val$this$0:Ldev/colorcc/Panel;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 8

    .line 6763
    iget-object v0, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    invoke-static {v0}, Ldev/colorcc/Panel$Player;->access$11200(Ldev/colorcc/Panel$Player;)F

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    invoke-static {v1}, Ldev/colorcc/Panel$Player;->access$11200(Ldev/colorcc/Panel$Player;)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    iget-object v1, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    invoke-static {v1}, Ldev/colorcc/Panel$Player;->access$11300(Ldev/colorcc/Panel$Player;)F

    move-result v1

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 6764
    iget-object v1, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    invoke-static {v1}, Ldev/colorcc/Panel$Player;->access$11400(Ldev/colorcc/Panel$Player;)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    invoke-static {v3}, Ldev/colorcc/Panel$Player;->access$11400(Ldev/colorcc/Panel$Player;)F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    invoke-static {v3}, Ldev/colorcc/Panel$Player;->access$11300(Ldev/colorcc/Panel$Player;)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 6765
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    const/4 p1, 0x1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget-object p0, p0, Ldev/colorcc/Panel$Player$1;->this$1:Ldev/colorcc/Panel$Player;

    iget-object p0, p0, Ldev/colorcc/Panel$Player;->this$0:Ldev/colorcc/Panel;

    const/high16 p1, 0x42080000    # 34.0f

    invoke-static {p0, p1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    int-to-float p0, p0

    div-float v7, p0, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p2

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
