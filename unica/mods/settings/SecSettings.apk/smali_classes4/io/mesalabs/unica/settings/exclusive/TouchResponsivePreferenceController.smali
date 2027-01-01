.class public Lio/mesalabs/unica/settings/exclusive/TouchResponsivePreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "TouchResponsivePreferenceController.java"


# static fields
.field private static final PROP_KEY:Ljava/lang/String; = "persist.sys.zest.touch_responsive"

.field private static final SECURE_KEY:Ljava/lang/String; = "zest_touch_responsive"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 13
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 14
    return-void
.end method

.method private static getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 18
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 19
    const-string v1, "get"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 20
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 21
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_29

    check-cast p0, Ljava/lang/String;
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_2a

    move-object p1, p0

    :cond_29
    return-object p1

    .line 22
    :catchall_2a
    move-exception p0

    .line 23
    return-object p1
.end method

.method private static setProp(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 29
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 30
    const-string v1, "set"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 31
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 32
    :catchall_22
    move-exception p0

    :goto_23
    nop

    .line 33
    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 42
    const-string v0, "persist.sys.zest.touch_responsive"

    const-string v1, "0"

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/exclusive/TouchResponsivePreferenceController;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isControllable()Z
    .registers 2

    .line 56
    const/4 v0, 0x1

    return v0
.end method

.method public setChecked(Z)Z
    .registers 5

    .line 47
    if-eqz p1, :cond_5

    const-string v0, "1"

    goto :goto_7

    :cond_5
    const-string v0, "0"

    :goto_7
    const-string v1, "persist.sys.zest.touch_responsive"

    invoke-static {v1, v0}, Lio/mesalabs/unica/settings/exclusive/TouchResponsivePreferenceController;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const/4 v0, 0x1

    :try_start_d
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/TouchResponsivePreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "zest_touch_responsive"

    if-eqz p1, :cond_19

    move p1, v0

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_1e

    goto :goto_1f

    .line 50
    :catchall_1e
    move-exception p1

    :goto_1f
    nop

    .line 51
    return v0
.end method
