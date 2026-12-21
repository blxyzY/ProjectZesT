.class Ldev/flexy/controlcenter/MotionCues$14;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->apply()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 222
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->mode()I

    move-result v0

    .line 223
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$100()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 224
    :goto_0
    if-eqz v1, :cond_2

    if-eq v0, v3, :cond_1

    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$300()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    move v2, v3

    .line 225
    :cond_2
    if-eqz v1, :cond_3

    .line 226
    invoke-static {v2}, Ldev/flexy/controlcenter/MotionCues;->access$400(Z)V

    goto :goto_1

    .line 228
    :cond_3
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$500()V

    .line 230
    :goto_1
    if-eqz v2, :cond_4

    .line 231
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$600()V

    goto :goto_2

    .line 233
    :cond_4
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$700()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    :goto_2
    goto :goto_3

    .line 235
    :catchall_0
    move-exception v0

    .line 236
    const-string v1, "motion cues: apply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 238
    :goto_3
    return-void
.end method
