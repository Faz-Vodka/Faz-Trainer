.class public final La/h;
.super Landroid/os/Binder;
.source "SourceFile"


# static fields
.field private static a:I

.field private static b:I

.field private static c:J

.field private static volatile d:Z


# direct methods
.method private static a()I
    .locals 14

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    sget v0, La/h;->b:I

    if-lez v0, :cond_0

    sget-wide v2, La/h;->c:J

    sub-long v4, v10, v2

    const-wide/32 v6, 0x389fd980

    cmp-long v1, v4, v6

    if-gez v1, :cond_0

    return v0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    const-string v2, "/proc/self/statm"

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x40

    new-array v2, v2, [B

    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    if-gtz v3, :cond_1

    return v0

    :cond_1
    const/4 v4, 0x0

    const/16 v5, 0x20

    :goto_0
    if-ge v4, v3, :cond_2

    aget-byte v6, v2, v4

    if-eq v6, v5, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ge v4, v3, :cond_3

    aget-byte v6, v2, v4

    if-ne v6, v5, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    const-wide/16 v6, 0x0

    const-wide/16 v8, 0xa

    :goto_2
    if-ge v4, v3, :cond_4

    aget-byte v1, v2, v4

    add-int/lit8 v1, v1, -0x30

    if-ltz v1, :cond_4

    const/16 v5, 0x9

    if-gt v1, v5, :cond_4

    mul-long/2addr v6, v8

    int-to-long v8, v1

    add-long/2addr v6, v8

    const-wide/16 v8, 0xa

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    sget v1, La/h;->a:I

    if-gtz v1, :cond_6

    sget v1, Landroid/system/OsConstants;->_SC_PAGESIZE:I

    invoke-static {v1}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v8

    const/16 v1, 0xa

    ushr-long/2addr v8, v1

    long-to-int v1, v8

    if-gtz v1, :cond_5

    const/4 v1, 0x4

    :cond_5
    sput v1, La/h;->a:I

    :cond_6
    int-to-long v8, v1

    mul-long/2addr v6, v8

    long-to-int v1, v6

    sput v1, La/h;->b:I

    sput-wide v10, La/h;->c:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    return v0
.end method

.method public static b(Ljava/lang/String;)V
    .locals 15

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    sget-boolean v0, La/h;->d:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, La/h;->d:Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setPriority(I)V

    new-instance v1, Ljava/io/File;

    const-string v2, "d4t_speedo.shm"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x40

    cmp-long v1, v4, v6

    if-gez v1, :cond_1

    invoke-virtual {v2, v6, v7}, Ljava/io/RandomAccessFile;->setLength(J)V

    :cond_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4

    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x40

    invoke-virtual/range {v4 .. v9}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v13

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/channels/FileChannel;->close()V

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "/proc/self/statm"

    const-string v3, "r"

    invoke-direct {v1, v2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v14, v1

    const/16 v1, 0x40

    new-array v12, v1, [B

    sget v11, La/h;->a:I

    if-gtz v11, :cond_3

    sget v1, Landroid/system/OsConstants;->_SC_PAGESIZE:I

    invoke-static {v1}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v2

    const/16 v1, 0xa

    ushr-long/2addr v2, v1

    long-to-int v11, v2

    if-gtz v11, :cond_2

    const/4 v11, 0x4

    :cond_2
    sput v11, La/h;->a:I

    :cond_3
    :goto_0
    sget-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-eqz v1, :cond_9

    const/16 v1, 0x20

    invoke-virtual {v13, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v13}, Lcom/d4trainer/perf/PerfRuntime;->waitForRamHudEnabled(Ljava/nio/MappedByteBuffer;)V

    goto :goto_0

    :cond_4
    const-wide/16 v2, 0x0

    invoke-virtual {v14, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v14, v12}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v1

    if-lez v1, :cond_8

    const/4 v2, 0x0

    const/16 v3, 0x20

    :goto_1
    if-ge v2, v1, :cond_5

    aget-byte v4, v12, v2

    if-eq v4, v3, :cond_5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    if-ge v2, v1, :cond_6

    aget-byte v4, v12, v2

    if-ne v4, v3, :cond_6

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    const-wide/16 v6, 0x0

    const-wide/16 v8, 0xa

    :goto_3
    if-ge v2, v1, :cond_7

    aget-byte v4, v12, v2

    add-int/lit8 v4, v4, -0x30

    if-ltz v4, :cond_7

    const/16 v5, 0x9

    if-gt v4, v5, :cond_7

    mul-long/2addr v6, v8

    int-to-long v8, v4

    add-long/2addr v6, v8

    const-wide/16 v8, 0xa

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_7
    int-to-long v8, v11

    mul-long/2addr v6, v8

    long-to-int v1, v6

    const/16 v2, 0x24

    invoke-virtual {v13, v2, v1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x28

    const v3, 0x52414d31

    invoke-virtual {v13, v2, v3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :cond_8
    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    goto/16 :goto_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_9
    const/4 v0, 0x0

    if-eqz v13, :cond_a

    :try_start_1
    const/16 v1, 0x28

    invoke-virtual {v13, v1, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v1, 0x24

    invoke-virtual {v13, v1, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_a
    if-eqz v14, :cond_b

    :try_start_2
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_b
    sput-boolean v0, La/h;->d:Z

    :cond_c
    return-void
.end method


# virtual methods
.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 9

    const/4 v0, 0x2

    const-string v1, "com.d4trainer.IGameSession"

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {v2}, Lcom/d4trainer/adapter/NativeBridge;->g(Z)V

    invoke-static {v2}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->setOnlineBlocked(Z)V

    :cond_0
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    sget-object p0, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-object p0, p0, La/c;->b:Ljava/lang/String;

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->c()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->e()J

    move-result-wide p0

    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->d()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_6

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v6

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {v2}, Lcom/d4trainer/adapter/NativeBridge;->g(Z)V

    invoke-static {v2}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->setOnlineBlocked(Z)V

    const-string p0, "-3|Disabled in Online session (SP-only)"

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    const-string v0, "pl_bg_"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ext

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->execCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_ext
    const-string v0, "ext_"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/D4ExtBridge;->execBinderCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_5
    invoke-static {v3, v4, v5, v7}, Lcom/d4trainer/plus/D4ExtBridge;->interceptNativeBridgeCommand(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :goto_0

    invoke-static {v3, v4, v5, v7}, Lcom/d4trainer/plus/D4ExtBridge;->onNativeBridgeCommand(Ljava/lang/String;IILjava/lang/String;)V

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/adapter/NativeBridge;->b(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_6
    const/4 v0, 0x6

    if-ne p1, v0, :cond_7

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->e()J

    move-result-wide v3

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->notifyRamMonitor()V

    invoke-static {}, La/h;->a()I

    move-result p0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_7
    const/4 v0, 0x7

    if-ne p1, v0, :cond_8

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->notifyRamMonitor()V

    return v2

    :cond_8
    const/16 v0, 0x65

    if-lt p1, v0, :cond_9

    const/16 v0, 0x6a

    if-gt p1, v0, :cond_9

    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result v0

    if-eqz v0, :cond_ext_tx

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/d4trainer/adapter/NativeBridge;->g(Z)V

    invoke-static {v2}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->setOnlineBlocked(Z)V

    if-eqz p3, :cond_ext_blocked_ret

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const/16 v0, 0x66

    if-ne p1, v0, :cond_ext_blocked_ret

    const-string v3, "-3|Disabled in Online session (SP-only)"

    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_ext_blocked_ret
    return v2

    :cond_ext_tx
    invoke-static {p1, p2, p3}, Lcom/d4trainer/plus/D4ExtBridge;->handleExtraTransact(ILandroid/os/Parcel;Landroid/os/Parcel;)Z

    move-result v0

    if-eqz v0, :cond_9

    return v2

    :cond_9
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0
.end method
