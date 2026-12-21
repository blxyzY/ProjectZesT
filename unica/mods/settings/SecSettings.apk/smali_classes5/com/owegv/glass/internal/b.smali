.class public final Lcom/owegv/glass/internal/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:[B

.field public final b:[B

.field public final c:[B

.field public final d:J


# direct methods
.method public constructor <init>([B[B[BJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/owegv/glass/internal/b;->a:[B

    .line 3
    iput-object p2, p0, Lcom/owegv/glass/internal/b;->b:[B

    .line 4
    iput-object p3, p0, Lcom/owegv/glass/internal/b;->c:[B

    .line 5
    iput-wide p4, p0, Lcom/owegv/glass/internal/b;->d:J

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 5

    .line 1
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 2
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    iget-object v2, p0, Lcom/owegv/glass/internal/b;->a:[B

    const-string v3, "AES"

    invoke-direct {v1, v2, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v2, Ljavax/crypto/spec/GCMParameterSpec;

    iget-object v3, p0, Lcom/owegv/glass/internal/b;->b:[B

    const/16 v4, 0x80

    invoke-direct {v2, v4, v3}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 4
    iget-object v1, p0, Lcom/owegv/glass/internal/b;->c:[B

    invoke-virtual {v0, v1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    .line 6
    const/4 v1, 0x0

    :try_start_0
    array-length v2, v0

    const/high16 v3, 0x10000

    if-gt v2, v3, :cond_0

    .line 7
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    return-object v2

    .line 9
    :cond_0
    :try_start_1
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Invalid shader size"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    :catchall_0
    move-exception v2

    .line 9
    nop

    .line 11
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    throw v2
.end method
