.class Ldev/flexy/controlcenter/ZestCcExtras$4;
.super Ljava/lang/Object;
.source "ZestCcExtras.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ZestCcExtras;->handleNotifGestures(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cardKey:Ljava/lang/String;

.field final synthetic val$isLand:Z

.field final synthetic val$notifCenter:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 935
    iput-object p1, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    iput-object p2, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$cardKey:Ljava/lang/String;

    iput-boolean p3, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$isLand:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 938
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfputsPendingLongPress(Ljava/lang/Runnable;)V

    .line 939
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcTracking()Z

    move-result v1

    if-eqz v1, :cond_a5

    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcDraggingStack()Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_a5

    .line 941
    :cond_12
    :try_start_12
    iget-object v1, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$smensureNotifFields(Ljava/lang/Class;)V

    .line 943
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcLongPressField()Ljava/lang/reflect/Field;

    move-result-object v1

    if-eqz v1, :cond_3f

    .line 944
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcLongPressField()Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object v2, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 945
    instance-of v2, v1, Ljava/lang/Runnable;

    if-eqz v2, :cond_36

    .line 946
    iget-object v2, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v2, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 948
    :cond_36
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcLongPressField()Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object v2, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 950
    :cond_3f
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcLongFiredField()Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4f

    .line 951
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcLongFiredField()Ljava/lang/reflect/Field;

    move-result-object v0

    iget-object v2, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 953
    :cond_4f
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcEndTouchMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_61

    .line 954
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNcEndTouchMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 956
    :cond_61
    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsExpandedField()Ljava/lang/reflect/Field;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 957
    if-eqz v0, :cond_a2

    .line 958
    iget-object v3, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$cardKey:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3
    :try_end_75
    .catchall {:try_start_12 .. :try_end_75} :catchall_a3

    .line 959
    iget-object v4, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$cardKey:Ljava/lang/String;

    .line 958
    if-eqz v3, :cond_7d

    :try_start_79
    invoke-interface {v0, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_80

    .line 959
    :cond_7d
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 960
    :goto_80
    invoke-static {v1}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfputsLongPressFired(Z)V

    .line 961
    invoke-static {v1}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfputsNcConsumed(Z)V
    :try_end_86
    .catchall {:try_start_79 .. :try_end_86} :catchall_a3

    .line 962
    :try_start_86
    iget-object v0, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_8b
    .catchall {:try_start_86 .. :try_end_8b} :catchall_8c

    goto :goto_8d

    :catchall_8c
    move-exception v0

    .line 963
    :goto_8d
    :try_start_8d
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$isLand:Z

    if-nez v0, :cond_9d

    invoke-static {}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$sfgetsNotifStacked()Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$smanimateStackState(Landroid/view/View;Z)V

    goto :goto_a2

    .line 964
    :cond_9d
    iget-object v0, p0, Ldev/flexy/controlcenter/ZestCcExtras$4;->val$notifCenter:Landroid/view/View;

    invoke-static {v0}, Ldev/flexy/controlcenter/ZestCcExtras;->-$$Nest$smtriggerRelayout(Landroid/view/View;)V
    :try_end_a2
    .catchall {:try_start_8d .. :try_end_a2} :catchall_a3

    .line 967
    :cond_a2
    :goto_a2
    goto :goto_a4

    .line 966
    :catchall_a3
    move-exception v0

    .line 968
    :goto_a4
    return-void

    .line 939
    :cond_a5
    :goto_a5
    return-void
.end method
