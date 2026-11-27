.class final Ldev/colorcc/Panel$SliderFace;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SliderFace"
.end annotation


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final fill:Landroid/graphics/Paint;

.field private final glyph:Landroid/graphics/drawable/Drawable;

.field private final pill:Landroid/graphics/Path;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 8996
    iput-object p1, p0, Ldev/colorcc/Panel$SliderFace;->this$0:Ldev/colorcc/Panel;

    .line 8997
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 8992
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Ldev/colorcc/Panel$SliderFace;->fill:Landroid/graphics/Paint;

    .line 8993
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$SliderFace;->pill:Landroid/graphics/Path;

    .line 8994
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/colorcc/Panel$SliderFace;->box:Landroid/graphics/RectF;

    .line 8998
    new-instance v1, Ldev/colorcc/Glass;

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v2, -0x40800000    # -1.0f

    const v3, 0x1affffff

    const v4, 0x1affffff

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v1}, Ldev/colorcc/Glass;->recessed()Ldev/colorcc/Glass;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$SliderFace;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p3, :cond_0

    .line 8999
    const-string v0, "M12,7c-2.76,0 -5,2.24 -5,5s2.24,5 5,5 5,-2.24 5,-5 -2.24,-5 -5,-5zM2,13h2c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1H2c-0.55,0 -1,0.45 -1,1s0.45,1 1,1zM20,13h2c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1h-2c-0.55,0 -1,0.45 -1,1s0.45,1 1,1zM11,2v2c0,0.55 0.45,1 1,1s1,-0.45 1,-1V2c0,-0.55 -0.45,-1 -1,-1s-1,0.45 -1,1zM11,20v2c0,0.55 0.45,1 1,1s1,-0.45 1,-1v-2c0,-0.55 -0.45,-1 -1,-1s-1,0.45 -1,1zM5.99,4.58c-0.39,-0.39 -1.03,-0.39 -1.41,0 -0.39,0.39 -0.39,1.03 0,1.41l1.06,1.06c0.39,0.39 1.03,0.39 1.41,0s0.39,-1.03 0,-1.41L5.99,4.58zM18.36,16.95c-0.39,-0.39 -1.03,-0.39 -1.41,0 -0.39,0.39 -0.39,1.03 0,1.41l1.06,1.06c0.39,0.39 1.03,0.39 1.41,0 0.39,-0.39 0.39,-1.03 0,-1.41l-1.06,-1.06zM19.42,5.99c0.39,-0.39 0.39,-1.03 0,-1.41 -0.39,-0.39 -1.03,-0.39 -1.41,0l-1.06,1.06c-0.39,0.39 -0.39,1.03 0,1.41s1.03,0.39 1.41,0l1.06,-1.06zM7.05,18.36c0.39,-0.39 0.39,-1.03 0,-1.41 -0.39,-0.39 -1.03,-0.39 -1.41,0l-1.06,1.06c-0.39,0.39 -0.39,1.03 0,1.41s1.03,0.39 1.41,0l1.06,-1.06z"

    invoke-static {v0}, Ldev/colorcc/Icons;->of(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Ldev/colorcc/Icons;->speaker()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Ldev/colorcc/Panel$SliderFace;->glyph:Landroid/graphics/drawable/Drawable;

    const/16 p0, 0x2710

    .line 9000
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    if-eqz p3, :cond_1

    const p0, -0xdfdfd8

    goto :goto_1

    :cond_1
    const p0, -0xea9a18

    .line 9001
    invoke-static {p1, p0}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result p0

    :goto_1
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const p0, -0xd000001

    .line 9002
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 9006
    invoke-virtual {p0}, Ldev/colorcc/Panel$SliderFace;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Ldev/colorcc/Panel$SliderFace;->getHeight()I

    move-result v0

    int-to-float v5, v0

    invoke-static {v4, v5}, Ldev/colorcc/Glass;->pillRadius(FF)F

    move-result v0

    .line 9007
    iget-object v1, p0, Ldev/colorcc/Panel$SliderFace;->box:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 9008
    iget-object v1, p0, Ldev/colorcc/Panel$SliderFace;->pill:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    .line 9009
    iget-object v1, p0, Ldev/colorcc/Panel$SliderFace;->pill:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/colorcc/Panel$SliderFace;->box:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v0, v0, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    cmpl-float v0, v5, v4

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 9011
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 9012
    iget-object v1, p0, Ldev/colorcc/Panel$SliderFace;->pill:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 9014
    iget-object v6, p0, Ldev/colorcc/Panel$SliderFace;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    mul-float v3, v5, v1

    move-object v1, p1

    .line 9013
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v9, v5

    move-object v5, v1

    goto :goto_1

    :cond_1
    move v9, v5

    move-object v5, p1

    const/4 v7, 0x0

    mul-float v8, v4, v1

    move-object v10, v6

    const/4 v6, 0x0

    .line 9014
    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 9015
    :goto_1
    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    .line 9016
    iget-object p1, p0, Ldev/colorcc/Panel$SliderFace;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    int-to-float p1, p1

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_2

    div-float/2addr v4, v1

    goto :goto_2

    :cond_2
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v4, v2

    .line 9017
    :goto_2
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    if-eqz v0, :cond_3

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr v0, v9

    goto :goto_3

    :cond_3
    div-float v0, v9, v1

    :goto_3
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 9018
    iget-object v1, p0, Ldev/colorcc/Panel$SliderFace;->glyph:Landroid/graphics/drawable/Drawable;

    div-int/lit8 p1, p1, 0x2

    sub-int v3, v2, p1

    sub-int v4, v0, p1

    add-int/2addr v2, p1

    add-int/2addr v0, p1

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 9019
    iget-object p0, p0, Ldev/colorcc/Panel$SliderFace;->glyph:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method
