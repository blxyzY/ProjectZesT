.class public Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "BootSoundManagerFragment.java"


# static fields
.field private static final CACHE_DIR:Ljava/lang/String; = "/data/misc/bootanim"

.field private static final CACHE_SOUND:Ljava/lang/String; = "/data/misc/bootanim/bootsound.ogg"

.field private static final PROP_BOOTSOUND_ON:Ljava/lang/String; = "persist.sys.unica.bootsound"

.field private static final PROP_CUSTOM:Ljava/lang/String; = "persist.sys.zest.custom_bootsound"

.field private static final REQ_PICK_AUDIO:I = 0x133a

.field private static final SECURE_NAME:Ljava/lang/String; = "zest_bootsound_name"

.field private static final STOCK_SOUND:Ljava/lang/String; = "/system/media/audio/ui/PowerOn.ogg"


# instance fields
.field private mPreviewPlayer:Landroid/media/MediaPlayer;


# direct methods
.method static bridge synthetic -$$Nest$mconfirmReset(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->confirmReset()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlaunchPicker(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->launchPicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplayPreview(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->playPreview()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetBootSound(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->resetBootSound()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopPreview(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->stopPreview()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private applySound(Landroid/net/Uri;)V
    .registers 11

    .line 149
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 150
    if-nez v0, :cond_7

    return-void

    .line 151
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->stopPreview()V

    .line 153
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/bootanim"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1a

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 155
    :cond_1a
    new-instance v1, Ljava/io/File;

    const-string v3, "bootsound.ogg.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/bootanim/bootsound.ogg"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 159
    const/4 v3, 0x1

    :try_start_29
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 160
    if-nez v4, :cond_3d

    .line 161
    const-string p1, "Cannot open selected audio file"

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 162
    return-void

    .line 164
    :cond_3d
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_42
    .catchall {:try_start_29 .. :try_end_42} :catchall_127

    .line 166
    const/16 v6, 0x4000

    :try_start_44
    new-array v6, v6, [B

    .line 168
    :goto_46
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, 0x0

    if-lez v7, :cond_51

    .line 169
    invoke-virtual {v5, v6, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_46

    .line 171
    :cond_51
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V
    :try_end_54
    .catchall {:try_start_44 .. :try_end_54} :catchall_11b

    .line 173
    :try_start_54
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_59

    :catchall_58
    move-exception v4

    .line 174
    :goto_59
    :try_start_59
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_5d

    goto :goto_5f

    :catchall_5d
    move-exception v4

    .line 175
    nop

    .line 177
    :goto_5f
    :try_start_5f
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gtz v4, :cond_76

    .line 178
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 179
    const-string p1, "Selected audio file is empty"

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 180
    return-void

    .line 184
    :cond_76
    new-instance v4, Landroid/media/MediaPlayer;

    invoke-direct {v4}, Landroid/media/MediaPlayer;-><init>()V
    :try_end_7b
    .catchall {:try_start_5f .. :try_end_7b} :catchall_127

    .line 186
    :try_start_7b
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 187
    invoke-virtual {v4}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_85
    .catchall {:try_start_7b .. :try_end_85} :catchall_ec

    .line 193
    :try_start_85
    invoke-virtual {v4}, Landroid/media/MediaPlayer;->release()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8b

    :catchall_89
    move-exception v4

    .line 194
    nop

    .line 196
    :goto_8b
    :try_start_8b
    invoke-virtual {v1, v3, v8}, Ljava/io/File;->setReadable(ZZ)Z

    .line 197
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_97

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 198
    :cond_97
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_aa

    .line 199
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 200
    const-string p1, "Failed to save boot sound"

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 201
    return-void

    .line 203
    :cond_aa
    invoke-virtual {v2, v3, v8}, Ljava/io/File;->setReadable(ZZ)Z

    .line 205
    invoke-static {v0, p1}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 206
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "zest_bootsound_name"

    invoke-static {v2, v4, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 207
    const-string v2, "persist.sys.zest.custom_bootsound"

    const-string v4, "1"

    invoke-static {v2, v4}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v2, "persist.sys.unica.bootsound"

    const-string v4, "true"

    invoke-static {v2, v4}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->refreshStatus()V

    .line 210
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Applied: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " (reboot to hear)"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_eb
    .catchall {:try_start_8b .. :try_end_eb} :catchall_127

    .line 214
    goto :goto_149

    .line 188
    :catchall_ec
    move-exception p1

    .line 189
    :try_start_ed
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 190
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unsupported audio format: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_10e
    .catchall {:try_start_ed .. :try_end_10e} :catchall_114

    .line 193
    :try_start_10e
    invoke-virtual {v4}, Landroid/media/MediaPlayer;->release()V
    :try_end_111
    .catchall {:try_start_10e .. :try_end_111} :catchall_112

    goto :goto_113

    :catchall_112
    move-exception p1

    .line 191
    :goto_113
    return-void

    .line 193
    :catchall_114
    move-exception p1

    :try_start_115
    invoke-virtual {v4}, Landroid/media/MediaPlayer;->release()V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_119

    goto :goto_11a

    :catchall_119
    move-exception v2

    .line 194
    :goto_11a
    :try_start_11a
    throw p1
    :try_end_11b
    .catchall {:try_start_11a .. :try_end_11b} :catchall_127

    .line 173
    :catchall_11b
    move-exception p1

    :try_start_11c
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_11f
    .catchall {:try_start_11c .. :try_end_11f} :catchall_120

    goto :goto_121

    :catchall_120
    move-exception v2

    .line 174
    :goto_121
    :try_start_121
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_125

    goto :goto_126

    :catchall_125
    move-exception v2

    .line 175
    :goto_126
    :try_start_126
    throw p1
    :try_end_127
    .catchall {:try_start_126 .. :try_end_127} :catchall_127

    .line 211
    :catchall_127
    move-exception p1

    .line 212
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 213
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 215
    :goto_149
    return-void
.end method

.method private bindAll()V
    .registers 3

    .line 73
    const-string v0, "zest_bootsound_pick"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 74
    if-eqz v0, :cond_10

    .line 75
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 83
    :cond_10
    const-string v0, "zest_bootsound_preview"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 84
    if-eqz v0, :cond_20

    .line 85
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 93
    :cond_20
    const-string v0, "zest_bootsound_reset"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 94
    if-eqz v0, :cond_30

    .line 95
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$3;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 103
    :cond_30
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->refreshStatus()V

    .line 104
    return-void
.end method

.method private confirmReset()V
    .registers 4

    .line 257
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 258
    if-nez v0, :cond_7

    return-void

    .line 259
    :cond_7
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 260
    const-string v0, "Reset Boot Sound"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 261
    const-string v1, "Remove custom boot sound and restore stock Samsung PowerOn.ogg?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$5;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    .line 262
    const-string v2, "Reset"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 268
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 270
    return-void
.end method

.method private static getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 305
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 306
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

    .line 307
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_28

    .line 308
    if-eqz p0, :cond_27

    move-object p1, p0

    :cond_27
    return-object p1

    .line 309
    :catchall_28
    move-exception p0

    .line 310
    return-object p1
.end method

.method private launchPicker()V
    .registers 7

    .line 123
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 124
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    const-string v1, "audio/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "audio/ogg"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    const-string v5, "application/ogg"

    aput-object v5, v2, v3

    const/4 v3, 0x2

    const-string v5, "audio/mpeg"

    aput-object v5, v2, v3

    const/4 v3, 0x3

    const-string v5, "audio/wav"

    aput-object v5, v2, v3

    const/4 v3, 0x4

    const-string v5, "audio/x-wav"

    aput-object v5, v2, v3

    const/4 v3, 0x5

    aput-object v1, v2, v3

    const-string v1, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 128
    const/16 v1, 0x133a

    :try_start_37
    invoke-virtual {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    .line 134
    goto :goto_4b

    .line 129
    :catchall_3b
    move-exception v0

    .line 130
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 131
    if-eqz v0, :cond_4b

    .line 132
    const-string v1, "No file picker found"

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 135
    :cond_4b
    :goto_4b
    return-void
.end method

.method private playPreview()V
    .registers 11

    .line 218
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 219
    if-nez v0, :cond_7

    return-void

    .line 220
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->stopPreview()V

    .line 222
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/bootanim/bootsound.ogg"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 223
    const-string v3, "persist.sys.zest.custom_bootsound"

    const-string v4, "0"

    invoke-static {v3, v4}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_35

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-lez v1, :cond_35

    move v1, v4

    goto :goto_36

    :cond_35
    move v1, v5

    .line 224
    :goto_36
    if-eqz v1, :cond_39

    goto :goto_3b

    :cond_39
    const-string v2, "/system/media/audio/ui/PowerOn.ogg"

    .line 227
    :goto_3b
    :try_start_3b
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    .line 228
    new-instance v3, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v3}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 229
    invoke-virtual {v3, v4}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    .line 230
    invoke-virtual {v3}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    .line 228
    invoke-virtual {v1, v3}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 231
    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 232
    new-instance v2, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$4;

    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;)V

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 238
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 239
    iput-object v1, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->mPreviewPlayer:Landroid/media/MediaPlayer;

    .line 240
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_63
    .catchall {:try_start_3b .. :try_end_63} :catchall_64

    .line 244
    goto :goto_86

    .line 241
    :catchall_64
    move-exception v1

    .line 242
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->stopPreview()V

    .line 243
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Preview failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 245
    :goto_86
    return-void
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 10

    .line 287
    nop

    .line 289
    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 p0, 0x1

    new-array v4, p0, [Ljava/lang/String;

    const-string p0, "_display_name"

    const/4 v0, 0x0

    aput-object p0, v4, v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 290
    if-eqz v1, :cond_32

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_32

    .line 291
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 292
    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_3a

    if-nez p1, :cond_32

    .line 296
    if-eqz v1, :cond_31

    .line 297
    :try_start_2c
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_31

    :catchall_30
    move-exception v0

    .line 292
    :cond_31
    :goto_31
    return-object p0

    .line 296
    :cond_32
    if-eqz v1, :cond_3e

    .line 297
    :goto_34
    :try_start_34
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3e

    :catchall_38
    move-exception v0

    goto :goto_3e

    .line 294
    :catchall_3a
    move-exception v0

    .line 296
    if-eqz v1, :cond_3e

    .line 297
    goto :goto_34

    .line 300
    :cond_3e
    :goto_3e
    const-string p0, "bootsound.ogg"

    return-object p0
.end method

.method private refreshStatus()V
    .registers 8

    .line 107
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 108
    const-string v1, "zest_bootsound_status"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 109
    if-eqz v0, :cond_8a

    if-nez v1, :cond_10

    goto/16 :goto_8a

    .line 110
    :cond_10
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/bootanim/bootsound.ogg"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 111
    const-string v3, "persist.sys.zest.custom_bootsound"

    const-string v4, "0"

    invoke-static {v3, v4}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_39

    const/4 v3, 0x1

    goto :goto_3a

    :cond_39
    const/4 v3, 0x0

    .line 112
    :goto_3a
    if-eqz v3, :cond_84

    .line 113
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "zest_bootsound_name"

    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 114
    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_50

    :cond_4e
    const-string v0, "bootsound.ogg"

    .line 115
    :cond_50
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x400

    div-long/2addr v2, v4

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 116
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Custom: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " KB)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 117
    goto :goto_89

    .line 118
    :cond_84
    const-string v0, "Stock Samsung (PowerOn.ogg)"

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 120
    :goto_89
    return-void

    .line 109
    :cond_8a
    :goto_8a
    return-void
.end method

.method private resetBootSound()V
    .registers 5

    .line 273
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 274
    if-nez v0, :cond_7

    return-void

    .line 275
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->stopPreview()V

    .line 277
    :try_start_a
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/bootanim/bootsound.ogg"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 278
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1b

    goto :goto_1c

    .line 279
    :catchall_1b
    move-exception v1

    :cond_1c
    :goto_1c
    nop

    .line 280
    const-string v1, "persist.sys.zest.custom_bootsound"

    const-string v2, "0"

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "zest_bootsound_name"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 282
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->refreshStatus()V

    .line 283
    const-string v1, "Restored Stock Samsung Boot Sound (reboot to apply)"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 284
    return-void
.end method

.method private static setProp(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 316
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 317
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

    .line 318
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 319
    :catchall_22
    move-exception p0

    :goto_23
    nop

    .line 320
    return-void
.end method

.method private stopPreview()V
    .registers 3

    .line 248
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->mPreviewPlayer:Landroid/media/MediaPlayer;

    .line 249
    const/4 v1, 0x0

    iput-object v1, p0, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->mPreviewPlayer:Landroid/media/MediaPlayer;

    .line 250
    if-eqz v0, :cond_11

    .line 251
    :try_start_7
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception v1

    .line 252
    :goto_c
    :try_start_c
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_10

    goto :goto_11

    :catchall_10
    move-exception v0

    .line 254
    :cond_11
    :goto_11
    return-void
.end method


# virtual methods
.method protected getLogTag()Ljava/lang/String;
    .registers 2

    .line 38
    const-string v0, "BootSoundManagerFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 43
    const/4 v0, 0x0

    return v0
.end method

.method protected getPreferenceScreenResId()I
    .registers 5

    .line 48
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 49
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 50
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_bootsound_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 139
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/dashboard/DashboardFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 140
    const/16 v0, 0x133a

    if-ne p1, v0, :cond_15

    const/4 p1, -0x1

    if-ne p2, p1, :cond_15

    if-eqz p3, :cond_15

    .line 141
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 142
    if-eqz p1, :cond_15

    .line 143
    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->applySound(Landroid/net/Uri;)V

    .line 146
    :cond_15
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 55
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 56
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->bindAll()V

    .line 57
    return-void
.end method

.method public onDestroy()V
    .registers 1

    .line 68
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->stopPreview()V

    .line 69
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onDestroy()V

    .line 70
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 61
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 62
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 63
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootSoundManagerFragment;->bindAll()V

    .line 64
    return-void
.end method
