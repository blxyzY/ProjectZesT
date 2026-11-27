.class final Ldev/colorcc/Panel$Disc;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Disc"
.end annotation


# instance fields
.field accent:I

.field effect:I

.field final glass:Ldev/colorcc/Glass;

.field final icon:Landroid/widget/ImageView;

.field private final iconSize:I

.field private final land:Ljava/lang/Runnable;

.field private lastIcon:Ljava/lang/Object;

.field private lastTint:I

.field private lateIcon:Ljava/lang/Object;

.field final level:Ldev/colorcc/Motion$Value;

.field ownAnimation:Z

.field private pendingStill:[Ljava/lang/Object;

.field private settleIcon:Ljava/lang/Runnable;

.field private shownState:I

.field private stillShown:Landroid/graphics/drawable/Drawable;

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method public static synthetic $r8$lambda$XOlz_9Yqd7nyy792nVqZ38kI0yY(Ldev/colorcc/Panel$Disc;)V
    .locals 0

    invoke-direct {p0}, Ldev/colorcc/Panel$Disc;->land()V

    return-void
.end method

.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V
    .locals 8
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

    .line 5902
    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    .line 5903
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 5895
    iput v0, p0, Ldev/colorcc/Panel$Disc;->effect:I

    const v1, -0xea9a18

    .line 5897
    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result v1

    iput v1, p0, Ldev/colorcc/Panel$Disc;->accent:I

    const/4 v1, -0x1

    .line 5898
    iput v1, p0, Ldev/colorcc/Panel$Disc;->shownState:I

    .line 5937
    new-instance v1, Ldev/colorcc/Panel$Disc$1;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Disc$1;-><init>(Ldev/colorcc/Panel$Disc;)V

    iput-object v1, p0, Ldev/colorcc/Panel$Disc;->land:Ljava/lang/Runnable;

    .line 5904
    iput p3, p0, Ldev/colorcc/Panel$Disc;->iconSize:I

    .line 5905
    new-instance v2, Ldev/colorcc/Glass;

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v7, 0x3f000000    # 0.5f

    const/high16 v3, -0x40800000    # -1.0f

    const v4, 0x1affffff

    const v5, -0x5000001

    invoke-direct/range {v2 .. v7}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    iput-object v2, p0, Ldev/colorcc/Panel$Disc;->glass:Ldev/colorcc/Glass;

    .line 5906
    invoke-virtual {p0, v2}, Ldev/colorcc/Panel$Disc;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x1

    .line 5907
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 5909
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Disc;->setClipChildren(Z)V

    .line 5910
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    .line 5911
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 5912
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x11

    invoke-direct {p2, p3, p3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v0, p2}, Ldev/colorcc/Panel$Disc;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5913
    invoke-static {p1}, Ldev/colorcc/Panel;->access$5000(Ldev/colorcc/Panel;)Ldev/colorcc/Motion;

    move-result-object p1

    sget-object p2, Ldev/colorcc/Logic$Spring;->FLOOD:[F

    new-instance p3, Ldev/colorcc/Panel$Disc$2;

    invoke-direct {p3, p0}, Ldev/colorcc/Panel$Disc$2;-><init>(Ldev/colorcc/Panel$Disc;)V

    invoke-virtual {p1, p2, p3}, Ldev/colorcc/Motion;->value([FLdev/colorcc/Motion$Listener;)Ldev/colorcc/Motion$Value;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    return-void
.end method

.method private animateIcon(Ljava/lang/Object;)Z
    .locals 10

    .line 6035
    const-string v0, "getDrawable"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ldev/colorcc/Panel$Disc;->getContext()Landroid/content/Context;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v0, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 6039
    instance-of v3, v2, Landroid/graphics/drawable/Animatable;

    if-nez v3, :cond_0

    return v1

    .line 6040
    :cond_0
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 6041
    iget v3, p0, Ldev/colorcc/Panel$Disc;->iconSize:I

    mul-int/lit8 v3, v3, 0x2

    .line 6044
    instance-of v4, v2, Landroid/graphics/drawable/AnimationDrawable;

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    .line 6045
    move-object p1, v2

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 6046
    invoke-virtual {p1, v5}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V

    const-wide/16 v6, 0x0

    move v0, v1

    .line 6048
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v4

    if-ge v0, v4, :cond_1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/AnimationDrawable;->getDuration(I)I

    move-result v4

    int-to-long v8, v4

    add-long/2addr v6, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 6050
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v0

    sub-int/2addr v0, v5

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/AnimationDrawable;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_2

    .line 6054
    :cond_2
    :try_start_1
    const-string v4, "getComposition"

    new-array v6, v1, [Ljava/lang/Object;

    .line 6055
    invoke-static {v2, v4, v6}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v6, "getDuration"

    new-array v7, v1, [Ljava/lang/Object;

    .line 6054
    invoke-static {v4, v6, v7}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v6, v4

    goto :goto_1

    :catchall_0
    const-wide/16 v6, 0x320

    .line 6061
    :goto_1
    :try_start_2
    invoke-virtual {p0}, Ldev/colorcc/Panel$Disc;->getContext()Landroid/content/Context;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v0, v4}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 6062
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->toLastFrame(Landroid/graphics/drawable/Drawable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-object p1, v2

    .line 6067
    :goto_2
    invoke-direct {p0, p1, v3}, Ldev/colorcc/Panel$Disc;->glyphBox(Landroid/graphics/drawable/Drawable;I)[I

    move-result-object p1

    if-nez p1, :cond_3

    return v1

    .line 6069
    :cond_3
    new-instance v0, Ldev/colorcc/Panel$Cropped;

    invoke-direct {v0, v2, p1, v3}, Ldev/colorcc/Panel$Cropped;-><init>(Landroid/graphics/drawable/Drawable;[II)V

    .line 6070
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6071
    check-cast v2, Landroid/graphics/drawable/Animatable;

    invoke-interface {v2}, Landroid/graphics/drawable/Animatable;->start()V

    .line 6072
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->settleIcon:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Disc;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6073
    :cond_4
    new-instance p1, Ldev/colorcc/Panel$Disc$0;

    invoke-direct {p1, p0, v0}, Ldev/colorcc/Panel$Disc$0;-><init>(Ldev/colorcc/Panel$Disc;Ldev/colorcc/Panel$Cropped;)V

    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->settleIcon:Ljava/lang/Runnable;

    const-wide/16 v0, 0x32

    add-long/2addr v6, v0

    .line 6082
    invoke-virtual {p0, p1, v6, v7}, Ldev/colorcc/Panel$Disc;->postDelayed(Ljava/lang/Runnable;J)Z

    return v5

    :catchall_2
    return v1
.end method

.method private from(Landroid/util/Property;[FFF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;[FFF)V"
        }
    .end annotation

    .line 6130
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-static {v0, p0, p1, p2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p0

    .line 6131
    invoke-virtual {p0, p3}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 6132
    invoke-virtual {p0, p4}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method private glyphBox(Landroid/graphics/drawable/Drawable;I)[I
    .locals 2

    .line 6116
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v0, 0x0

    .line 6117
    invoke-virtual {p1, v0, v0, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 6118
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 6119
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 6120
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 6121
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    mul-int/2addr p0, p2

    new-array p0, p0, [B

    .line 6122
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 6123
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p0, p2, v0, v1}, Ldev/colorcc/Logic;->alphaBounds([BIII)[I

    move-result-object p0

    .line 6124
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-object p0
.end method

.method private land()V
    .locals 4

    .line 5940
    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    iget v2, p0, Ldev/colorcc/Panel$Disc;->iconSize:I

    neg-int v2, v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    .line 5941
    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    iget v2, p0, Ldev/colorcc/Panel$Disc;->iconSize:I

    int-to-float v2, v2

    invoke-direct {p0, v0, v1, v2, v3}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    .line 5942
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {v0, p0, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    return-void
.end method

.method private maskOf(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 6153
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$9208(Ldev/colorcc/Panel;)I

    .line 6155
    :try_start_0
    iget p0, p0, Ldev/colorcc/Panel$Disc;->iconSize:I

    const/4 v0, 0x2

    mul-int/2addr p0, v0

    .line 6156
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v2, 0x0

    .line 6157
    invoke-virtual {p1, v2, v2, p0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 6158
    new-instance p0, Landroid/graphics/Canvas;

    invoke-direct {p0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 6159
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object p0

    .line 6160
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 6161
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr p1, v1

    new-array p1, p1, [B

    .line 6162
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 6163
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {p1, v1, v3, v4}, Ldev/colorcc/Logic;->alphaBounds([BIII)[I

    move-result-object p1

    if-eqz p1, :cond_0

    .line 6164
    aget v1, p1, v2

    const/4 v2, 0x1

    aget v2, p1, v2

    aget v0, p1, v0

    sub-int/2addr v0, v1

    const/4 v3, 0x3

    aget p1, p1, v3

    sub-int/2addr p1, v2

    invoke-static {p0, v1, v2, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object p0

    :catchall_0
    move-exception p0

    .line 6167
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "icon mask failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private play(Z)V
    .locals 6

    .line 5950
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->land:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Disc;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5951
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setPivotX(F)V

    .line 5952
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setPivotY(F)V

    .line 5953
    iget v0, p0, Ldev/colorcc/Panel$Disc;->iconSize:I

    int-to-float v0, v0

    .line 5954
    iget v1, p0, Ldev/colorcc/Panel$Disc;->effect:I

    const/high16 v2, -0x3c4c0000    # -360.0f

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    packed-switch v1, :pswitch_data_0

    .line 6013
    sget-object p1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    const v1, 0x3f19999a    # 0.6f

    invoke-direct {p0, p1, v0, v1, v5}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    .line 6014
    sget-object p1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-direct {p0, p1, v0, v1, v5}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    .line 5992
    :pswitch_0
    sget-object p1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    const/high16 v2, -0x3ec00000    # -12.0f

    mul-float/2addr v0, v2

    invoke-direct {p0, p1, v1, v0}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 5985
    :pswitch_1
    sget-object p1, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->JITTER:[F

    const/high16 v2, 0x40900000    # 4.5f

    mul-float/2addr v0, v2

    invoke-direct {p0, p1, v1, v0}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 5981
    :pswitch_2
    sget-object p1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    const/high16 v1, -0x3ed00000    # -11.0f

    invoke-direct {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    .line 5982
    sget-object p1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-direct {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 5977
    :pswitch_3
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setPivotX(F)V

    .line 5978
    sget-object p1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    const v1, 0x3e99999a    # 0.3f

    invoke-direct {p0, p1, v0, v1, v5}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    .line 5961
    :pswitch_4
    sget-object v0, Landroid/view/View;->ROTATION:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    invoke-direct {p0, v0, v1, v2, v4}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    .line 5973
    :pswitch_5
    sget-object p1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->WOBBLE:[F

    const/high16 v2, -0x3f600000    # -5.0f

    mul-float/2addr v0, v2

    invoke-direct {p0, p1, v1, v0}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 5970
    :pswitch_6
    sget-object v0, Landroid/view/View;->ROTATION_Y:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {p0, v0, v1, v2, v4}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    .line 5965
    :pswitch_7
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setPivotY(F)V

    .line 5966
    sget-object p1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    const v1, 0x3ecccccd    # 0.4f

    invoke-direct {p0, p1, v0, v1, v5}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    .line 5967
    sget-object p1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-direct {p0, p1, v0, v1, v5}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    .line 5988
    :pswitch_8
    sget-object p1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    .line 5989
    sget-object p1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->BOUNCY:[F

    invoke-direct {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 6006
    :pswitch_9
    sget-object p1, Landroid/view/View;->ROTATION:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->SWING:[F

    const v1, 0x4428c000    # 675.0f

    invoke-direct {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 6003
    :pswitch_a
    sget-object p1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v1, Ldev/colorcc/Logic$Spring;->WOBBLE:[F

    const v2, -0x4119999a    # -0.45f

    mul-float/2addr v0, v2

    invoke-direct {p0, p1, v1, v0, v4}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    :pswitch_b
    if-eqz p1, :cond_2

    .line 5957
    sget-object p1, Landroid/view/View;->ROTATION:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->WOBBLE:[F

    const/high16 v1, -0x3d4c0000    # -90.0f

    invoke-direct {p0, p1, v0, v1, v4}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    .line 5958
    :cond_2
    sget-object p1, Landroid/view/View;->ROTATION:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->WOBBLE:[F

    const/high16 v1, 0x442f0000    # 700.0f

    invoke-direct {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->push(Landroid/util/Property;[FF)V

    return-void

    .line 5996
    :pswitch_c
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    sget-object v3, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p1, v1, v2, v3}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    invoke-virtual {p1, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 5997
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    sget-object v2, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    sget-object v3, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p1, v1, v2, v3}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    neg-float v0, v0

    invoke-virtual {p1, v0}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 5998
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    sget-object v2, Ldev/colorcc/Logic$Spring;->SNAPPY:[F

    invoke-static {p1, v0, v1, v2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p1

    invoke-virtual {p1, v4}, Ldev/colorcc/Motion$Value;->to(F)V

    .line 5999
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->land:Ljava/lang/Runnable;

    const-wide/16 v0, 0x96

    invoke-virtual {p0, p1, v0, v1}, Ldev/colorcc/Panel$Disc;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 6010
    :pswitch_d
    sget-object p1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    sget-object v0, Ldev/colorcc/Logic$Spring;->WOBBLE:[F

    const/high16 v1, 0x3e800000    # 0.25f

    invoke-direct {p0, p1, v0, v1, v5}, Ldev/colorcc/Panel$Disc;->from(Landroid/util/Property;[FFF)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private push(Landroid/util/Property;[FF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;[FF)V"
        }
    .end annotation

    .line 6137
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    iget-object p0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-static {v0, p0, p1, p2}, Ldev/colorcc/Panel;->access$9100(Ldev/colorcc/Panel;Landroid/view/View;Landroid/util/Property;[F)Ldev/colorcc/Motion$Value;

    move-result-object p0

    invoke-virtual {p0, p3}, Ldev/colorcc/Motion$Value;->kick(F)V

    return-void
.end method

.method private showIcon(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 6217
    iput-object p2, p0, Ldev/colorcc/Panel$Disc;->lastIcon:Ljava/lang/Object;

    .line 6218
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->settleIcon:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 6219
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->pendingStill:[Ljava/lang/Object;

    return-void

    .line 6222
    :cond_0
    iget-object p2, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {p2, p1}, Ldev/colorcc/Panel;->access$9800(Ldev/colorcc/Panel;Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_1

    .line 6223
    invoke-virtual {p0}, Ldev/colorcc/Panel$Disc;->getContext()Landroid/content/Context;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "getDrawable"

    invoke-static {p1, v0, p2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Landroid/graphics/drawable/Drawable;

    :cond_1
    const/4 p1, 0x0

    if-eqz p2, :cond_3

    .line 6229
    instance-of v0, p2, Landroid/graphics/drawable/Animatable;

    if-nez v0, :cond_3

    instance-of v0, p2, Landroid/graphics/drawable/DrawableContainer;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    goto :goto_1

    :cond_3
    :goto_0
    move-object v0, p1

    :goto_1
    if-nez v0, :cond_4

    goto :goto_2

    .line 6230
    :cond_4
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$9900(Ldev/colorcc/Panel;)Landroid/util/LruCache;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    :goto_2
    if-eqz p1, :cond_5

    .line 6232
    iget-object p2, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Disc;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6233
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->stillShown:Landroid/graphics/drawable/Drawable;

    return-void

    :cond_5
    if-eqz p2, :cond_8

    .line 6235
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 6238
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->toLastFrame(Landroid/graphics/drawable/Drawable;)V

    .line 6239
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->maskOf(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_6

    if-eqz v0, :cond_6

    .line 6240
    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$9900(Ldev/colorcc/Panel;)Landroid/util/LruCache;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6241
    :cond_6
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    if-eqz p2, :cond_7

    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Ldev/colorcc/Panel$Disc;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {p1, v1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    :cond_7
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6242
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->stillShown:Landroid/graphics/drawable/Drawable;

    :cond_8
    return-void
.end method

.method private tint(F)V
    .locals 3

    .line 6143
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$3600(Ldev/colorcc/Panel;)Landroid/animation/ArgbEvaluator;

    move-result-object v0

    const v1, 0x3e19999a    # 0.15f

    div-float/2addr p1, v1

    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Ldev/colorcc/Panel$Disc;->accent:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 6144
    iget v0, p0, Ldev/colorcc/Panel$Disc;->lastTint:I

    if-ne p1, v0, :cond_0

    return-void

    .line 6145
    :cond_0
    iput p1, p0, Ldev/colorcc/Panel$Disc;->lastTint:I

    .line 6146
    iget-object p0, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private toLastFrame(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 6088
    instance-of p0, p1, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz p0, :cond_0

    .line 6090
    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 6091
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/AnimationDrawable;->selectDrawable(I)Z

    return-void

    .line 6092
    :cond_0
    instance-of p0, p1, Landroid/graphics/drawable/Animatable;

    if-eqz p0, :cond_1

    .line 6096
    :try_start_0
    const-string p0, "setProgress"

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, p0, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 6105
    :catchall_0
    :try_start_1
    const-string p0, "forceAnimationOnUI"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, p0, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 6109
    :catchall_1
    check-cast p1, Landroid/graphics/drawable/Animatable;

    invoke-interface {p1}, Landroid/graphics/drawable/Animatable;->start()V

    .line 6110
    invoke-interface {p1}, Landroid/graphics/drawable/Animatable;->stop()V

    :cond_1
    return-void
.end method


# virtual methods
.method accent(I)V
    .locals 0

    .line 5921
    iput p1, p0, Ldev/colorcc/Panel$Disc;->accent:I

    const/4 p1, 0x0

    .line 5922
    iput p1, p0, Ldev/colorcc/Panel$Disc;->lastTint:I

    .line 5923
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->tint(F)V

    return-void
.end method

.method synthetic lambda$animateIcon$1$dev-colorcc-Panel$Disc([Ljava/lang/Object;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 6079
    aget-object v0, p1, v0

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-direct {p0, v0, p1}, Ldev/colorcc/Panel$Disc;->showIcon(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$animateIcon$2$dev-colorcc-Panel$Disc(Ldev/colorcc/Panel$Cropped;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 6074
    iput-object v0, p0, Ldev/colorcc/Panel$Disc;->settleIcon:Ljava/lang/Runnable;

    .line 6075
    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eq v1, p1, :cond_0

    return-void

    .line 6077
    :cond_0
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->pendingStill:[Ljava/lang/Object;

    .line 6078
    iput-object v0, p0, Ldev/colorcc/Panel$Disc;->pendingStill:[Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 6079
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Disc$4;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$Disc$4;-><init>(Ldev/colorcc/Panel$Disc;[Ljava/lang/Object;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void

    .line 6080
    :cond_1
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->icon:Landroid/widget/ImageView;

    iget-object p0, p0, Ldev/colorcc/Panel$Disc;->stillShown:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$new$0$dev-colorcc-Panel$Disc(FF)V
    .locals 0

    .line 5914
    iget-object p2, p0, Ldev/colorcc/Panel$Disc;->glass:Ldev/colorcc/Glass;

    invoke-virtual {p2, p1}, Ldev/colorcc/Glass;->setLevel(F)V

    .line 5915
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->tint(F)V

    return-void
.end method

.method synthetic lambda$showLateIcon$3$dev-colorcc-Panel$Disc(Ljava/lang/Object;)V
    .locals 1

    .line 6213
    invoke-static {p1}, Ldev/colorcc/Panel;->access$9400(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ldev/colorcc/Panel$Disc;->showIcon(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method render(Ljava/lang/Object;Z)V
    .locals 9

    .line 6174
    invoke-static {p1}, Ldev/colorcc/Panel;->access$7100(Ljava/lang/Object;)I

    move-result v0

    .line 6175
    invoke-static {p1}, Ldev/colorcc/Panel;->access$9300(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v2, v1

    goto :goto_0

    .line 6178
    :cond_0
    invoke-static {p1}, Ldev/colorcc/Panel;->access$9400(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 6180
    :goto_0
    iget-object v3, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$9500(Ldev/colorcc/Panel;)Z

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_1

    iget v3, p0, Ldev/colorcc/Panel$Disc;->shownState:I

    if-eq v3, v4, :cond_1

    iget v3, p0, Ldev/colorcc/Panel$Disc;->effect:I

    const/16 v7, 0xd

    if-ne v3, v7, :cond_1

    if-eqz p1, :cond_1

    iget-object v3, p0, Ldev/colorcc/Panel$Disc;->lastIcon:Ljava/lang/Object;

    if-eqz v3, :cond_1

    .line 6181
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    move v3, v5

    goto :goto_1

    :cond_1
    move v3, v6

    :goto_1
    if-eqz p1, :cond_4

    .line 6182
    iget-object v7, p0, Ldev/colorcc/Panel$Disc;->lastIcon:Ljava/lang/Object;

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    if-nez p2, :cond_3

    .line 6185
    iget-object v7, p0, Ldev/colorcc/Panel$Disc;->lastIcon:Ljava/lang/Object;

    if-eqz v7, :cond_3

    iget-object v7, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v7}, Ldev/colorcc/Panel;->access$9600(Ldev/colorcc/Panel;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 6186
    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->lateIcon:Ljava/lang/Object;

    if-nez v1, :cond_2

    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$9700(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6187
    :cond_2
    iput-object p1, p0, Ldev/colorcc/Panel$Disc;->lateIcon:Ljava/lang/Object;

    goto :goto_2

    .line 6189
    :cond_3
    iput-object v1, p0, Ldev/colorcc/Panel$Disc;->lateIcon:Ljava/lang/Object;

    .line 6190
    invoke-direct {p0, p1, v2}, Ldev/colorcc/Panel$Disc;->showIcon(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_4
    :goto_2
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    move v7, v1

    goto :goto_3

    :cond_5
    const/4 v7, 0x0

    .line 6195
    :goto_3
    iget-object v8, p0, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    if-eqz p2, :cond_6

    .line 6194
    invoke-virtual {v8, v7}, Ldev/colorcc/Motion$Value;->to(F)V

    goto :goto_4

    .line 6195
    :cond_6
    invoke-virtual {v8, v7}, Ldev/colorcc/Motion$Value;->snap(F)V

    .line 6196
    :goto_4
    iget-object v7, p0, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {v7}, Ldev/colorcc/Motion$Value;->value()F

    move-result v7

    invoke-direct {p0, v7}, Ldev/colorcc/Panel$Disc;->tint(F)V

    .line 6197
    iput-boolean v6, p0, Ldev/colorcc/Panel$Disc;->ownAnimation:Z

    if-nez v3, :cond_9

    if-eqz p2, :cond_c

    .line 6198
    iget p2, p0, Ldev/colorcc/Panel$Disc;->shownState:I

    if-eq p2, v4, :cond_c

    if-ne v0, v2, :cond_7

    move v3, v5

    goto :goto_5

    :cond_7
    move v3, v6

    :goto_5
    if-ne p2, v2, :cond_8

    move p2, v5

    goto :goto_6

    :cond_8
    move p2, v6

    :goto_6
    if-eq v3, p2, :cond_c

    :cond_9
    if-eqz p1, :cond_a

    .line 6200
    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->animateIcon(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    move p1, v5

    goto :goto_7

    :cond_a
    move p1, v6

    :goto_7
    iput-boolean p1, p0, Ldev/colorcc/Panel$Disc;->ownAnimation:Z

    if-nez p1, :cond_c

    if-ne v0, v2, :cond_b

    goto :goto_8

    :cond_b
    move v5, v6

    .line 6201
    :goto_8
    invoke-direct {p0, v5}, Ldev/colorcc/Panel$Disc;->play(Z)V

    .line 6203
    :cond_c
    iput v0, p0, Ldev/colorcc/Panel$Disc;->shownState:I

    if-nez v0, :cond_d

    const v1, 0x3ee66666    # 0.45f

    .line 6206
    :cond_d
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Disc;->setTransitionAlpha(F)V

    return-void
.end method

.method showLateIcon()V
    .locals 3

    .line 6210
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->lateIcon:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 6212
    iput-object v1, p0, Ldev/colorcc/Panel$Disc;->lateIcon:Ljava/lang/Object;

    .line 6213
    iget-object v1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    new-instance v2, Ldev/colorcc/Panel$Disc$3;

    invoke-direct {v2, p0, v0}, Ldev/colorcc/Panel$Disc$3;-><init>(Ldev/colorcc/Panel$Disc;Ljava/lang/Object;)V

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method style(Ljava/lang/String;)V
    .locals 2

    .line 5928
    invoke-static {p1}, Ldev/colorcc/Logic;->effect(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ldev/colorcc/Panel$Disc;->effect:I

    .line 5931
    iget-object v0, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$9000(Ldev/colorcc/Panel;)I

    move-result v0

    const v1, -0xea9a18

    if-nez v0, :cond_0

    invoke-static {p1, v1}, Ldev/colorcc/Logic;->accent(Ljava/lang/String;I)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1, v1}, Ldev/colorcc/Panel;->access$7500(Ldev/colorcc/Panel;I)I

    move-result p1

    :goto_0
    iput p1, p0, Ldev/colorcc/Panel$Disc;->accent:I

    const/4 p1, 0x0

    .line 5932
    iput p1, p0, Ldev/colorcc/Panel$Disc;->lastTint:I

    .line 5933
    iget-object p1, p0, Ldev/colorcc/Panel$Disc;->level:Ldev/colorcc/Motion$Value;

    invoke-virtual {p1}, Ldev/colorcc/Motion$Value;->value()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/colorcc/Panel$Disc;->tint(F)V

    return-void
.end method
