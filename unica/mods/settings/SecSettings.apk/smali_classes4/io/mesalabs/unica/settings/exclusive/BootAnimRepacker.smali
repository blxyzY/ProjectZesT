.class public final Lio/mesalabs/unica/settings/exclusive/BootAnimRepacker;
.super Ljava/lang/Object;
.source "BootAnimRepacker.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static repackToStoredZip(Ljava/io/File;Ljava/io/File;)Z
    .registers 19

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "/"

    const-string v3, "\n"

    const/4 v4, 0x0

    if-eqz v0, :cond_1d7

    if-eqz v1, :cond_1d7

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_16

    move v15, v4

    goto/16 :goto_1d8

    .line 24
    :cond_16
    new-instance v5, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".stored.tmp"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 25
    :try_start_36
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_1d0

    .line 26
    :try_start_3b
    new-instance v7, Ljava/util/zip/ZipOutputStream;

    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v8}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_45
    .catchall {:try_start_3b .. :try_end_45} :catchall_1c2

    .line 27
    :try_start_45
    invoke-virtual {v7, v4}, Ljava/util/zip/ZipOutputStream;->setMethod(I)V

    .line 28
    invoke-virtual {v7, v4}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    .line 29
    const/16 v8, 0x4000

    new-array v8, v8, [B

    .line 30
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v9

    .line 31
    move v10, v4

    .line 32
    :goto_54
    invoke-interface {v9}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v11
    :try_end_58
    .catchall {:try_start_45 .. :try_end_58} :catchall_1b4

    const/4 v12, 0x1

    if-eqz v11, :cond_16b

    .line 33
    :try_start_5b
    invoke-interface {v9}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/zip/ZipEntry;

    .line 34
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    .line 35
    if-eqz v13, :cond_15b

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_15b

    const-string v14, ".."

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_7a

    move v15, v4

    move-object/from16 v16, v5

    goto/16 :goto_15e

    .line 36
    :cond_7a
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v14
    :try_end_7e
    .catchall {:try_start_5b .. :try_end_7e} :catchall_163

    if-eqz v14, :cond_bc

    .line 37
    :try_start_80
    new-instance v11, Ljava/util/zip/ZipEntry;

    invoke-virtual {v13, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_89

    :goto_88
    goto :goto_9b

    :cond_89
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_88

    :goto_9b
    invoke-direct {v11, v13}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 38
    invoke-virtual {v11, v4}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 39
    const-wide/16 v12, 0x0

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 40
    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 41
    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 42
    invoke-virtual {v7, v11}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 43
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_b2
    .catchall {:try_start_80 .. :try_end_b2} :catchall_b7

    .line 44
    move v15, v4

    move-object/from16 v16, v5

    goto/16 :goto_15e

    .line 25
    :catchall_b7
    move-exception v0

    move-object v1, v0

    move-object v2, v5

    goto/16 :goto_1b7

    .line 46
    :cond_bc
    :try_start_bc
    new-instance v14, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v14}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 47
    invoke-virtual {v6, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v11
    :try_end_c5
    .catchall {:try_start_bc .. :try_end_c5} :catchall_163

    .line 49
    :goto_c5
    :try_start_c5
    invoke-virtual {v11, v8}, Ljava/io/InputStream;->read([B)I

    move-result v15
    :try_end_c9
    .catchall {:try_start_c5 .. :try_end_c9} :catchall_14b

    if-lez v15, :cond_d6

    :try_start_cb
    invoke-virtual {v14, v8, v4, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_ce
    .catchall {:try_start_cb .. :try_end_ce} :catchall_cf

    goto :goto_c5

    .line 47
    :catchall_cf
    move-exception v0

    move-object v1, v0

    move v15, v4

    move-object/from16 v16, v5

    goto/16 :goto_150

    .line 50
    :cond_d6
    if-eqz v11, :cond_db

    :try_start_d8
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_b7

    .line 51
    :cond_db
    :try_start_db
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v11

    .line 52
    const-string v14, "desc.txt"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14
    :try_end_e5
    .catchall {:try_start_db .. :try_end_e5} :catchall_163

    if-eqz v14, :cond_119

    .line 53
    nop

    .line 54
    :try_start_e8
    new-instance v10, Ljava/lang/String;

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v11, v14}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v11, "\r\n"

    .line 55
    invoke-virtual {v10, v11, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "\r"

    .line 56
    invoke-virtual {v10, v11, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    .line 57
    invoke-virtual {v10, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_112

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 58
    :cond_112
    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v11
    :try_end_118
    .catchall {:try_start_e8 .. :try_end_118} :catchall_b7

    move v10, v12

    .line 60
    :cond_119
    :try_start_119
    new-instance v12, Ljava/util/zip/CRC32;

    invoke-direct {v12}, Ljava/util/zip/CRC32;-><init>()V

    .line 61
    invoke-virtual {v12, v11}, Ljava/util/zip/CRC32;->update([B)V

    .line 62
    new-instance v14, Ljava/util/zip/ZipEntry;

    invoke-direct {v14, v13}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 63
    invoke-virtual {v14, v4}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 64
    array-length v13, v11
    :try_end_12a
    .catchall {:try_start_119 .. :try_end_12a} :catchall_163

    move v15, v4

    move-object/from16 v16, v5

    int-to-long v4, v13

    :try_start_12e
    invoke-virtual {v14, v4, v5}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 65
    array-length v4, v11

    int-to-long v4, v4

    invoke-virtual {v14, v4, v5}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 66
    invoke-virtual {v12}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    invoke-virtual {v14, v4, v5}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 67
    invoke-virtual {v7, v14}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 68
    invoke-virtual {v7, v11}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 69
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_146
    .catchall {:try_start_12e .. :try_end_146} :catchall_183

    .line 70
    move v4, v15

    move-object/from16 v5, v16

    goto/16 :goto_54

    .line 47
    :catchall_14b
    move-exception v0

    move v15, v4

    move-object/from16 v16, v5

    move-object v1, v0

    :goto_150
    if-eqz v11, :cond_15a

    :try_start_152
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_155
    .catchall {:try_start_152 .. :try_end_155} :catchall_156

    goto :goto_15a

    :catchall_156
    move-exception v0

    :try_start_157
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15a
    :goto_15a
    throw v1
    :try_end_15b
    .catchall {:try_start_157 .. :try_end_15b} :catchall_183

    .line 35
    :cond_15b
    move v15, v4

    move-object/from16 v16, v5

    .line 32
    :goto_15e
    move v4, v15

    move-object/from16 v5, v16

    goto/16 :goto_54

    .line 25
    :catchall_163
    move-exception v0

    move v15, v4

    move-object/from16 v16, v5

    :goto_167
    move-object v1, v0

    move-object/from16 v2, v16

    goto :goto_1b7

    .line 71
    :cond_16b
    move v15, v4

    move-object/from16 v16, v5

    :try_start_16e
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->finish()V
    :try_end_171
    .catchall {:try_start_16e .. :try_end_171} :catchall_1b0

    .line 72
    if-nez v10, :cond_185

    .line 73
    :try_start_173
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->delete()Z
    :try_end_176
    .catchall {:try_start_173 .. :try_end_176} :catchall_183

    .line 74
    nop

    .line 76
    :try_start_177
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_17a
    .catchall {:try_start_177 .. :try_end_17a} :catchall_17e

    :try_start_17a
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_17d
    .catchall {:try_start_17a .. :try_end_17d} :catchall_1a8

    .line 74
    return v15

    .line 25
    :catchall_17e
    move-exception v0

    move-object v1, v0

    move-object/from16 v2, v16

    goto :goto_1c5

    :catchall_183
    move-exception v0

    goto :goto_167

    .line 76
    :cond_185
    :try_start_185
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_188
    .catchall {:try_start_185 .. :try_end_188} :catchall_1ac

    :try_start_188
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_18b
    .catchall {:try_start_188 .. :try_end_18b} :catchall_1a8

    .line 79
    nop

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 81
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_198

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 82
    :cond_198
    move-object/from16 v2, v16

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    .line 83
    if-eqz v0, :cond_1a4

    .line 84
    invoke-virtual {v1, v12, v15}, Ljava/io/File;->setReadable(ZZ)Z

    goto :goto_1a7

    .line 86
    :cond_1a4
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 88
    :goto_1a7
    return v0

    .line 76
    :catchall_1a8
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_1d2

    .line 25
    :catchall_1ac
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_1c4

    :catchall_1b0
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_1b6

    :catchall_1b4
    move-exception v0

    move-object v2, v5

    :goto_1b6
    move-object v1, v0

    :goto_1b7
    :try_start_1b7
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1ba
    .catchall {:try_start_1b7 .. :try_end_1ba} :catchall_1bb

    goto :goto_1bf

    :catchall_1bb
    move-exception v0

    :try_start_1bc
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1bf
    throw v1
    :try_end_1c0
    .catchall {:try_start_1bc .. :try_end_1c0} :catchall_1c0

    :catchall_1c0
    move-exception v0

    goto :goto_1c4

    :catchall_1c2
    move-exception v0

    move-object v2, v5

    :goto_1c4
    move-object v1, v0

    :goto_1c5
    :try_start_1c5
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1c8
    .catchall {:try_start_1c5 .. :try_end_1c8} :catchall_1c9

    goto :goto_1cd

    :catchall_1c9
    move-exception v0

    :try_start_1ca
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1cd
    throw v1
    :try_end_1ce
    .catchall {:try_start_1ca .. :try_end_1ce} :catchall_1ce

    .line 76
    :catchall_1ce
    move-exception v0

    goto :goto_1d2

    :catchall_1d0
    move-exception v0

    move-object v2, v5

    .line 77
    :goto_1d2
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 78
    const/4 v15, 0x0

    return v15

    .line 23
    :cond_1d7
    move v15, v4

    :goto_1d8
    return v15
.end method
