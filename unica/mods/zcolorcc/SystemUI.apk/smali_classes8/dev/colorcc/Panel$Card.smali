.class final Ldev/colorcc/Panel$Card;
.super Landroid/widget/LinearLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Card"
.end annotation


# instance fields
.field private body:Ldev/colorcc/Panel$Body;

.field final disc:Ldev/colorcc/Panel$Disc;

.field final glass:Ldev/colorcc/Glass;

.field private lastState:I

.field final sub:Landroid/widget/TextView;

.field private final texts:Landroid/widget/LinearLayout;

.field final synthetic this$0:Ldev/colorcc/Panel;

.field final title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 7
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

    .line 6256
    iput-object p1, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    .line 6257
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 6254
    iput v0, p0, Ldev/colorcc/Panel$Card;->lastState:I

    .line 6259
    new-instance v1, Ldev/colorcc/Glass;

    const v5, 0x3e3851ec    # 0.18f

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v2, -0x40800000    # -1.0f

    const v3, 0x1affffff

    const v4, 0x1affffff

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    iput-object v1, p0, Ldev/colorcc/Panel$Card;->glass:Ldev/colorcc/Glass;

    .line 6260
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Card;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 6261
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Card;->setOrientation(I)V

    const/16 v2, 0x10

    .line 6262
    invoke-virtual {p0, v2}, Ldev/colorcc/Panel$Card;->setGravity(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 6264
    invoke-static {p1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    invoke-virtual {p0, v2, v1, v3, v1}, Ldev/colorcc/Panel$Card;->setPadding(IIII)V

    const/4 v2, 0x1

    .line 6265
    invoke-virtual {p0, v2}, Ldev/colorcc/Panel$Card;->setClickable(Z)V

    .line 6266
    new-instance v3, Ldev/colorcc/Panel$Disc;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p1, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    invoke-direct {v3, p1, p2, v4}, Ldev/colorcc/Panel$Disc;-><init>(Ldev/colorcc/Panel;Landroid/content/Context;I)V

    iput-object v3, p0, Ldev/colorcc/Panel$Card;->disc:Ldev/colorcc/Panel$Disc;

    .line 6267
    invoke-virtual {v3, v1}, Ldev/colorcc/Panel$Disc;->setClickable(Z)V

    .line 6268
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v6

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Ldev/colorcc/Panel$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6269
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/colorcc/Panel$Card;->texts:Landroid/widget/LinearLayout;

    .line 6270
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41480000    # 12.5f

    const/4 v5, 0x2

    .line 6272
    invoke-static {p1, p2, v4, v0, v5}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$Card;->title:Landroid/widget/TextView;

    const/high16 v4, 0x41280000    # 10.5f

    const v5, -0x4c000001

    .line 6273
    invoke-static {p1, p2, v4, v5, v2}, Ldev/colorcc/Panel;->access$6200(Ldev/colorcc/Panel;Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Ldev/colorcc/Panel$Card;->sub:Landroid/widget/TextView;

    .line 6275
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 6276
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/16 v2, 0x8

    .line 6277
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 6278
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 6279
    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 6280
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v0, 0x41100000    # 9.0f

    .line 6281
    invoke-static {p1, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 6282
    invoke-virtual {p0, v3, p2}, Ldev/colorcc/Panel$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$8902(Ldev/colorcc/Panel$Card;Ldev/colorcc/Panel$Body;)Ldev/colorcc/Panel$Body;
    .locals 0

    .line 6247
    iput-object p1, p0, Ldev/colorcc/Panel$Card;->body:Ldev/colorcc/Panel$Body;

    return-object p1
.end method


# virtual methods
.method bind(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 6305
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Card;->setVisibility(I)V

    .line 6306
    iget-object v0, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, p0, p1}, Ldev/colorcc/Panel;->access$10000(Ldev/colorcc/Panel;Landroid/view/View;Ljava/lang/Object;)V

    .line 6307
    iget-object v0, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Card$0;

    invoke-direct {v1, p0, p1}, Ldev/colorcc/Panel$Card$0;-><init>(Ldev/colorcc/Panel$Card;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    const/4 v0, -0x1

    .line 6308
    iput v0, p0, Ldev/colorcc/Panel$Card;->lastState:I

    .line 6309
    iget-object v0, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    new-instance v1, Ldev/colorcc/Panel$Card$1;

    invoke-direct {v1, p0}, Ldev/colorcc/Panel$Card$1;-><init>(Ldev/colorcc/Panel$Card;)V

    invoke-static {v0, p1, v1}, Ldev/colorcc/Panel;->access$10100(Ldev/colorcc/Panel;Ljava/lang/Object;Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$bind$0$dev-colorcc-Panel$Card(Ljava/lang/Object;)V
    .locals 2

    .line 6307
    iget-object p0, p0, Ldev/colorcc/Panel$Card;->disc:Ldev/colorcc/Panel$Disc;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getTileSpec"

    invoke-static {p1, v1, v0}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Disc;->style(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$bind$1$dev-colorcc-Panel$Card(Ljava/lang/Object;)V
    .locals 7

    .line 6310
    invoke-static {p1}, Ldev/colorcc/Panel;->access$7100(Ljava/lang/Object;)I

    move-result v0

    .line 6311
    iget v1, p0, Ldev/colorcc/Panel$Card;->lastState:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    if-eq v1, v0, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    .line 6312
    :goto_0
    iput v0, p0, Ldev/colorcc/Panel$Card;->lastState:I

    .line 6313
    iget-object v2, p0, Ldev/colorcc/Panel$Card;->title:Landroid/widget/TextView;

    const-string v5, "label"

    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v2, v6}, Ldev/colorcc/Panel;->access$10300(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 6314
    iget-object v2, p0, Ldev/colorcc/Panel$Card;->sub:Landroid/widget/TextView;

    const-string v6, "secondaryLabel"

    invoke-static {p1, v6}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v2, v6}, Ldev/colorcc/Panel;->access$10300(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 6316
    iget-object v2, p0, Ldev/colorcc/Panel$Card;->sub:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/16 v6, 0x8

    goto :goto_1

    :cond_1
    move v6, v4

    :goto_1
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v1, :cond_2

    .line 6318
    iget-object v1, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$9500(Ldev/colorcc/Panel;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    .line 6319
    :goto_2
    iget-object v1, p0, Ldev/colorcc/Panel$Card;->disc:Ldev/colorcc/Panel$Disc;

    invoke-virtual {v1, p1, v3}, Ldev/colorcc/Panel$Disc;->render(Ljava/lang/Object;Z)V

    if-eqz v3, :cond_4

    .line 6321
    iget-object v1, p0, Ldev/colorcc/Panel$Card;->body:Ldev/colorcc/Panel$Body;

    if-nez v1, :cond_3

    iget-object v1, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1, p0}, Ldev/colorcc/Panel;->access$2700(Ldev/colorcc/Panel;Landroid/view/View;)Ldev/colorcc/Panel$Body;

    move-result-object v1

    iput-object v1, p0, Ldev/colorcc/Panel$Card;->body:Ldev/colorcc/Panel$Body;

    .line 6323
    :cond_3
    iget-object v1, p0, Ldev/colorcc/Panel$Card;->body:Ldev/colorcc/Panel$Body;

    if-eqz v1, :cond_4

    iget-object v1, p0, Ldev/colorcc/Panel$Card;->disc:Ldev/colorcc/Panel$Disc;

    iget-boolean v1, v1, Ldev/colorcc/Panel$Disc;->ownAnimation:Z

    if-nez v1, :cond_4

    iget-object v1, p0, Ldev/colorcc/Panel$Card;->body:Ldev/colorcc/Panel$Body;

    iget-object v1, v1, Ldev/colorcc/Panel$Body;->press:Ldev/colorcc/Motion$Value;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-virtual {v1, v2}, Ldev/colorcc/Motion$Value;->kick(F)V

    .line 6325
    :cond_4
    invoke-static {p1, v5}, Ldev/colorcc/Panel;->access$10200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Card;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 6326
    iget-object p1, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    const-string v0, "on"

    goto :goto_3

    :cond_5
    const-string v0, "off"

    :goto_3
    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ldev/colorcc/Panel;->word(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Card;->setStateDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method shape(II)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    if-nez p1, :cond_1

    if-le p2, v1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v0

    .line 6291
    :goto_1
    iget-object p2, p0, Ldev/colorcc/Panel$Card;->texts:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    const/16 v2, 0x8

    goto :goto_2

    :cond_2
    move v2, v0

    :goto_2
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz p1, :cond_3

    const/4 p2, 0x0

    goto :goto_3

    .line 6292
    :cond_3
    iget-object p2, p0, Ldev/colorcc/Panel$Card;->glass:Ldev/colorcc/Glass;

    :goto_3
    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$Card;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6293
    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Card;->setOrientation(I)V

    if-eqz v1, :cond_4

    const p2, 0x800013

    goto :goto_4

    :cond_4
    const/16 p2, 0x10

    .line 6294
    :goto_4
    invoke-virtual {p0, p2}, Ldev/colorcc/Panel$Card;->setGravity(I)V

    const/high16 p2, 0x41800000    # 16.0f

    const/high16 v2, 0x41200000    # 10.0f

    if-eqz p1, :cond_5

    move v3, v0

    goto :goto_6

    .line 6295
    :cond_5
    iget-object v3, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    if-eqz v1, :cond_6

    move v4, p2

    goto :goto_5

    :cond_6
    move v4, v2

    :goto_5
    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    :goto_6
    if-eqz p1, :cond_7

    move p2, v0

    goto :goto_8

    :cond_7
    iget-object v4, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    if-eqz v1, :cond_8

    goto :goto_7

    :cond_8
    const/high16 p2, 0x41700000    # 15.0f

    :goto_7
    invoke-static {v4, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p2

    :goto_8
    invoke-virtual {p0, v3, v0, p2, v0}, Ldev/colorcc/Panel$Card;->setPadding(IIII)V

    const/4 p2, -0x1

    if-eqz p1, :cond_9

    move p1, p2

    goto :goto_9

    .line 6296
    :cond_9
    iget-object p1, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    const/high16 v3, 0x42280000    # 42.0f

    invoke-static {p1, v3}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    .line 6297
    :goto_9
    iget-object v3, p0, Ldev/colorcc/Panel$Card;->disc:Ldev/colorcc/Panel$Disc;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Ldev/colorcc/Panel$Disc;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, -0x2

    if-eqz v1, :cond_a

    .line 6298
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto :goto_a

    :cond_a
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v0, p1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v0, p2

    .line 6300
    :goto_a
    iget-object p1, p0, Ldev/colorcc/Panel$Card;->this$0:Ldev/colorcc/Panel;

    if-eqz v1, :cond_b

    .line 6299
    invoke-static {p1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    goto :goto_b

    :cond_b
    const/high16 p2, 0x41100000    # 9.0f

    .line 6300
    invoke-static {p1, p2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 6301
    :goto_b
    iget-object p0, p0, Ldev/colorcc/Panel$Card;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
