.class Ldev/colorcc/Panel$Editor$3;
.super Landroid/view/View$AccessibilityDelegate;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Editor;->addHandle(Landroid/content/Context;Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Editor;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Editor;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 8228
    iput-object p1, p0, Ldev/colorcc/Panel$Editor$3;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$performAccessibilityAction$0$dev-colorcc-Panel$Editor$3(Landroid/view/View;)V
    .locals 0

    .line 8238
    iget-object p0, p0, Ldev/colorcc/Panel$Editor$3;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {p0, p1}, Ldev/colorcc/Panel$Editor;->access$14300(Ldev/colorcc/Panel$Editor;Landroid/view/View;)V

    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    .line 8230
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 8231
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    iget-object v0, p0, Ldev/colorcc/Panel$Editor$3;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {v0}, Ldev/colorcc/Panel$Editor;->access$14200(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 8232
    new-instance p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$3;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "resize"

    invoke-virtual {p0, v1, v0}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const v0, 0x7e000002

    invoke-direct {p1, v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_0
    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 1

    const v0, 0x7e000002

    if-eq p2, v0, :cond_0

    .line 8237
    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0

    .line 8238
    :cond_0
    iget-object p2, p0, Ldev/colorcc/Panel$Editor$3;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p2, p2, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    new-instance p3, Ldev/colorcc/Panel$Editor$3$0;

    invoke-direct {p3, p0, p1}, Ldev/colorcc/Panel$Editor$3$0;-><init>(Ldev/colorcc/Panel$Editor$3;Landroid/view/View;)V

    invoke-static {p2, p3}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method
