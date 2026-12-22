.class public final La/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public volatile b:Z

.field public volatile c:Z

.field public volatile d:Ljava/lang/String;

.field public volatile e:Z

.field public volatile f:Landroid/os/IBinder;

.field public volatile g:Z

.field public volatile h:Z

.field public volatile i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Pending fingerprint..."

    iput-object v0, p0, La/d;->d:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, La/d;->e:Z

    const-string v0, "Launcher (Offline)"

    iput-object v0, p0, La/d;->i:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, La/d;->a:Landroid/content/Context;

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, La/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, La/a;-><init>(Ljava/lang/Object;I)V

    const-string p0, "d4t-fingerprint"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static a(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    const/high16 v2, 0x10000

    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_1

    invoke-virtual {v1, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    const-string v2, "0123456789ABCDEF"

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    array-length v3, v1

    mul-int/lit8 v3, v3, 0x2

    new-array v3, v3, [C

    :goto_1
    array-length v5, v1

    if-ge v4, v5, :cond_2

    aget-byte v5, v1, v4

    and-int/lit16 v6, v5, 0xff

    mul-int/lit8 v7, v4, 0x2

    ushr-int/lit8 v6, v6, 0x4

    aget-char v6, v2, v6

    aput-char v6, v3, v7

    add-int/lit8 v7, v7, 0x1

    and-int/lit8 v5, v5, 0xf

    aget-char v5, v2, v5

    aput-char v5, v3, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([C)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :goto_2
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    :try_start_3
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    return-object v0
.end method

.method public static e(Ljava/lang/String;)La/c;
    .locals 4

    const/4 v0, -0x5

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x7c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    new-instance v1, La/c;

    invoke-direct {v1, v0, p0}, La/c;-><init>(ILjava/lang/String;)V

    return-object v1

    :cond_1
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, La/c;

    invoke-direct {v3, v2, v1}, La/c;-><init>(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    new-instance v1, La/c;

    invoke-direct {v1, v0, p0}, La/c;-><init>(ILjava/lang/String;)V

    return-object v1

    :cond_2
    :goto_0
    new-instance p0, La/c;

    const-string v1, "Empty native reply"

    invoke-direct {p0, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final b(Le/d;)La/e;
    .locals 4

    if-nez p1, :cond_0

    const-string v0, "Invalid item"

    invoke-static {v0}, La/e;->a(Ljava/lang/String;)La/e;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p1, Le/d;->g:Le/j;

    sget-object v1, Le/j;->c:Le/j;

    if-ne v0, v1, :cond_1

    iget-object v0, p1, Le/d;->j:Ljava/lang/String;

    invoke-static {v0}, La/e;->a(Ljava/lang/String;)La/e;

    move-result-object v0

    return-object v0

    :cond_1
    sget-object v1, Le/j;->a:Le/j;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_2

    new-instance v0, La/e;

    const-string v1, ""

    invoke-direct {v0, v2, v3, v1}, La/e;-><init>(ZZLjava/lang/String;)V

    return-object v0

    :cond_2
    invoke-virtual {p0}, La/d;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "Disabled in Online / GWSC session (single-player offline only)"

    invoke-static {v0}, La/e;->a(Ljava/lang/String;)La/e;

    move-result-object v0

    return-object v0

    :cond_3
    iget-boolean v0, p0, La/d;->b:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, La/d;->c:Z

    if-nez v0, :cond_4

    const-string v0, "Unknown game build fingerprint \u2014 offsets disabled safely"

    invoke-static {v0}, La/e;->a(Ljava/lang/String;)La/e;

    move-result-object v0

    return-object v0

    :cond_4
    iget-object v0, p1, Le/d;->a:Ljava/lang/String;

    if-eqz v0, :cond_6

    const-string v1, "pl_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "veh_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "wpn_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "tp_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "wth_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "time_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "misc_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "spn_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ext_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_5
    new-instance v0, La/e;

    const-string v1, ""

    invoke-direct {v0, v2, v3, v1}, La/e;-><init>(ZZLjava/lang/String;)V

    return-object v0

    :cond_6
    const-string v0, "Native handler not yet implemented for this category"

    invoke-static {v0}, La/e;->a(Ljava/lang/String;)La/e;

    move-result-object v0

    return-object v0
.end method

.method public final c(Le/d;IIFLjava/lang/String;I)La/c;
    .locals 5

    const-string v0, "Native Binder command failed (fail-closed): "

    if-eqz p1, :cond_7

    iget-object v1, p1, Le/d;->g:Le/j;

    sget-object v2, Le/j;->b:Le/j;

    if-eq v1, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onCameraCommand(Le/d;)V
    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->isCachedOnlineBlocked(La/d;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance p0, La/c;

    const/4 p1, -0x3

    const-string p2, "Disabled in Online / GWSC session (single-player only)"

    invoke-direct {p0, p1, p2}, La/c;-><init>(ILjava/lang/String;)V

    return-object p0

    :cond_1
    iget-boolean v1, p0, La/d;->b:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, La/d;->c:Z

    if-nez v1, :cond_2

    iget-object v1, p0, La/d;->d:Ljava/lang/String;
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->fingerprintError(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    new-instance p0, La/c;
    const/4 p1, -0x2

    invoke-direct {p0, p1, p2}, La/c;-><init>(ILjava/lang/String;)V

    return-object p0

    :cond_2
    iget-object p0, p0, La/d;->f:Landroid/os/IBinder;

    if-eqz p0, :cond_6

    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_3

    :cond_3
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v3, -0x5

    :try_start_0
    const-string v4, "com.d4trainer.IGameSession"

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object p1, p1, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v1, p3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v1, p4}, Landroid/os/Parcel;->writeFloat(F)V

    if-eqz p5, :cond_4

    goto :goto_0

    :cond_4
    const-string p5, ""

    :goto_0
    invoke-virtual {v1, p5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v1, p6}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x5

    const/4 p2, 0x0

    invoke-interface {p0, p1, v1, v2, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->onCommandRawReply(Ljava/lang/String;)V

    invoke-static {p0}, La/d;->e(Ljava/lang/String;)La/c;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_1

    :cond_5
    :try_start_1
    new-instance p0, La/c;

    const-string p1, "Binder transaction rejected"

    invoke-direct {p0, v3, p1}, La/c;-><init>(ILjava/lang/String;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :goto_1
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    new-instance p0, La/c;

    const-string p1, "Game bridge disconnected"

    invoke-direct {p0, v3, p1}, La/c;-><init>(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_6
    :goto_3
    new-instance p0, La/c;

    const/4 p1, -0x1

    const-string p2, "Launch Story mode first (:game process not active)"

    invoke-direct {p0, p1, p2}, La/c;-><init>(ILjava/lang/String;)V

    return-object p0

    :cond_7
    :goto_4
    new-instance p0, La/c;

    const/4 p1, -0x6

    const-string p2, "Not a native Class B item"

    invoke-direct {p0, p1, p2}, La/c;-><init>(ILjava/lang/String;)V

    return-object p0
.end method

.method public final d()Z
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->isOnlineCached(La/d;)Z

    move-result v0

    return v0
.end method

.method public final f()[J
    .locals 8

    iget-object v0, p0, La/d;->f:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    :try_start_0
    const-string v4, "com.d4trainer.IGameSession"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-interface {v0, v4, v2, v3, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v3}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v4, 0x2

    new-array v4, v4, [J

    aput-wide v6, v4, v5

    int-to-long v6, v0

    const/4 v0, 0x1

    aput-wide v6, v4, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v4

    :catchall_0
    :cond_1
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    :cond_2
    :goto_0
    return-object v1
.end method

.method public final g(I)Ljava/lang/String;
    .locals 6

    iget-boolean v0, p0, La/d;->h:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget-object v0, p0, La/d;->f:Landroid/os/IBinder;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    :try_start_0
    const-string v4, "com.d4trainer.IGameSession"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const-string v4, "veh_speedo_mode"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v4, 0x3

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 v5, 0x2

    if-ne p1, v5, :cond_2

    const-string v5, "Analogue"

    goto :goto_0

    :cond_2
    const-string v5, "Digital"

    :goto_0
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v5, 0x5

    invoke-interface {v0, v5, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    :cond_4
    :goto_1
    return-object v1
.end method
