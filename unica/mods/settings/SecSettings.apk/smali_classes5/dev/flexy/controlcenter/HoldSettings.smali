.class final Ldev/flexy/controlcenter/HoldSettings;
.super Ljava/lang/Object;
.source "HoldSettings.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bluetooth(Ljava/lang/String;)Z
    .locals 1

    .line 48
    if-eqz p0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "bluetooth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static capsule(Ljava/lang/String;)Z
    .locals 6

    .line 20
    const-string v0, "airplane"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    .line 21
    new-array v0, v2, [Ljava/lang/String;

    const-string v2, "android.settings.AIRPLANE_MODE_SETTINGS"

    aput-object v2, v0, v4

    aput-object v1, v0, v3

    goto :goto_0

    .line 22
    :cond_0
    const-string v0, "hotspot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 23
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v5, "android.settings.WIFI_AP_SETTINGS"

    aput-object v5, v0, v4

    const-string v4, "android.settings.TETHER_SETTINGS"

    aput-object v4, v0, v3

    aput-object v1, v0, v2

    goto :goto_0

    .line 25
    :cond_1
    const-string v0, "vpn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 26
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "android.settings.VPN_SETTINGS"

    aput-object v1, v0, v4

    goto :goto_0

    .line 27
    :cond_2
    const-string v0, "nfc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 28
    new-array v0, v2, [Ljava/lang/String;

    const-string v2, "android.settings.NFC_SETTINGS"

    aput-object v2, v0, v4

    aput-object v1, v0, v3

    .line 33
    :goto_0
    :try_start_0
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    goto :goto_1

    .line 34
    :catchall_0
    move-exception v0

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hold settings "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 37
    :goto_1
    return v3

    .line 30
    :cond_3
    return v4
.end method

.method static tileAlpha(Ldev/flexy/controlcenter/EditTiles$Mirror;F)F
    .locals 1

    .line 42
    if-eqz p0, :cond_3

    iget v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->state:I

    if-eqz v0, :cond_0

    goto :goto_1

    .line 43
    :cond_0
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->spec:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/HoldSettings;->bluetooth(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->cls:Ljava/lang/String;

    invoke-static {p0}, Ldev/flexy/controlcenter/HoldSettings;->bluetooth(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 44
    :cond_1
    const p0, 0x3ecccccd    # 0.4f

    mul-float/2addr p1, p0

    return p1

    .line 43
    :cond_2
    :goto_0
    return p1

    .line 42
    :cond_3
    :goto_1
    return p1
.end method
