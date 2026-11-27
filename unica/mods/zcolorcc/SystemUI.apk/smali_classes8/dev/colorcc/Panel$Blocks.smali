.class final Ldev/colorcc/Panel$Blocks;
.super Landroid/view/ViewGroup;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Blocks"
.end annotation


# instance fields
.field private order:Ljava/lang/String;

.field private spans:[[I

.field private spots:[[I

.field final synthetic this$0:Ldev/colorcc/Panel;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel;Landroid/content/Context;)V
    .locals 2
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

    .line 848
    iput-object p1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    .line 849
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 844
    const-string p1, ""

    iput-object p1, p0, Ldev/colorcc/Panel$Blocks;->order:Ljava/lang/String;

    const/4 p1, 0x0

    .line 845
    new-array p2, p1, [[I

    iput-object p2, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    const/4 p2, 0x2

    .line 846
    new-array v0, p2, [I

    const/4 v1, 0x1

    aput p1, v0, v1

    aput p2, v0, p1

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[I

    iput-object p2, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    .line 850
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Blocks;->setClipChildren(Z)V

    return-void
.end method

.method private edge(II)I
    .locals 1

    .line 958
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p0, v0}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    add-int/2addr p2, p0

    mul-int/2addr p1, p2

    int-to-float p0, p1

    const/high16 p1, 0x40800000    # 4.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private rowTop(I)I
    .locals 6

    .line 984
    iget-object v0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v1, 0x427c0000    # 63.0f

    invoke-static {v0, v1}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$2600(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {p0, v1}, Ldev/colorcc/Panel$Blocks;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 985
    iget-object v3, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length v4, v3

    if-ge v1, v4, :cond_1

    aget-object v3, v3, v1

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v5, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v4, v5, v4

    aget v1, v4, v1

    add-int/2addr v3, v1

    if-ge p1, v3, :cond_0

    goto :goto_0

    :cond_0
    mul-int/2addr p1, v0

    mul-int/2addr v1, v0

    .line 986
    iget-object v0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2400(Ldev/colorcc/Panel;)I

    move-result v0

    iget-object v3, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v3}, Ldev/colorcc/Panel;->access$2500(Ldev/colorcc/Panel;)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v3

    mul-int/2addr v0, v3

    sub-int/2addr v1, v0

    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result p0

    sub-int/2addr v1, p0

    sub-int/2addr p1, v1

    return p1

    :cond_1
    :goto_0
    mul-int/2addr p1, v0

    return p1
.end method

.method private viewOf(C)Landroid/view/View;
    .locals 1

    const/16 v0, 0x62

    if-eq p1, v0, :cond_5

    const/16 v0, 0x73

    if-eq p1, v0, :cond_4

    const/16 v0, 0x6c

    if-eq p1, v0, :cond_3

    const/16 v0, 0x6d

    if-eq p1, v0, :cond_2

    const/16 v0, 0x76

    if-eq p1, v0, :cond_1

    .line 947
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/16 v0, 0x77

    if-eq p1, v0, :cond_0

    .line 953
    invoke-static {p0}, Ldev/colorcc/Panel;->access$3500(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Card;

    move-result-object p0

    return-object p0

    .line 947
    :cond_0
    invoke-static {p0}, Ldev/colorcc/Panel;->access$2900(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Card;

    move-result-object p0

    return-object p0

    .line 951
    :cond_1
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$3300(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0

    .line 949
    :cond_2
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$3100(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$MediaCard;

    move-result-object p0

    return-object p0

    .line 950
    :cond_3
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$3200(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0

    .line 952
    :cond_4
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$3400(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$RingerPill;

    move-result-object p0

    return-object p0

    .line 948
    :cond_5
    iget-object p0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p0}, Ldev/colorcc/Panel;->access$3000(Ldev/colorcc/Panel;)Ldev/colorcc/Panel$Card;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method arrange(Ljava/lang/String;)V
    .locals 14

    .line 854
    iget-object v0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2000(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ldev/colorcc/Logic;->sizes(Ljava/lang/String;Ljava/lang/String;)[[I

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    .line 855
    iget-object v0, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0}, Ldev/colorcc/Panel;->access$2000(Ldev/colorcc/Panel;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {v0, p1, v1}, Ldev/colorcc/Logic;->spots(Ljava/lang/String;Ljava/lang/String;I)[[I

    move-result-object v0

    iput-object v0, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    const/16 v0, 0x67

    .line 858
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ltz v1, :cond_2

    .line 861
    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    aget-object v4, v4, v1

    aget v4, v4, v3

    .line 862
    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 863
    invoke-interface {v5, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 864
    iget-object v6, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length v7, v6

    sub-int/2addr v7, v3

    new-array v7, v7, [I

    array-length v6, v6

    sub-int/2addr v6, v3

    new-array v6, v6, [I

    filled-new-array {v7, v6}, [[I

    move-result-object v6

    move v7, v2

    move v8, v7

    .line 865
    :goto_0
    iget-object v9, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length v9, v9

    if-ge v7, v9, :cond_1

    if-ne v7, v1, :cond_0

    goto :goto_1

    .line 867
    :cond_0
    aget-object v9, v6, v2

    iget-object v10, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v11, v10, v2

    aget v11, v11, v7

    aput v11, v9, v8

    .line 868
    aget-object v9, v6, v3

    add-int/lit8 v11, v8, 0x1

    aget-object v10, v10, v3

    aget v10, v10, v7

    aput v10, v9, v8

    move v8, v11

    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 870
    :cond_1
    iput-object v6, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    .line 872
    new-array v6, v2, [[I

    invoke-interface {v5, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[I

    iput-object v5, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    .line 873
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    const v4, 0x7fffffff

    .line 875
    :goto_2
    iput-object p1, p0, Ldev/colorcc/Panel$Blocks;->order:Ljava/lang/String;

    .line 876
    invoke-virtual {p0}, Ldev/colorcc/Panel$Blocks;->removeAllViews()V

    move v5, v2

    .line 877
    :goto_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 878
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 879
    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    invoke-direct {p0, v6}, Ldev/colorcc/Panel$Blocks;->viewOf(C)Landroid/view/View;

    move-result-object v6

    .line 881
    instance-of v7, v6, Ldev/colorcc/Panel$Card;

    if-eqz v7, :cond_3

    move-object v7, v6

    check-cast v7, Ldev/colorcc/Panel$Card;

    iget-object v8, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v9, v8, v2

    aget v9, v9, v5

    aget-object v8, v8, v3

    aget v8, v8, v5

    invoke-virtual {v7, v9, v8}, Ldev/colorcc/Panel$Card;->shape(II)V

    .line 882
    :cond_3
    invoke-virtual {p0, v6}, Ldev/colorcc/Panel$Blocks;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 884
    :cond_4
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length p1, p1

    .line 887
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$2100(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 888
    iget-object v6, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v6}, Ldev/colorcc/Panel;->access$2200(Ldev/colorcc/Panel;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-nez v6, :cond_5

    goto :goto_4

    .line 890
    :cond_5
    iget-object v7, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length v11, v7

    add-int/lit8 v8, v11, 0x1

    .line 891
    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, [[I

    .line 892
    iget-object v7, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v7, v7, v2

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v7

    iget-object v9, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v9, v9, v3

    invoke-static {v9, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v8

    filled-new-array {v7, v8}, [[I

    move-result-object v7

    .line 893
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    invoke-static {v8}, Ldev/colorcc/Logic;->pinSize([I)[I

    move-result-object v8

    .line 894
    aget-object v9, v7, v2

    aget v12, v8, v2

    aput v12, v9, v11

    .line 895
    aget-object v9, v7, v3

    aget v12, v8, v3

    aput v12, v9, v11

    .line 896
    instance-of v9, v6, Ldev/colorcc/Panel$Card;

    if-eqz v9, :cond_6

    move-object v9, v6

    check-cast v9, Ldev/colorcc/Panel$Card;

    aget v12, v8, v2

    aget v8, v8, v3

    invoke-virtual {v9, v12, v8}, Ldev/colorcc/Panel$Card;->shape(II)V

    .line 897
    :cond_6
    aget-object v8, v7, v2

    aget-object v9, v7, v3

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v12, v5

    check-cast v12, [I

    const/4 v13, 0x4

    invoke-static/range {v8 .. v13}, Ldev/colorcc/Logic;->nearest([I[I[[II[II)[I

    move-result-object v5

    aput-object v5, v10, v11

    .line 898
    iput-object v10, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    .line 899
    iput-object v7, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    .line 900
    invoke-virtual {p0, v6}, Ldev/colorcc/Panel$Blocks;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_7
    if-ltz v1, :cond_8

    .line 903
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v1, v1, v3

    invoke-static {p1, v1, v4}, Ldev/colorcc/Logic;->liftWith([[I[II)[[I

    move-result-object p1

    .line 904
    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length v4, v1

    aget-object v4, p1, v4

    aget v4, v4, v3

    .line 905
    array-length v1, v1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    .line 908
    :cond_8
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$2300(Ldev/colorcc/Panel;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 911
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length p1, p1

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$2400(Ldev/colorcc/Panel;)I

    move-result v1

    iget-object v5, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v5}, Ldev/colorcc/Panel;->access$2500(Ldev/colorcc/Panel;)I

    move-result v5

    mul-int/2addr v1, v5

    add-int/lit8 v1, v1, 0xe

    int-to-float v1, v1

    const/high16 v5, 0x429a0000    # 77.0f

    div-float/2addr v1, v5

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v1, v5

    .line 912
    iget-object v5, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    iget-object v6, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v6, v6, v3

    invoke-static {v5, v6, v4}, Ldev/colorcc/Logic;->tilesRow([[I[II)I

    move-result v4

    .line 913
    iget-object v5, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    invoke-static {v5, v4, v1}, Ldev/colorcc/Logic;->below([[III)[[I

    move-result-object v5

    iput-object v5, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    add-int/lit8 v6, p1, 0x1

    .line 914
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[I

    iput-object v5, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    .line 915
    filled-new-array {v2, v4}, [I

    move-result-object v7

    aput-object v7, v5, p1

    .line 916
    iget-object v5, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v5, v5, v2

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    iget-object v7, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v7, v7, v3

    invoke-static {v7, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v6

    filled-new-array {v5, v6}, [[I

    move-result-object v5

    iput-object v5, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    .line 917
    aget-object v5, v5, v2

    invoke-static {v0}, Ldev/colorcc/Logic;->spanW(C)I

    move-result v0

    aput v0, v5, p1

    .line 918
    iget-object v0, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v0, v0, v3

    aput v1, v0, p1

    .line 919
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$2600(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Blocks;->addView(Landroid/view/View;)V

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x3

    goto :goto_5

    :cond_9
    const/16 v4, 0xb

    :goto_5
    move p1, v2

    .line 924
    :goto_6
    invoke-virtual {p0}, Ldev/colorcc/Panel$Blocks;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_e

    .line 925
    invoke-virtual {p0, p1}, Ldev/colorcc/Panel$Blocks;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 926
    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$2600(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-ne v0, v1, :cond_a

    goto :goto_8

    .line 927
    :cond_a
    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    aget-object v1, v1, p1

    aget v5, v1, v3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x3

    aget v1, v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v5, v1

    .line 928
    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1, v0}, Ldev/colorcc/Panel;->access$2700(Ldev/colorcc/Panel;Landroid/view/View;)Ldev/colorcc/Panel$Body;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 930
    iput v5, v1, Ldev/colorcc/Panel$Body;->order:I

    neg-int v1, v5

    int-to-float v1, v1

    .line 931
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V

    .line 933
    :cond_b
    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$1000(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/colorcc/Panel$Body;

    .line 934
    iget-object v7, v6, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    if-ne v7, v0, :cond_c

    iput v5, v6, Ldev/colorcc/Panel$Body;->order:I

    goto :goto_7

    :cond_d
    :goto_8
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    .line 938
    :cond_e
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1}, Ldev/colorcc/Panel;->access$1000(Ldev/colorcc/Panel;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/colorcc/Panel$Body;

    .line 939
    iget-object v1, v0, Ldev/colorcc/Panel$Body;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_f

    iget v1, v0, Ldev/colorcc/Panel$Body;->order:I

    iget-object v2, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$2800(Ldev/colorcc/Panel;)I

    move-result v2

    sub-int v2, v4, v2

    add-int/2addr v1, v2

    iput v1, v0, Ldev/colorcc/Panel$Body;->order:I

    goto :goto_9

    .line 941
    :cond_10
    iget-object p1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {p1, v4}, Ldev/colorcc/Panel;->access$2802(Ldev/colorcc/Panel;I)I

    .line 942
    invoke-virtual {p0}, Ldev/colorcc/Panel$Blocks;->requestLayout()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 4

    const/4 p1, 0x0

    move p3, p1

    .line 990
    :goto_0
    iget-object p5, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length p5, p5

    if-ge p3, p5, :cond_1

    .line 991
    invoke-virtual {p0, p3}, Ldev/colorcc/Panel$Blocks;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 992
    iget-object v0, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    aget-object v0, v0, p3

    aget v0, v0, p1

    sub-int v1, p4, p2

    invoke-direct {p0, v0, v1}, Ldev/colorcc/Panel$Blocks;->edge(II)I

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v1}, Ldev/colorcc/Panel;->access$2600(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-ne p5, v1, :cond_0

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v1

    goto :goto_1

    :cond_0
    move v1, p1

    :goto_1
    sub-int/2addr v0, v1

    iget-object v1, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    aget-object v1, v1, p3

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-direct {p0, v1}, Ldev/colorcc/Panel$Blocks;->rowTop(I)I

    move-result v1

    .line 993
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {p5, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    .line 962
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/4 p2, 0x0

    move v0, p2

    move v1, v0

    .line 963
    :goto_0
    iget-object v2, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 964
    aget-object v2, v2, v0

    aget v2, v2, p2

    .line 965
    iget-object v3, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v3, v3, p2

    aget v3, v3, v0

    add-int/2addr v3, v2

    invoke-direct {p0, v3, p1}, Ldev/colorcc/Panel$Blocks;->edge(II)I

    move-result v3

    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-direct {p0, v2, p1}, Ldev/colorcc/Panel$Blocks;->edge(II)I

    move-result v2

    sub-int/2addr v3, v2

    .line 967
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Blocks;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$2600(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v4

    if-ne v2, v4, :cond_0

    iget-object v2, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v2, v4}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v3, v2

    .line 968
    :cond_0
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Blocks;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$2600(Ldev/colorcc/Panel;)Landroid/widget/FrameLayout;

    move-result-object v4

    const/4 v6, 0x1

    if-ne v2, v4, :cond_1

    iget-object v2, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v2}, Ldev/colorcc/Panel;->access$2400(Ldev/colorcc/Panel;)I

    move-result v2

    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v4}, Ldev/colorcc/Panel;->access$2500(Ldev/colorcc/Panel;)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v4, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    mul-int/2addr v2, v4

    goto :goto_1

    .line 969
    :cond_1
    iget-object v2, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v2, v2, v6

    aget v2, v2, v0

    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    const/high16 v7, 0x427c0000    # 63.0f

    invoke-static {v4, v7}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v4

    mul-int/2addr v2, v4

    iget-object v4, p0, Ldev/colorcc/Panel$Blocks;->spans:[[I

    aget-object v4, v4, v6

    aget v4, v4, v0

    sub-int/2addr v4, v6

    iget-object v7, p0, Ldev/colorcc/Panel$Blocks;->this$0:Ldev/colorcc/Panel;

    invoke-static {v7, v5}, Ldev/colorcc/Panel;->access$1900(Ldev/colorcc/Panel;F)I

    move-result v5

    mul-int/2addr v4, v5

    add-int/2addr v2, v4

    .line 970
    :goto_1
    invoke-virtual {p0, v0}, Ldev/colorcc/Panel$Blocks;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v3, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 971
    invoke-static {v2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 970
    invoke-virtual {v4, v3, v5}, Landroid/view/View;->measure(II)V

    .line 974
    iget-object v3, p0, Ldev/colorcc/Panel$Blocks;->spots:[[I

    aget-object v3, v3, v0

    aget v3, v3, v6

    invoke-direct {p0, v3}, Ldev/colorcc/Panel$Blocks;->rowTop(I)I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 976
    :cond_2
    invoke-virtual {p0, p1, v1}, Ldev/colorcc/Panel$Blocks;->setMeasuredDimension(II)V

    return-void
.end method
