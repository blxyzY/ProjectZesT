.class Ldev/colorcc/Panel$Editor$5;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Editor;->move(Landroid/view/View;[F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Editor;

.field final synthetic val$wasX:F

.field final synthetic val$wasY:F


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Editor;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8721
    iput-object p1, p0, Ldev/colorcc/Panel$Editor$5;->this$1:Ldev/colorcc/Panel$Editor;

    iput p2, p0, Ldev/colorcc/Panel$Editor$5;->val$wasX:F

    iput p3, p0, Ldev/colorcc/Panel$Editor$5;->val$wasY:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    if-nez p4, :cond_0

    return-void

    .line 8725
    :cond_0
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    const/4 p2, 0x2

    .line 8726
    new-array p2, p2, [I

    .line 8727
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p3, 0x0

    .line 8728
    aget p3, p2, p3

    int-to-float p3, p3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p5

    mul-float/2addr p4, p5

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr p4, p5

    add-float/2addr p3, p4

    const/4 p4, 0x1

    aget p2, p2, p4

    int-to-float p2, p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p6

    mul-float/2addr p4, p6

    div-float/2addr p4, p5

    add-float/2addr p2, p4

    .line 8729
    iget-object p4, p0, Ldev/colorcc/Panel$Editor$5;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p4, p4, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object p5, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object p6, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p4, p1, p5, p6}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p4

    .line 8730
    iget-object p5, p0, Ldev/colorcc/Panel$Editor$5;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p5, p5, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object p6, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object p7, Ldev/colorcc/Logic$Spring;->REVEAL:[F

    invoke-static {p5, p1, p6, p7}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p5

    .line 8732
    iget p6, p0, Ldev/colorcc/Panel$Editor$5;->val$wasX:F

    sub-float/2addr p6, p3

    iget-object p3, p0, Ldev/colorcc/Panel$Editor$5;->this$1:Ldev/colorcc/Panel$Editor;

    iget p3, p3, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr p6, p3

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p3

    add-float/2addr p6, p3

    invoke-virtual {p4, p6}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8733
    iget p3, p0, Ldev/colorcc/Panel$Editor$5;->val$wasY:F

    sub-float/2addr p3, p2

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$5;->this$1:Ldev/colorcc/Panel$Editor;

    iget p0, p0, Ldev/colorcc/Panel$Editor;->scale:F

    div-float/2addr p3, p0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p0

    add-float/2addr p3, p0

    invoke-virtual {p5, p3}, Ldev/colorcc/Motion$Value;->snap(F)V

    const/4 p0, 0x0

    .line 8734
    invoke-virtual {p4, p0}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 8735
    invoke-virtual {p5, p0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method
