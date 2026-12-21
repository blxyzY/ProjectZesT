.class Ldev/flexy/controlcenter/Privacy$2;
.super Ljava/lang/Object;
.source "Privacy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Ldev/flexy/controlcenter/Privacy$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 189
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldev/flexy/controlcenter/Privacy$2;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Ldev/flexy/controlcenter/Privacy;->access$100(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 190
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$200()Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Privacy;->access$300(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 191
    invoke-static {v1}, Ldev/flexy/controlcenter/Privacy;->access$202(Ljava/util/List;)Ljava/util/List;

    .line 192
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    .line 193
    if-eqz v1, :cond_0

    .line 195
    new-instance v2, Ldev/flexy/controlcenter/Privacy$2$1;

    invoke-direct {v2, p0, v1}, Ldev/flexy/controlcenter/Privacy$2$1;-><init>(Ldev/flexy/controlcenter/Privacy$2;Ldev/flexy/controlcenter/CCView;)V

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    :cond_0
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 207
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 208
    if-eqz v0, :cond_1

    .line 210
    goto :goto_0

    .line 203
    :catchall_0
    move-exception v1

    .line 204
    :try_start_1
    const-string v2, "privacy query"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 206
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 207
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 208
    if-eqz v0, :cond_1

    .line 210
    :goto_0
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$500()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    .line 212
    :cond_1
    nop

    .line 213
    return-void

    .line 206
    :catchall_1
    move-exception v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 207
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 208
    if-eqz v0, :cond_2

    .line 210
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$500()Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    .line 212
    :cond_2
    throw v1
.end method
