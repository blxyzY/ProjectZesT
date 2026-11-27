.class Ldev/colorcc/Panel$Editor$4;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Editor;->growFrom(Landroid/view/View;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/colorcc/Panel$Editor;

.field final synthetic val$oldH:I

.field final synthetic val$oldW:I

.field final synthetic val$seenH:F

.field final synthetic val$seenW:F

.field final synthetic val$turn:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Editor;IIFFLjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 8307
    iput-object p1, p0, Ldev/colorcc/Panel$Editor$4;->this$1:Ldev/colorcc/Panel$Editor;

    iput p2, p0, Ldev/colorcc/Panel$Editor$4;->val$oldW:I

    iput p3, p0, Ldev/colorcc/Panel$Editor$4;->val$oldH:I

    iput p4, p0, Ldev/colorcc/Panel$Editor$4;->val$seenW:F

    iput p5, p0, Ldev/colorcc/Panel$Editor$4;->val$seenH:F

    iput-object p6, p0, Ldev/colorcc/Panel$Editor$4;->val$turn:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onLayoutChange$0(Landroid/view/View;Ljava/lang/Object;)V
    .locals 1

    const v0, 0x7e000005

    .line 8319
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_0

    return-void

    .line 8320
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotX(F)V

    .line 8321
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotY(F)V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    .line 8309
    iget p2, p0, Ldev/colorcc/Panel$Editor$4;->val$oldW:I

    if-ne p4, p2, :cond_0

    sub-int p2, p5, p3

    iget p6, p0, Ldev/colorcc/Panel$Editor$4;->val$oldH:I

    if-ne p2, p6, :cond_0

    return-void

    .line 8310
    :cond_0
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    const p2, 0x7e000004

    const/4 p6, 0x0

    .line 8311
    invoke-virtual {p1, p2, p6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 p2, 0x0

    .line 8312
    invoke-virtual {p1, p2}, Landroid/view/View;->setPivotX(F)V

    .line 8313
    invoke-virtual {p1, p2}, Landroid/view/View;->setPivotY(F)V

    .line 8314
    iget-object p2, p0, Ldev/colorcc/Panel$Editor$4;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p2, p2, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object p6, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object p7, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p2, p1, p6, p7}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    iget p6, p0, Ldev/colorcc/Panel$Editor$4;->val$seenW:F

    const/4 p7, 0x1

    invoke-static {p7, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    int-to-float p4, p4

    div-float/2addr p6, p4

    invoke-virtual {p2, p6}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8315
    iget-object p2, p0, Ldev/colorcc/Panel$Editor$4;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p2, p2, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    sget-object p4, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object p6, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p2, p1, p4, p6}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p2

    iget p4, p0, Ldev/colorcc/Panel$Editor$4;->val$seenH:F

    sub-int/2addr p5, p3

    invoke-static {p7, p5}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p4, p3

    invoke-virtual {p2, p4}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 8316
    iget-object p2, p0, Ldev/colorcc/Panel$Editor$4;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object p2, p2, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    const/high16 p3, 0x3f800000    # 1.0f

    sget-object p4, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-static {p2, p1, p3, p4}, Ldev/colorcc/Panel;->access$11700(Ldev/colorcc/Panel;Landroid/view/View;F[F)V

    .line 8318
    iget-object p0, p0, Ldev/colorcc/Panel$Editor$4;->val$turn:Ljava/lang/Object;

    new-instance p2, Ldev/colorcc/Panel$Editor$4$0;

    invoke-direct {p2, p1, p0}, Ldev/colorcc/Panel$Editor$4$0;-><init>(Landroid/view/View;Ljava/lang/Object;)V

    const-wide/16 p3, 0x258

    invoke-virtual {p1, p2, p3, p4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
