.class public final Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;
.super Ljava/lang/Object;
.source "ZesTBatteryInfoHelper.java"


# static fields
.field private static final HEALTH_SYSFS:[Ljava/lang/String;

.field private static final MFD_FILES:[Ljava/lang/String;

.field private static final SEM_BATTERY_PROPERTY_ASOC:I = 0x69


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 20
    const-string v4, "/sys/class/power_supply/bms/soh"

    const-string v5, "/sys/class/power_supply/battery/soh"

    const-string v0, "/efs/FactoryApp/asoc"

    const-string v1, "/sys/class/power_supply/battery/fg_asoc"

    const-string v2, "/sys/class/power_supply/battery/batt_asoc"

    const-string v3, "/sys/class/power_supply/battery/asoc"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->HEALTH_SYSFS:[Ljava/lang/String;

    .line 29
    const-string v0, "/efs/FactoryApp/batt_mfd"

    const-string v1, "/efs/FactoryApp/cal_date"

    const-string v2, "/sys/class/power_supply/battery/batt_mfd"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->MFD_FILES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static formatDate(Landroid/content/Context;Ljava/util/Date;)Ljava/lang/String;
    .registers 4

    .line 173
    if-eqz p0, :cond_c

    .line 175
    :try_start_2
    invoke-static {p0}, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    return-object p0

    .line 176
    :catchall_b
    move-exception p0

    .line 179
    :cond_c
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v0, "d MMMM yyyy"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getCurrentAppContext()Landroid/content/Context;
    .registers 5

    .line 98
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 99
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 100
    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :cond_1d

    .line 101
    check-cast v1, Landroid/app/Application;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    return-object v1

    .line 104
    :cond_1d
    goto :goto_1f

    .line 103
    :catchall_1e
    move-exception v1

    .line 105
    :goto_1f
    return-object v0
.end method

.method private static getSystemProp(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 141
    const-string v0, ""

    :try_start_2
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 142
    const-string v2, "get"

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 143
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 144
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_29

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_29
    .catchall {:try_start_2 .. :try_end_29} :catchall_2a

    :cond_29
    return-object v0

    .line 145
    :catchall_2a
    move-exception p0

    .line 146
    return-object v0
.end method

.method private static parseYmd(Ljava/lang/String;)Ljava/util/Date;
    .registers 6

    .line 151
    const/4 v0, 0x0

    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_4a

    .line 152
    :cond_a
    const-string v1, "[^0-9]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 153
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_1b

    return-object v0

    .line 154
    :cond_1b
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 156
    :try_start_20
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 157
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 158
    invoke-virtual {v2, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 159
    if-eqz p0, :cond_47

    .line 160
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 161
    invoke-virtual {v1, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 162
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1
    :try_end_3e
    .catchall {:try_start_20 .. :try_end_3e} :catchall_48

    .line 163
    const/16 v2, 0x7e2

    if-lt v1, v2, :cond_47

    const/16 v2, 0x7f3

    if-gt v1, v2, :cond_47

    .line 164
    return-object p0

    .line 168
    :cond_47
    goto :goto_49

    .line 167
    :catchall_48
    move-exception p0

    .line 169
    :goto_49
    return-object v0

    .line 151
    :cond_4a
    :goto_4a
    return-object v0
.end method

.method private static readLong(Ljava/lang/String;)J
    .registers 4

    .line 183
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->readString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 184
    const-wide/16 v0, -0x1

    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_1a

    .line 186
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_18

    return-wide v0

    .line 187
    :catchall_18
    move-exception p0

    .line 188
    return-wide v0

    .line 184
    :cond_1a
    :goto_1a
    return-wide v0
.end method

.method private static readSemBatteryLong(I)J
    .registers 9

    .line 110
    const-wide/16 v0, -0x1

    :try_start_2
    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->getCurrentAppContext()Landroid/content/Context;

    move-result-object v2

    .line 111
    if-nez v2, :cond_9

    return-wide v0

    .line 112
    :cond_9
    const-string v3, "batterymanager"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/BatteryManager;
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_7e

    .line 113
    if-nez v2, :cond_14

    return-wide v0

    .line 115
    :cond_14
    :try_start_14
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "semGetValueAsLong"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 116
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 117
    instance-of v4, v3, Ljava/lang/Long;

    if-eqz v4, :cond_41

    .line 118
    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3
    :try_end_3a
    .catchall {:try_start_14 .. :try_end_3a} :catchall_42

    .line 119
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_41

    return-wide v3

    .line 122
    :cond_41
    goto :goto_43

    .line 121
    :catchall_42
    move-exception v3

    .line 124
    :goto_43
    :try_start_43
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "semGetValuesAsLong"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 125
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v3, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 126
    instance-of v2, p0, [J

    if-eqz v2, :cond_7b

    .line 127
    check-cast p0, [J

    .line 128
    array-length v2, p0

    const/4 v3, 0x0

    :goto_67
    if-ge v3, v2, :cond_7b

    aget-wide v4, p0, v3
    :try_end_6b
    .catchall {:try_start_43 .. :try_end_6b} :catchall_7c

    .line 129
    const-wide/16 v6, 0x1

    cmp-long v6, v4, v6

    if-ltz v6, :cond_78

    const-wide/16 v6, 0x64

    cmp-long v6, v4, v6

    if-gtz v6, :cond_78

    return-wide v4

    .line 128
    :cond_78
    add-int/lit8 v3, v3, 0x1

    goto :goto_67

    .line 133
    :cond_7b
    goto :goto_7d

    .line 132
    :catchall_7c
    move-exception p0

    .line 135
    :goto_7d
    goto :goto_7f

    .line 134
    :catchall_7e
    move-exception p0

    .line 136
    :goto_7f
    return-wide v0
.end method

.method private static readString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 193
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_3c

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_3c

    .line 195
    :cond_13
    nop

    .line 197
    :try_start_14
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_31

    .line 198
    :try_start_1e
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 199
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_2f

    .line 203
    :cond_28
    nop

    .line 205
    :try_start_29
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    .line 207
    goto :goto_2e

    .line 206
    :catchall_2d
    move-exception p0

    .line 199
    :goto_2e
    return-object v1

    .line 200
    :catchall_2f
    move-exception v0

    goto :goto_33

    :catchall_31
    move-exception p0

    move-object p0, v1

    .line 201
    :goto_33
    nop

    .line 203
    if-eqz p0, :cond_3b

    .line 205
    :try_start_36
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    .line 207
    goto :goto_3b

    .line 206
    :catchall_3a
    move-exception p0

    .line 201
    :cond_3b
    :goto_3b
    return-object v1

    .line 194
    :cond_3c
    :goto_3c
    return-object v1
.end method

.method public static resolveBatteryHealth(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 38
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 39
    return-object p0

    .line 42
    :cond_9
    const/16 p0, 0x69

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->readSemBatteryLong(I)J

    move-result-wide v0

    .line 43
    const-wide/16 v2, 0x1

    cmp-long p0, v0, v2

    const-string v4, "%"

    const-wide/16 v5, 0x64

    if-ltz p0, :cond_2f

    cmp-long p0, v0, v5

    if-gtz p0, :cond_2f

    .line 44
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 47
    :cond_2f
    sget-object p0, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->HEALTH_SYSFS:[Ljava/lang/String;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_33
    if-ge v1, v0, :cond_58

    aget-object v7, p0, v1

    .line 48
    invoke-static {v7}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->readLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 49
    cmp-long v9, v7, v2

    if-ltz v9, :cond_55

    cmp-long v9, v7, v5

    if-gtz v9, :cond_55

    .line 50
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 47
    :cond_55
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 54
    :cond_58
    const-string p0, "/sys/class/power_supply/battery/charge_full"

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->readLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 55
    const-string p0, "/sys/class/power_supply/battery/charge_full_design"

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->readLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 56
    const-wide/16 v7, 0x0

    cmp-long p0, v0, v7

    if-lez p0, :cond_a1

    cmp-long p0, v2, v7

    if-lez p0, :cond_a1

    .line 57
    long-to-double v0, v0

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v7

    long-to-double v2, v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    .line 58
    const-wide/16 v2, 0x28

    cmp-long p0, v0, v2

    if-ltz p0, :cond_94

    cmp-long p0, v0, v5

    if-gtz p0, :cond_94

    .line 59
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 61
    :cond_94
    cmp-long p0, v0, v5

    if-lez p0, :cond_a1

    const-wide/16 v2, 0x73

    cmp-long p0, v0, v2

    if-gtz p0, :cond_a1

    .line 62
    const-string p0, "100%"

    return-object p0

    .line 66
    :cond_a1
    const-string p0, ""

    return-object p0
.end method

.method public static resolveManufactureDate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 74
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 75
    return-object p1

    .line 77
    :cond_9
    if-nez p0, :cond_f

    .line 78
    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->getCurrentAppContext()Landroid/content/Context;

    move-result-object p0

    .line 81
    :cond_f
    const-string p1, "ril.rfcal_date"

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->parseYmd(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    .line 83
    if-eqz p1, :cond_20

    .line 84
    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->formatDate(Landroid/content/Context;Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 87
    :cond_20
    sget-object p1, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->MFD_FILES:[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v0, :cond_3a

    aget-object v2, p1, v1

    .line 88
    invoke-static {v2}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->readString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->parseYmd(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    .line 89
    if-eqz v2, :cond_37

    .line 90
    invoke-static {p0, v2}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->formatDate(Landroid/content/Context;Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 87
    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 93
    :cond_3a
    const-string p0, ""

    return-object p0
.end method

.method public static resolveManufactureDate(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 70
    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->getCurrentAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZesTBatteryInfoHelper;->resolveManufactureDate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
