.class Ldev/colorcc/Panel$Editor$2;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/colorcc/Panel$Editor;->fill(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field next:I

.field final synthetic this$1:Ldev/colorcc/Panel$Editor;

.field final synthetic val$extra:Ljava/util/List;

.field final synthetic val$fill:I

.field final synthetic val$host:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldev/colorcc/Panel$Editor;ILjava/util/List;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 8084
    iput-object p1, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    iput p2, p0, Ldev/colorcc/Panel$Editor$2;->val$fill:I

    iput-object p3, p0, Ldev/colorcc/Panel$Editor$2;->val$extra:Ljava/util/List;

    iput-object p4, p0, Ldev/colorcc/Panel$Editor$2;->val$host:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$dev-colorcc-Panel$Editor$2()V
    .locals 1

    .line 8093
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object v0, v0, Ldev/colorcc/Panel$Editor;->this$0:Ldev/colorcc/Panel;

    invoke-static {v0, p0}, Ldev/colorcc/Panel;->access$400(Ldev/colorcc/Panel;Ljava/lang/Runnable;)V

    return-void
.end method

.method public run()V
    .locals 6

    .line 8087
    iget v0, p0, Ldev/colorcc/Panel$Editor$2;->val$fill:I

    iget-object v1, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {v1}, Ldev/colorcc/Panel$Editor;->access$13600(Ldev/colorcc/Panel$Editor;)I

    move-result v1

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {v0}, Ldev/colorcc/Panel$Editor;->access$4100(Ldev/colorcc/Panel$Editor;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 8088
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 8089
    :cond_1
    :goto_0
    iget v2, p0, Ldev/colorcc/Panel$Editor$2;->next:I

    iget-object v3, p0, Ldev/colorcc/Panel$Editor$2;->val$extra:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x8

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    .line 8090
    iget-object v2, p0, Ldev/colorcc/Panel$Editor$2;->val$extra:Ljava/util/List;

    iget v3, p0, Ldev/colorcc/Panel$Editor$2;->next:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Ldev/colorcc/Panel$Editor$2;->next:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 8091
    iget-object v3, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    iget-object v4, p0, Ldev/colorcc/Panel$Editor$2;->val$host:Ljava/lang/Object;

    invoke-static {v3, v4, v2}, Ldev/colorcc/Panel$Editor;->access$13700(Ldev/colorcc/Panel$Editor;Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {v3, v2}, Ldev/colorcc/Panel$Editor;->access$13800(Ldev/colorcc/Panel$Editor;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    invoke-static {v3}, Ldev/colorcc/Panel$Editor;->access$13900(Ldev/colorcc/Panel$Editor;)Ldev/colorcc/Panel$TileGrid;

    move-result-object v4

    invoke-static {v3, v4, v2}, Ldev/colorcc/Panel$Editor;->access$14000(Ldev/colorcc/Panel$Editor;Ldev/colorcc/Panel$TileGrid;Ljava/lang/String;)V

    goto :goto_0

    .line 8093
    :cond_2
    iget v0, p0, Ldev/colorcc/Panel$Editor$2;->next:I

    iget-object v1, p0, Ldev/colorcc/Panel$Editor$2;->val$extra:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 8094
    iget-object v2, p0, Ldev/colorcc/Panel$Editor$2;->this$1:Ldev/colorcc/Panel$Editor;

    if-ge v0, v1, :cond_3

    .line 8093
    new-instance v0, Ldev/colorcc/Panel$Editor$2$0;

    invoke-direct {v0, p0}, Ldev/colorcc/Panel$Editor$2$0;-><init>(Ldev/colorcc/Panel$Editor$2;)V

    invoke-virtual {v2, v0}, Ldev/colorcc/Panel$Editor;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    .line 8094
    :cond_3
    invoke-static {v2}, Ldev/colorcc/Panel$Editor;->access$14100(Ldev/colorcc/Panel$Editor;)V

    :cond_4
    :goto_1
    return-void
.end method
