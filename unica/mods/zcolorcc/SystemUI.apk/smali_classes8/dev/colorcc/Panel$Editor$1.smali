.class Ldev/colorcc/Panel$Editor$1;
.super Landroid/widget/LinearLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Editor;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Editor;

.field final synthetic val$this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Editor;Landroid/content/Context;Ldev/colorcc/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 7424
    iput-object p1, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    iput-object p3, p0, Ldev/colorcc/Panel$Editor$1;->val$this$0:Ldev/colorcc/Panel;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 7429
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 7430
    iget-object p1, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p1}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p1}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/16 p2, 0x8

    if-ne p1, p2, :cond_0

    goto :goto_1

    .line 7431
    :cond_0
    iget-object p1, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p1}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getTop()I

    move-result p1

    iget-object p2, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p2}, Ldev/colorcc/Panel$Editor;->access$12100(Ldev/colorcc/Panel$Editor;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    iget-object v0, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    if-le p1, p2, :cond_1

    invoke-static {v0}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getTop()I

    move-result p1

    iget-object p2, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p2}, Ldev/colorcc/Panel$Editor;->access$12100(Ldev/colorcc/Panel$Editor;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_0

    :cond_1
    iget-object p1, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 p2, 0x42bc0000    # 94.0f

    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    .line 7432
    :goto_0
    iget-object p2, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p2}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object v0, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {v0}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$1;->this$1:Ldev/colorcc/Panel$Editor;

    .line 7433
    invoke-static {p0}, Ldev/colorcc/Panel$Editor;->access$12000(Ldev/colorcc/Panel$Editor;)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p0

    add-int/2addr p0, p1

    invoke-static {p0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    .line 7432
    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->measure(II)V

    :cond_2
    :goto_1
    return-void
.end method
