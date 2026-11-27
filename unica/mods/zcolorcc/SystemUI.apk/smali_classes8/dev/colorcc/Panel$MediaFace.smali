.class final Ldev/colorcc/Panel$MediaFace;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MediaFace"
.end annotation


# instance fields
.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 9025
    iput-object p1, p0, Ldev/colorcc/Panel$MediaFace;->this$0:Ldev/colorcc/Panel;

    .line 9026
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 9027
    new-instance v0, Ldev/colorcc/Glass;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    const v2, 0x1affffff

    const v3, 0x1affffff

    invoke-direct/range {v0 .. v5}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$MediaFace;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    .line 9028
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$MediaFace;->setClipChildren(Z)V

    .line 9029
    const-string v1, "M12,3v10.55c-0.59,-0.34 -1.27,-0.55 -2,-0.55 -2.21,0 -4,1.79 -4,4s1.79,4 4,4 4,-1.79 4,-4V7h4V3h-6z"

    const v2, -0x4c000001

    invoke-direct {p0, p2, v1, v2}, Ldev/colorcc/Panel$MediaFace;->glyph(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 9030
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    const v5, 0x800033

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 9031
    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 9032
    invoke-virtual {p0, v1, v2}, Ldev/colorcc/Panel$MediaFace;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v4, -0x1

    .line 9033
    invoke-static {p1, p2, v2, v4, v1}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v1

    .line 9034
    const-string v2, "media"

    new-array v6, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v2, v6}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9035
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 9036
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v2, v6, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 9037
    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v5, 0x42000000    # 32.0f

    .line 9038
    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 9039
    invoke-virtual {p0, v1, v2}, Ldev/colorcc/Panel$MediaFace;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 9040
    invoke-static {p2}, Ldev/colorcc/Panel;->access$6100(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x11

    .line 9041
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 9042
    const-string v2, "M8,5v14l11,-7z"

    const-string v5, "M6,18l8.5,-6L6,6v12zM16,6v12h2V6z"

    const-string v7, "M6,6h2v12H6zM9.5,12l8.5,6V6z"

    filled-new-array {v7, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/4 v5, 0x3

    if-ge v0, v5, :cond_0

    aget-object v5, v2, v0

    .line 9043
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {p1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v9

    invoke-static {p1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 9044
    invoke-static {p1, v8}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 9045
    invoke-direct {p0, p2, v5, v4}, Ldev/colorcc/Panel$MediaFace;->glyph(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 9047
    :cond_0
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x50

    invoke-direct {p2, v4, v6, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 9048
    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iput p1, p2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 9049
    invoke-virtual {p0, v1, p2}, Ldev/colorcc/Panel$MediaFace;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private glyph(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;
    .locals 0

    .line 9053
    new-instance p0, Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 9054
    invoke-static {p2}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 9055
    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    return-object p0
.end method
