.class Ldev/flexy/controlcenter/SystemBlur$1;
.super Ljava/lang/Object;
.source "SystemBlur.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/SystemBlur;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 658
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$002(Z)Z

    .line 659
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$100()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$200()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 674
    :cond_0
    :goto_0
    return-void

    .line 661
    :cond_1
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$300()Ljava/lang/Object;

    move-result-object v1

    .line 662
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$400()Ljava/lang/Object;

    move-result-object v2

    .line 663
    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$500()Ljava/lang/reflect/Field;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 665
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$600()Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    const v3, 0x3f7d70a4    # 0.99f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_0

    .line 666
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$500()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    if-gtz v1, :cond_2

    const/4 v0, 0x1

    .line 667
    :cond_2
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$700()Z

    move-result v1

    if-eq v0, v1, :cond_0

    .line 668
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$702(Z)Z

    .line 669
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$800()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 671
    :catch_0
    move-exception v0

    .line 672
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$900(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
