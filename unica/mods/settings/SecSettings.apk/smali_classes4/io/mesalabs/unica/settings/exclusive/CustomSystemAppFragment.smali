.class public Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "CustomSystemAppFragment.java"


# static fields
.field private static final REQ_PICK_APP:I = 0x1341

.field private static final REQ_PICK_PRIV:I = 0x1342

.field private static final ROOT_DIR:Ljava/lang/String; = "/data/misc/bootanim/sysapps"


# direct methods
.method static bridge synthetic -$$Nest$mconfirmRemove(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->confirmRemove(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlaunchApkPicker(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;I)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->launchApkPicker(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshInstalledList(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->refreshInstalledList()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdeleteRecursive(Ljava/io/File;)V
    .registers 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->deleteRecursive(Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrebootDevice(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->rebootDevice(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 3

    .line 64
    const-string v0, "zest_custom_sysapp_add_app"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 65
    if-eqz v0, :cond_10

    .line 66
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 74
    :cond_10
    const-string v0, "zest_custom_sysapp_add_priv"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 75
    if-eqz v0, :cond_20

    .line 76
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 84
    :cond_20
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->refreshInstalledList()V

    .line 85
    return-void
.end method

.method private static computeSize(Ljava/io/File;)J
    .registers 7

    .line 346
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_2c

    .line 347
    :cond_b
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 348
    :cond_16
    nop

    .line 349
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 350
    if-eqz p0, :cond_2b

    .line 351
    array-length v2, p0

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v2, :cond_2b

    aget-object v4, p0, v3

    .line 352
    invoke-static {v4}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->computeSize(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    .line 351
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 355
    :cond_2b
    return-wide v0

    .line 346
    :cond_2c
    :goto_2c
    return-wide v0
.end method

.method private confirmRemove(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 304
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 305
    if-nez v0, :cond_7

    return-void

    .line 306
    :cond_7
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 307
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Removes this custom app from /system/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, ". Reboot required to unmount it."

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 308
    invoke-virtual {v1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;

    invoke-direct {v1, p0, p1, v0, p2}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Ljava/io/File;Landroid/content/Context;Ljava/lang/String;)V

    .line 309
    const-string p1, "Remove"

    invoke-virtual {p3, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 317
    const-string p2, "Cancel"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 318
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 319
    return-void
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .registers 5

    .line 359
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_25

    .line 360
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 361
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 362
    if-eqz v0, :cond_21

    .line 363
    array-length v1, v0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_21

    aget-object v3, v0, v2

    .line 364
    invoke-static {v3}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->deleteRecursive(Ljava/io/File;)V

    .line 363
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 368
    :cond_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 369
    return-void

    .line 359
    :cond_25
    :goto_25
    return-void
.end method

.method private static extractNativeLibs(Ljava/io/File;Ljava/io/File;)V
    .registers 13

    .line 197
    nop

    .line 199
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_eb

    .line 200
    nop

    .line 201
    :try_start_8
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 202
    :goto_c
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_e8

    const-string v2, ".so"

    const-string v3, "lib/arm64-v8a/"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_32

    .line 203
    :try_start_18
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_31

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 205
    nop

    .line 206
    move p0, v4

    goto :goto_33

    .line 208
    :cond_31
    goto :goto_c

    .line 202
    :cond_32
    move p0, v5

    .line 209
    :goto_33
    if-eqz p0, :cond_36

    goto :goto_38

    :cond_36
    const-string v3, "lib/armeabi-v7a/"

    .line 210
    :goto_38
    if-eqz p0, :cond_3d

    const-string p0, "arm64"

    goto :goto_3f

    :cond_3d
    const-string p0, "arm"

    .line 212
    :goto_3f
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    .line 213
    :cond_43
    :goto_43
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_e1

    .line 214
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/zip/ZipEntry;

    .line 215
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    .line 216
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_43

    invoke-virtual {v7, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_43

    invoke-virtual {v7, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_66

    .line 217
    goto :goto_43

    .line 219
    :cond_66
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 220
    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_43

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_7d

    goto :goto_43

    .line 222
    :cond_7d
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/io/File;

    const-string v10, "lib"

    invoke-direct {v9, p1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v8, v9, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 223
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_a6

    .line 224
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 225
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9, v4, v5}, Ljava/io/File;->setReadable(ZZ)Z

    .line 226
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9, v4, v5}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 227
    invoke-virtual {v8, v4, v5}, Ljava/io/File;->setReadable(ZZ)Z

    .line 228
    invoke-virtual {v8, v4, v5}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 230
    :cond_a6
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 231
    invoke-virtual {v1, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v6

    .line 232
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b4
    .catchall {:try_start_18 .. :try_end_b4} :catchall_e8

    .line 234
    const/16 v8, 0x4000

    :try_start_b6
    new-array v8, v8, [B

    .line 236
    :goto_b8
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_c2

    .line 237
    invoke-virtual {v7, v8, v5, v10}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_b8

    .line 239
    :cond_c2
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->flush()V
    :try_end_c5
    .catchall {:try_start_b6 .. :try_end_c5} :catchall_d5

    .line 241
    :try_start_c5
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_c8
    .catchall {:try_start_c5 .. :try_end_c8} :catchall_c9

    goto :goto_ca

    :catchall_c9
    move-exception v6

    .line 242
    :goto_ca
    :try_start_ca
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_ce

    goto :goto_d0

    :catchall_ce
    move-exception v6

    .line 243
    nop

    .line 244
    :goto_d0
    :try_start_d0
    invoke-virtual {v9, v4, v5}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_d3
    .catchall {:try_start_d0 .. :try_end_d3} :catchall_e8

    .line 245
    goto/16 :goto_43

    .line 241
    :catchall_d5
    move-exception p0

    :try_start_d6
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_d9
    .catchall {:try_start_d6 .. :try_end_d9} :catchall_da

    goto :goto_db

    :catchall_da
    move-exception p1

    .line 242
    :goto_db
    :try_start_db
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    goto :goto_e0

    :catchall_df
    move-exception p1

    .line 243
    :goto_e0
    :try_start_e0
    throw p0
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_e8

    .line 248
    :cond_e1
    nop

    .line 249
    :try_start_e2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    goto :goto_f1

    :catchall_e6
    move-exception p0

    goto :goto_f1

    .line 246
    :catchall_e8
    move-exception p0

    move-object v0, v1

    goto :goto_ec

    :catchall_eb
    move-exception p0

    .line 248
    :goto_ec
    if-eqz v0, :cond_f1

    .line 249
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_f1
    .catchall {:try_start_e2 .. :try_end_f1} :catchall_e6

    .line 252
    :cond_f1
    :goto_f1
    return-void
.end method

.method private installApk(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 11

    .line 122
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 123
    if-nez v0, :cond_7

    return-void

    .line 125
    :cond_7
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/bootanim/sysapps"

    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_17

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 127
    :cond_17
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 128
    invoke-virtual {v1, v3, v4}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 130
    new-instance v5, Ljava/io/File;

    const-string v6, "import_tmp.apk"

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    :try_start_26
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 133
    if-nez p1, :cond_3a

    .line 134
    const-string p1, "Cannot open selected APK"

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 135
    return-void

    .line 137
    :cond_3a
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3f
    .catchall {:try_start_26 .. :try_end_3f} :catchall_13e

    .line 139
    const v6, 0x8000

    :try_start_42
    new-array v6, v6, [B

    .line 141
    :goto_44
    invoke-virtual {p1, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_4e

    .line 142
    invoke-virtual {v2, v6, v4, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_44

    .line 144
    :cond_4e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_51
    .catchall {:try_start_42 .. :try_end_51} :catchall_132

    .line 146
    :try_start_51
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_56

    :catchall_55
    move-exception p1

    .line 147
    :goto_56
    :try_start_56
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5a

    goto :goto_5c

    :catchall_5a
    move-exception p1

    .line 148
    nop

    .line 150
    :goto_5c
    :try_start_5c
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 151
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v4}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 152
    if-eqz p1, :cond_125

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_125

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_78

    goto/16 :goto_125

    .line 158
    :cond_78
    iget-object v2, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-static {v2}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 159
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 160
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 161
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->deleteRecursive(Ljava/io/File;)V

    .line 163
    :cond_8c
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 164
    invoke-virtual {v6, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 165
    invoke-virtual {v6, v3, v4}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 167
    new-instance v1, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, ".apk"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 168
    invoke-virtual {v5, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_d8

    .line 169
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 170
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->deleteRecursive(Ljava/io/File;)V

    .line 171
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to move APK to "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 172
    return-void

    .line 174
    :cond_d8
    invoke-virtual {v1, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 176
    invoke-static {v1, v6}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->extractNativeLibs(Ljava/io/File;Ljava/io/File;)V

    .line 177
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->refreshInstalledList()V

    .line 179
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "System App Added"

    .line 180
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " added to /system/"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".\n\nReboot now to mount and activate it?"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 181
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Reboot"

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$3;

    invoke-direct {v1, p0, v0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Landroid/content/Context;)V

    .line 182
    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Later"

    .line 188
    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 189
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 193
    goto :goto_160

    .line 153
    :cond_125
    :goto_125
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 154
    const-string p1, "Invalid APK file"

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_131
    .catchall {:try_start_5c .. :try_end_131} :catchall_13e

    .line 155
    return-void

    .line 146
    :catchall_132
    move-exception p2

    :try_start_133
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_136
    .catchall {:try_start_133 .. :try_end_136} :catchall_137

    goto :goto_138

    :catchall_137
    move-exception p1

    .line 147
    :goto_138
    :try_start_138
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_13b
    .catchall {:try_start_138 .. :try_end_13b} :catchall_13c

    goto :goto_13d

    :catchall_13c
    move-exception p1

    .line 148
    :goto_13d
    :try_start_13d
    throw p2
    :try_end_13e
    .catchall {:try_start_13d .. :try_end_13e} :catchall_13e

    .line 190
    :catchall_13e
    move-exception p1

    .line 191
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 192
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Install failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 194
    :goto_160
    return-void
.end method

.method private launchApkPicker(I)V
    .registers 6

    .line 88
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 90
    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 92
    :try_start_11
    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    .line 105
    goto :goto_38

    .line 93
    :catchall_15
    move-exception v0

    .line 95
    :try_start_16
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 96
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 97
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    invoke-virtual {p0, v0, p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_27

    .line 104
    goto :goto_38

    .line 99
    :catchall_27
    move-exception p1

    .line 100
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 101
    if-eqz p1, :cond_38

    .line 102
    const-string v0, "No file picker found"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 106
    :cond_38
    :goto_38
    return-void
.end method

.method private populateCategory(Landroid/content/Context;Landroidx/preference/PreferenceCategory;Ljava/lang/String;)I
    .registers 16

    .line 275
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/bootanim/sysapps"

    invoke-direct {v0, v1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 277
    const/4 v1, 0x0

    if-eqz v0, :cond_82

    array-length v2, v0

    if-nez v2, :cond_12

    goto :goto_82

    .line 278
    :cond_12
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 279
    nop

    .line 280
    array-length v2, v0

    move v3, v1

    move v4, v3

    :goto_19
    if-ge v3, v2, :cond_81

    aget-object v5, v0, v3

    .line 281
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_24

    goto :goto_7e

    .line 282
    :cond_24
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 283
    invoke-static {v5}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->computeSize(Ljava/io/File;)J

    move-result-wide v7

    .line 284
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v7, v7

    const-wide/high16 v10, 0x4130000000000000L    # 1048576.0

    div-double/2addr v7, v10

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%.1f MB"

    invoke-static {v9, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 286
    new-instance v8, Landroidx/preference/Preference;

    invoke-direct {v8, p1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 287
    invoke-virtual {v8, v1}, Landroidx/preference/Preference;->setPersistent(Z)V

    .line 288
    invoke-virtual {v8, v6}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 289
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "/system/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u2022 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " (tap to remove)"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 290
    new-instance v7, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;

    invoke-direct {v7, p0, v5, v6, p3}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 297
    invoke-virtual {p2, v8}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 298
    add-int/lit8 v4, v4, 0x1

    .line 280
    :goto_7e
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 300
    :cond_81
    return v4

    .line 277
    :cond_82
    :goto_82
    return v1
.end method

.method private static rebootDevice(Landroid/content/Context;)V
    .registers 3

    .line 323
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 324
    if-eqz v0, :cond_e

    .line 325
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 329
    :cond_e
    goto :goto_1a

    .line 327
    :catchall_f
    move-exception v0

    .line 328
    const-string v0, "Please reboot manually to apply"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 330
    :goto_1a
    return-void
.end method

.method private refreshInstalledList()V
    .registers 6

    .line 255
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 256
    const-string v1, "zest_custom_sysapp_list"

    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/PreferenceCategory;

    .line 257
    if-eqz v0, :cond_3f

    if-nez v1, :cond_11

    goto :goto_3f

    .line 258
    :cond_11
    invoke-virtual {v1}, Landroidx/preference/PreferenceCategory;->removeAll()V

    .line 260
    nop

    .line 261
    const-string v2, "app"

    invoke-direct {p0, v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->populateCategory(Landroid/content/Context;Landroidx/preference/PreferenceCategory;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    add-int/2addr v2, v3

    .line 262
    const-string v4, "priv-app"

    invoke-direct {p0, v0, v1, v4}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->populateCategory(Landroid/content/Context;Landroidx/preference/PreferenceCategory;Ljava/lang/String;)I

    move-result v4

    add-int/2addr v2, v4

    .line 264
    if-nez v2, :cond_3e

    .line 265
    new-instance v2, Landroidx/preference/Preference;

    invoke-direct {v2, v0}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 266
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setPersistent(Z)V

    .line 267
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setSelectable(Z)V

    .line 268
    const-string v0, "No custom system apps added"

    invoke-virtual {v2, v0}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 269
    const-string v0, "Use the options above to add an APK without Magisk or repacking system.img"

    invoke-virtual {v2, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 270
    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 272
    :cond_3e
    return-void

    .line 257
    :cond_3f
    :goto_3f
    return-void
.end method

.method private static sanitizeName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 334
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_36

    .line 335
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 336
    const/16 v3, 0x61

    if-lt v2, v3, :cond_18

    const/16 v3, 0x7a

    if-le v2, v3, :cond_2c

    :cond_18
    const/16 v3, 0x41

    if-lt v2, v3, :cond_20

    const/16 v3, 0x5a

    if-le v2, v3, :cond_2c

    :cond_20
    const/16 v3, 0x30

    if-lt v2, v3, :cond_28

    const/16 v3, 0x39

    if-le v2, v3, :cond_2c

    :cond_28
    const/16 v3, 0x5f

    if-ne v2, v3, :cond_30

    .line 337
    :cond_2c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_33

    .line 339
    :cond_30
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 334
    :goto_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 342
    :cond_36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_41

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_43

    :cond_41
    const-string p0, "CustomApp"

    :goto_43
    return-object p0
.end method


# virtual methods
.method protected getLogTag()Ljava/lang/String;
    .registers 2

    .line 35
    const-string v0, "CustomSystemAppFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 40
    const/4 v0, 0x0

    return v0
.end method

.method protected getPreferenceScreenResId()I
    .registers 5

    .line 45
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 46
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 47
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_custom_sysapp_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 110
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/dashboard/DashboardFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 111
    const/4 v0, -0x1

    if-ne p2, v0, :cond_24

    if-nez p3, :cond_9

    goto :goto_24

    .line 112
    :cond_9
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 113
    if-nez p2, :cond_10

    return-void

    .line 114
    :cond_10
    const/16 p3, 0x1341

    if-ne p1, p3, :cond_1a

    .line 115
    const-string p1, "app"

    invoke-direct {p0, p2, p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->installApk(Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_23

    .line 116
    :cond_1a
    const/16 p3, 0x1342

    if-ne p1, p3, :cond_23

    .line 117
    const-string p1, "priv-app"

    invoke-direct {p0, p2, p1}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->installApk(Landroid/net/Uri;Ljava/lang/String;)V

    .line 119
    :cond_23
    :goto_23
    return-void

    .line 111
    :cond_24
    :goto_24
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 52
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->bindAll()V

    .line 54
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 58
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 59
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 60
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->bindAll()V

    .line 61
    return-void
.end method
