.class Ldev/flexy/controlcenter/PageTick$3$1;
.super Ljava/lang/Object;
.source "PageTick.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PageTick$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/PageTick$3;

.field final synthetic val$got:[I


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/PageTick$3;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 202
    iput-object p1, p0, Ldev/flexy/controlcenter/PageTick$3$1;->this$0:Ldev/flexy/controlcenter/PageTick$3;

    iput-object p2, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 205
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$502(Z)Z

    .line 206
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    aget v0, v0, v2

    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$102(I)I

    .line 207
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    const/4 v3, 0x2

    aget v0, v0, v3

    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$202(I)I

    .line 208
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    const/4 v3, 0x3

    aget v0, v0, v3

    if-eqz v0, :cond_1

    move v1, v2

    :cond_1
    invoke-static {v1}, Ldev/flexy/controlcenter/PageTick;->access$602(Z)Z

    .line 209
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$100()I

    move-result v0

    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$200()I

    move-result v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/PageTick;->make(II)Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$702(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect;

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page tick: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$500()Z

    move-result v1

    const-string v2, "on"

    const-string v3, "off"

    if-eqz v1, :cond_2

    move-object v1, v2

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", feel "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$100()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 211
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$200()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " %, touch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$600()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    move-object v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 212
    return-void
.end method
