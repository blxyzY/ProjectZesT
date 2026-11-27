.class Ldev/colorcc/Hook$23;
.super Ldev/colorcc/MethodHook;
.source "Hook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Hook;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 776
    invoke-direct {p0}, Ldev/colorcc/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Ldev/colorcc/MethodHook$Param;)V
    .locals 9

    .line 778
    iget-object p0, p1, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    .line 779
    invoke-static {p0}, Ldev/colorcc/Hook;->access$2000(Landroid/view/View;)Z

    move-result v0

    .line 780
    invoke-static {}, Ldev/colorcc/Hook;->access$2100()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_4

    .line 782
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "glassy "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", backdrop "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ldev/colorcc/Glass;->bending()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", hardware "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object v3, v3, v2

    check-cast v3, Landroid/graphics/Canvas;

    .line 783
    invoke-virtual {v3}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", shade "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 784
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object v3

    const-string v4, "?"

    if-nez v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object v3

    invoke-virtual {v3}, Ldev/colorcc/Panel;->showing()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "panel"

    goto :goto_0

    :cond_1
    const-string v3, "notes"

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", under "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 785
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_2

    const-string v3, "none"

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", alpha "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 786
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ldev/colorcc/Hook;->access$2200(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", row alpha "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ldev/colorcc/Hook;->access$2200(F)Ljava/lang/String;

    move-result-object v4

    :cond_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 787
    invoke-static {}, Ldev/colorcc/Hook;->access$2300()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 788
    invoke-static {v1}, Ldev/colorcc/Hook;->access$2302(Ljava/lang/String;)Ljava/lang/String;

    .line 789
    invoke-static {}, Ldev/colorcc/Hook;->access$2110()I

    .line 790
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "notification card drawn: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 796
    :cond_4
    const-string v1, "colorccUnder"

    invoke-static {p0, v1}, Ldev/colorcc/XpHelpers;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v0, :cond_5

    .line 797
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 798
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-static {p0, v1, v3}, Ldev/colorcc/XpHelpers;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 799
    invoke-virtual {p0, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_5
    if-nez v0, :cond_6

    .line 800
    instance-of v5, v3, Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_6

    .line 801
    invoke-static {p0, v1}, Ldev/colorcc/XpHelpers;->removeAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 802
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_6

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_6
    :goto_2
    if-nez v0, :cond_7

    goto/16 :goto_7

    .line 810
    :cond_7
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v1, "mBackgroundNormal"

    invoke-static {v0, v1}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p0, :cond_8

    goto :goto_3

    .line 815
    :cond_8
    invoke-virtual {p1, v4}, Ldev/colorcc/MethodHook$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 818
    :catchall_0
    :goto_3
    const-string v0, "mClipTopAmount"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 819
    const-string v1, "mClipBottomAmount"

    invoke-static {p0, v1}, Ldev/colorcc/XpHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 820
    const-string v3, "getActualHeight"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {p0, v3, v5}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 821
    const-string v5, "mActualWidth"

    invoke-static {p0, v5}, Ldev/colorcc/XpHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-gt v5, v6, :cond_9

    .line 822
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 825
    :cond_9
    sget-boolean v6, Ldev/colorcc/Glass;->dark:Z

    if-eqz v6, :cond_a

    const-string v6, "colorccGlassDark"

    goto :goto_4

    :cond_a
    const-string v6, "colorccGlassLight"

    .line 826
    :goto_4
    invoke-static {p0, v6}, Ldev/colorcc/XpHelpers;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 827
    instance-of v8, v7, Ldev/colorcc/Glass;

    if-eqz v8, :cond_b

    move-object v8, v7

    check-cast v8, Ldev/colorcc/Glass;

    goto :goto_5

    :cond_b
    invoke-static {}, Ldev/colorcc/Hook;->access$2400()Ldev/colorcc/Glass;

    move-result-object v8

    :goto_5
    if-eq v8, v7, :cond_c

    .line 828
    invoke-static {p0, v6, v8}, Ldev/colorcc/XpHelpers;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 830
    :cond_c
    invoke-virtual {v8, p0}, Ldev/colorcc/Glass;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 831
    invoke-virtual {p1, v4}, Ldev/colorcc/MethodHook$Param;->setResult(Ljava/lang/Object;)V

    add-int v4, v0, v1

    if-lt v4, v3, :cond_d

    goto :goto_7

    .line 833
    :cond_d
    iget-object p1, p1, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    aget-object p1, p1, v2

    check-cast p1, Landroid/graphics/Canvas;

    .line 834
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 835
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v6

    sub-int v1, v3, v1

    invoke-virtual {p1, v2, v0, v6, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 836
    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    sub-int/2addr p0, v5

    goto :goto_6

    :cond_e
    move p0, v2

    :goto_6
    add-int/2addr v5, p0

    .line 837
    invoke-virtual {v8, p0, v2, v5, v3}, Ldev/colorcc/Glass;->setBounds(IIII)V

    .line 838
    invoke-virtual {v8, p1}, Ldev/colorcc/Glass;->draw(Landroid/graphics/Canvas;)V

    .line 839
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 842
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    .line 843
    invoke-static {}, Ldev/colorcc/Hook;->access$500()Ldev/colorcc/Panel;

    move-result-object v0

    .line 844
    sget v1, Ldev/colorcc/Glass;->look:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_f

    invoke-static {}, Ldev/colorcc/Glass;->bending()Z

    move-result v1

    if-nez v1, :cond_f

    if-eqz v0, :cond_f

    invoke-static {}, Ldev/colorcc/Hook;->access$2500()J

    move-result-wide v1

    sub-long v1, p0, v1

    const-wide/16 v3, 0x3e8

    cmp-long v1, v1, v3

    if-lez v1, :cond_f

    .line 845
    invoke-static {p0, p1}, Ldev/colorcc/Hook;->access$2502(J)J

    .line 846
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Ldev/colorcc/Hook$23$0;

    invoke-direct {p0, v0}, Ldev/colorcc/Hook$23$0;-><init>(Ldev/colorcc/Panel;)V

    invoke-virtual {v0, p0}, Ldev/colorcc/Panel;->post(Ljava/lang/Runnable;)Z

    :cond_f
    :goto_7
    return-void
.end method
