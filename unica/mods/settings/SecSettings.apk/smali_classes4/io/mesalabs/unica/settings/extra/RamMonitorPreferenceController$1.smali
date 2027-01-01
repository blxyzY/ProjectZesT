.class Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;
.super Ljava/lang/Object;
.source "RamMonitorPreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 114
    nop

    .line 115
    nop

    .line 117
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :try_start_5
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    # getter for: Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;
    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->access$000(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;

    move-result-object v0

    const-string v4, "activity"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/app/ActivityManager;

    .line 118
    if-eqz v4, :cond_bb

    .line 119
    new-instance v5, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v5}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 120
    invoke-virtual {v4, v5}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 122
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 123
    invoke-virtual {v4}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v6

    .line 124
    if-eqz v6, :cond_54

    .line 125
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_54

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 126
    iget v8, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v9, 0x12c

    if-lt v8, v9, :cond_53

    iget-object v8, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    if-eqz v8, :cond_53

    .line 128
    iget-object v7, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    array-length v8, v7

    move v9, v3

    :goto_47
    if-ge v9, v8, :cond_53

    aget-object v10, v7, v9

    .line 129
    if-eqz v10, :cond_50

    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 128
    :cond_50
    add-int/lit8 v9, v9, 0x1

    goto :goto_47

    .line 132
    :cond_53
    goto :goto_2d

    .line 134
    :cond_54
    iget-object v6, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    # getter for: Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;
    invoke-static {v6}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->access$100(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 135
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_62
    :goto_62
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 136
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_62

    const-string v8, "android"

    .line 137
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_62

    const-string v8, "com.android.systemui"

    .line 138
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_62

    const-string v8, "com.sec.android.app.launcher"

    .line 139
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_62

    const-string v8, "com.android.settings"

    .line 140
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_92
    .catchall {:try_start_5 .. :try_end_92} :catchall_ba

    if-eqz v8, :cond_95

    .line 141
    goto :goto_62

    .line 144
    :cond_95
    :try_start_95
    invoke-virtual {v4, v0}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_9b

    .line 145
    add-int/lit8 v3, v3, 0x1

    goto :goto_9c

    .line 146
    :catchall_9b
    move-exception v0

    :goto_9c
    nop

    .line 147
    goto :goto_62

    .line 148
    :cond_9e
    :try_start_9e
    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_ba

    .line 149
    const-wide/16 v6, 0xfa

    :try_start_a3
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a6
    .catchall {:try_start_a3 .. :try_end_a6} :catchall_a7

    goto :goto_a8

    :catchall_a7
    move-exception v0

    .line 151
    :goto_a8
    :try_start_a8
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 152
    invoke-virtual {v4, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 153
    iget-wide v6, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-wide v4, v5, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    sub-long/2addr v6, v4

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1
    :try_end_b9
    .catchall {:try_start_a8 .. :try_end_b9} :catchall_ba

    goto :goto_bb

    .line 155
    :catchall_ba
    move-exception v0

    :cond_bb
    :goto_bb
    move-wide v7, v1

    move v9, v3

    .line 156
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$mcomputeRamSummary(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 157
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0, v6}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fputmCachedSummary(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;Ljava/lang/CharSequence;)V

    .line 158
    nop

    .line 159
    nop

    .line 160
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;

    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->-$$Nest$fgetmHandler(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;)Landroid/os/Handler;

    move-result-object v0

    new-instance v4, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1$1;-><init>(Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController$1;Ljava/lang/CharSequence;JI)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 173
    return-void
.end method
