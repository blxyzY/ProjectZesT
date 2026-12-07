.class public Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "FontManagerFragment.java"


# static fields
.field private static final REQ_FONT:I = 0x3e9

.field private static final REQ_IMAGE:I = 0x3ea

.field private static final SFPRO_TTF:Ljava/lang/String; = "/system/etc/zest_fonts/iOSFont.ttf"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private applyDefaultLive(Landroid/content/Context;)Z
    .registers 7

    .line 76
    const-string v0, "default"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Lcom/samsung/android/fontutil/FontWriter;

    invoke-direct {v3}, Lcom/samsung/android/fontutil/FontWriter;-><init>()V

    .line 77
    const-string v4, " "

    invoke-virtual {v3, v4}, Lcom/samsung/android/fontutil/FontWriter;->deleteFontDirectory(Ljava/lang/String;)V

    .line 78
    const-string v4, "default#default"

    invoke-virtual {v3, v4}, Lcom/samsung/android/fontutil/FontWriter;->writeLoc(Ljava/lang/String;)V

    .line 79
    invoke-direct {p0, p1, v0, v2}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bumpFontConfiguration(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_17

    .line 80
    return v1

    .line 81
    :catchall_17
    move-exception v3

    .line 83
    :try_start_18
    invoke-static {p1, v0}, Lcom/samsung/android/settings/display/SecDisplayUtils;->applyFlipFonts(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    .line 84
    return v1

    .line 85
    :catchall_1c
    move-exception p1

    .line 86
    return v2
.end method

.method private applyFileLive(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 92
    const/4 v0, 0x0

    if-eqz p2, :cond_66

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_66

    .line 94
    :cond_a
    :try_start_a
    new-instance v1, Lcom/samsung/android/fontutil/FontWriter;

    invoke-direct {v1}, Lcom/samsung/android/fontutil/FontWriter;-><init>()V

    .line 95
    const-string v2, " "

    invoke-virtual {v1, v2}, Lcom/samsung/android/fontutil/FontWriter;->deleteFontDirectory(Ljava/lang/String;)V

    .line 96
    invoke-virtual {v1, p3}, Lcom/samsung/android/fontutil/FontWriter;->createFontDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    .line 97
    if-nez p3, :cond_1b

    return v0

    .line 98
    :cond_1b
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catchall {:try_start_a .. :try_end_20} :catchall_64

    .line 100
    :try_start_20
    const-string v3, "DroidSans.ttf"

    invoke-virtual {v1, p3, v2, v3}, Lcom/samsung/android/fontutil/FontWriter;->copyFontFile(Ljava/io/File;Ljava/io/InputStream;Ljava/lang/String;)Z
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_5f

    .line 102
    :try_start_25
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 103
    nop

    .line 104
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_64

    .line 106
    :try_start_2e
    const-string p2, "DroidSans-Bold.ttf"

    invoke-virtual {v1, p3, v2, p2}, Lcom/samsung/android/fontutil/FontWriter;->copyFontFile(Ljava/io/File;Ljava/io/InputStream;Ljava/lang/String;)Z
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_5a

    .line 108
    :try_start_33
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 109
    nop

    .line 110
    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "#"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/samsung/android/fontutil/FontWriter;->writeLoc(Ljava/lang/String;)V

    .line 111
    const/4 p2, 0x1

    invoke-direct {p0, p1, p4, p2}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bumpFontConfiguration(Landroid/content/Context;Ljava/lang/String;I)V

    .line 112
    return p2

    .line 108
    :catchall_5a
    move-exception p1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 109
    throw p1

    .line 102
    :catchall_5f
    move-exception p1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 103
    throw p1
    :try_end_64
    .catchall {:try_start_33 .. :try_end_64} :catchall_64

    .line 113
    :catchall_64
    move-exception p1

    .line 114
    return v0

    .line 92
    :cond_66
    :goto_66
    return v0
.end method

.method private bumpFontConfiguration(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 60
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 61
    const-string v0, "font_style_index"

    invoke-static {p1, v0, p3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 62
    const-string v0, "flip_font_style"

    invoke-static {p1, v0, p3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 64
    goto :goto_10

    .line 63
    :catchall_f
    move-exception p1

    .line 65
    :goto_10
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object p1

    .line 66
    invoke-interface {p1}, Landroid/app/IActivityManager;->getGlobalConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    .line 67
    iget v0, p3, Landroid/content/res/Configuration;->fontValue:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 68
    if-gtz v0, :cond_28

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    add-int/lit8 v0, p2, 0x1

    .line 69
    :cond_28
    if-gtz v0, :cond_2b

    goto :goto_2c

    :cond_2b
    move v1, v0

    .line 70
    :goto_2c
    iput v1, p3, Landroid/content/res/Configuration;->fontValue:I

    .line 71
    invoke-interface {p1, p3}, Landroid/app/IActivityManager;->updateConfiguration(Landroid/content/res/Configuration;)Z

    .line 72
    return-void
.end method


# virtual methods
.method public applyCustomTtfLive(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 10

    .line 120
    const-string v0, "CustomZesT"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lcom/samsung/android/fontutil/FontWriter;

    invoke-direct {v2}, Lcom/samsung/android/fontutil/FontWriter;-><init>()V

    .line 121
    const-string v3, " "

    invoke-virtual {v2, v3}, Lcom/samsung/android/fontutil/FontWriter;->deleteFontDirectory(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v2, v0}, Lcom/samsung/android/fontutil/FontWriter;->createFontDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 123
    if-nez v3, :cond_14

    return v1

    .line 124
    :cond_14
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 125
    invoke-virtual {v4, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_61

    .line 126
    if-nez v5, :cond_1f

    return v1

    .line 128
    :cond_1f
    :try_start_1f
    const-string v6, "DroidSans.ttf"

    invoke-virtual {v2, v3, v5, v6}, Lcom/samsung/android/fontutil/FontWriter;->copyFontFile(Ljava/io/File;Ljava/io/InputStream;Ljava/lang/String;)Z
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_5c

    .line 130
    :try_start_24
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 131
    nop

    .line 132
    invoke-virtual {v4, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_61

    .line 133
    if-eqz p2, :cond_3c

    .line 135
    :try_start_2e
    const-string v4, "DroidSans-Bold.ttf"

    invoke-virtual {v2, v3, p2, v4}, Lcom/samsung/android/fontutil/FontWriter;->copyFontFile(Ljava/io/File;Ljava/io/InputStream;Ljava/lang/String;)Z
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_37

    .line 137
    :try_start_33
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 138
    goto :goto_3c

    .line 137
    :catchall_37
    move-exception p1

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 138
    throw p1

    .line 140
    :cond_3c
    :goto_3c
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "#CustomZesT"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/samsung/android/fontutil/FontWriter;->writeLoc(Ljava/lang/String;)V

    .line 141
    const/4 p2, 0x2

    invoke-direct {p0, p1, v0, p2}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bumpFontConfiguration(Landroid/content/Context;Ljava/lang/String;I)V

    .line 142
    const/4 p1, 0x1

    return p1

    .line 130
    :catchall_5c
    move-exception p1

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 131
    throw p1
    :try_end_61
    .catchall {:try_start_33 .. :try_end_61} :catchall_61

    .line 143
    :catchall_61
    move-exception p1

    .line 144
    return v1
.end method

.method public bindAll()V
    .registers 7

    .line 149
    const-string v0, "font_import"

    const-string v1, "font_sfpro"

    const-string v2, "font_default"

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 150
    if-nez v3, :cond_d

    return-void

    .line 151
    :cond_d
    nop

    .line 153
    :try_start_e
    invoke-static {v3}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getCurrentFontName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 154
    if-eqz v4, :cond_43

    .line 155
    const-string v5, "SF Pro"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1e

    .line 156
    move-object v3, v1

    goto :goto_44

    .line 157
    :cond_1e
    const-string v5, "CustomZesT"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 158
    move-object v3, v0

    goto :goto_44

    .line 159
    :cond_28
    const-string v5, "default"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_43

    .line 160
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "zest_selected_font"

    invoke-static {v3, v4}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 161
    if-eqz v3, :cond_43

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_40
    .catchall {:try_start_e .. :try_end_40} :catchall_45

    if-nez v4, :cond_43

    goto :goto_44

    .line 165
    :cond_43
    move-object v3, v2

    :goto_44
    goto :goto_47

    .line 164
    :catchall_45
    move-exception v3

    move-object v3, v2

    .line 166
    :goto_47
    const-string v4, "Stock Samsung One UI Sans (instant)"

    invoke-virtual {p0, v2, v4, v3}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    const-string v2, "Apple San Francisco Pro (instant live font)"

    invoke-virtual {p0, v1, v2, v3}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string v1, "Pick any .ttf or .otf file from storage (instant, no reboot)"

    invoke-virtual {p0, v0, v1, v3}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v0, "phone_image_pick"

    const-string v1, "Pick a custom photo from gallery for About phone header"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string v0, "phone_image_reset"

    const-string v1, "Remove custom photo and restore default About phone header"

    invoke-virtual {p0, v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    return-void
.end method

.method public bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 174
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 175
    if-nez v0, :cond_7

    return-void

    .line 176
    :cond_7
    if-eqz p3, :cond_22

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_22

    .line 177
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Active \u2713 \u2022 "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 179
    :cond_22
    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 180
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 187
    return-void
.end method

.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 32
    const-string v0, "FontManagerFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 37
    const/16 v0, 0x2e8

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 3

    .line 42
    const-string v0, "xml"

    const-string v1, "zest_font_manager_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public handleClick(Ljava/lang/String;)V
    .registers 7

    .line 190
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 191
    if-nez v0, :cond_7

    return-void

    .line 192
    :cond_7
    const-string v1, "font_import"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "android.intent.category.OPENABLE"

    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    if-eqz v1, :cond_26

    .line 193
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 195
    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    const/16 v0, 0x3e9

    invoke-virtual {p0, p1, v0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 197
    return-void

    .line 199
    :cond_26
    const-string v1, "phone_image_pick"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 200
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 202
    const-string v0, "image/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 203
    const/16 v0, 0x3ea

    invoke-virtual {p0, p1, v0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 204
    return-void

    .line 206
    :cond_41
    const-string v1, "phone_image_reset"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_64

    .line 208
    :try_start_4a
    invoke-static {v0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceImageFileUtils;->getImageFilePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 209
    if-eqz p1, :cond_58

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_58
    .catchall {:try_start_4a .. :try_end_58} :catchall_59

    .line 211
    :cond_58
    goto :goto_5a

    .line 210
    :catchall_59
    move-exception p1

    .line 212
    :goto_5a
    const-string p1, "About phone image reset to default"

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 213
    return-void

    .line 216
    :cond_64
    const-string v1, "font_sfpro"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 217
    new-instance v1, Ljava/io/File;

    const-string v3, "/system/etc/zest_fonts/iOSFont.ttf"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v3, "SFPro"

    const-string v4, "SF Pro"

    invoke-direct {p0, v0, v1, v3, v4}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->applyFileLive(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    goto :goto_80

    .line 219
    :cond_7c
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->applyDefaultLive(Landroid/content/Context;)Z

    move-result v1

    .line 221
    :goto_80
    if-eqz v1, :cond_98

    .line 222
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "zest_selected_font"

    invoke-static {v1, v3, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 223
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindAll()V

    .line 224
    const-string p1, "Font applied live!"

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_a1

    .line 226
    :cond_98
    const-string p1, "Failed to apply font"

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 228
    :goto_a1
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 232
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/dashboard/DashboardFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 233
    const/4 v0, -0x1

    if-ne p2, v0, :cond_79

    if-nez p3, :cond_a

    goto/16 :goto_79

    .line 234
    :cond_a
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 235
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 236
    if-eqz p2, :cond_78

    if-nez p3, :cond_17

    goto :goto_78

    .line 237
    :cond_17
    const/16 v0, 0x3e9

    const/4 v1, 0x0

    if-ne p1, v0, :cond_44

    .line 238
    invoke-virtual {p0, p3, p2}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->applyCustomTtfLive(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 239
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "zest_selected_font"

    const-string v0, "font_import"

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 240
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindAll()V

    .line 241
    const-string p1, "Custom font applied live!"

    invoke-static {p3, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_77

    .line 243
    :cond_3a
    const-string p1, "Failed to apply font file"

    invoke-static {p3, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_77

    .line 245
    :cond_44
    const/16 v0, 0x3ea

    if-ne p1, v0, :cond_77

    .line 247
    :try_start_48
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 248
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 249
    if-eqz p1, :cond_59

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 250
    :cond_59
    if-eqz p2, :cond_6c

    .line 251
    invoke-static {p3}, Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceImageFileUtils;->getImageFilePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 252
    invoke-static {p2, p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceImageFileUtils;->compressImage(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 253
    const-string p1, "About phone image updated!"

    invoke-static {p3, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_6b
    .catchall {:try_start_48 .. :try_end_6b} :catchall_6d

    .line 254
    return-void

    .line 257
    :cond_6c
    goto :goto_6e

    .line 256
    :catchall_6d
    move-exception p1

    .line 258
    :goto_6e
    const-string p1, "Failed to load selected image"

    invoke-static {p3, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 260
    :cond_77
    :goto_77
    return-void

    .line 236
    :cond_78
    :goto_78
    return-void

    .line 233
    :cond_79
    :goto_79
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 47
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindAll()V

    .line 49
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 53
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 54
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindAll()V

    .line 55
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 56
    return-void
.end method
