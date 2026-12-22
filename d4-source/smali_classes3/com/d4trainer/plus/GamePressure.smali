.class public final Lcom/d4trainer/plus/GamePressure;
.super Ljava/lang/Object;
.source "GamePressure.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final INSTANCE:Lcom/d4trainer/plus/GamePressure;

.field private static final MIB:J = 0x100000L


# instance fields
.field private volatile busy:Z

.field private heavy:Z

.field private info:Landroid/app/ActivityManager$MemoryInfo;

.field private lastAllocated:J

.field private lastReport:J

.field private lastRss:J

.field private manager:Landroid/app/ActivityManager;

.field private volatile nextCheck:J

.field private nextPurge:J

.field private nextReport:J

.field private nextTrim:J

.field private pageSize:J

.field private purges:I

.field private recorded:Z

.field private session:Ljava/lang/String;

.field private final statm:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/GamePressure;

    invoke-direct {v0}, Lcom/d4trainer/plus/GamePressure;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x60

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/d4trainer/plus/GamePressure;->statm:[B

    return-void
.end method

.method public static appendSession(Ljava/lang/StringBuilder;Landroid/app/ApplicationExitInfo;)V
    .locals 2

    :try_start_0
    invoke-virtual {p1}, Landroid/app/ApplicationExitInfo;->getProcessStateSummary()[B

    move-result-object p1

    if-eqz p1, :cond_2

    array-length v0, p1

    const/16 v1, 0x80

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string p1, "D4-25S "

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "D4-25M "

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception p0

    :cond_3
    :goto_1
    nop

    return-void
.end method

.method static critical(ZJJ)Z
    .locals 2

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-lez p0, :cond_0

    cmp-long p0, p1, p3

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static nearLimit(JJJ)Z
    .locals 2

    const-wide v0, 0x80000000L

    cmp-long p0, p0, v0

    if-ltz p0, :cond_0

    const-wide/16 p0, 0x0

    cmp-long v0, p2, p0

    if-lez v0, :cond_0

    cmp-long p0, p4, p0

    if-lez p0, :cond_0

    const-wide/32 p0, 0x30000000

    add-long/2addr p4, p0

    cmp-long p0, p2, p4

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private observeLargeAssets(JZ)V
    .locals 22

    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/d4trainer/plus/GamePressure;->residentBytes()J

    move-result-wide v2

    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v14

    invoke-static {}, Landroid/os/Debug;->getNativeHeapFreeSize()J

    move-result-wide v8

    iget-object v4, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v4, v4, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-object v6, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v6, v6, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    invoke-static/range {v2 .. v7}, Lcom/d4trainer/plus/GamePressure;->nearLimit(JJJ)Z

    move-result v16

    iget-wide v4, v0, Lcom/d4trainer/plus/GamePressure;->nextPurge:J

    cmp-long v4, p1, v4

    const/16 v17, 0x0

    if-ltz v4, :cond_3

    if-nez p3, :cond_2

    if-eqz v16, :cond_1

    const-wide/32 v6, 0x1800000

    cmp-long v4, v8, v6

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    move-wide v4, v8

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    iget-wide v6, v0, Lcom/d4trainer/plus/GamePressure;->lastRss:J

    iget-wide v10, v0, Lcom/d4trainer/plus/GamePressure;->lastAllocated:J

    sub-long/2addr v10, v14

    iget-object v4, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v12, v4, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-object v4, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    move-wide/from16 v18, v6

    iget-wide v5, v4, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    move-wide/from16 v20, v5

    move-wide v4, v2

    move-wide v2, v8

    move-wide v8, v10

    move-wide v10, v12

    move-wide/from16 v12, v20

    move-wide/from16 v6, v18

    const/4 v1, 0x1

    invoke-static/range {v2 .. v13}, Lcom/d4trainer/plus/GamePressure;->shouldPurge(JJJJJJ)Z

    move-result v6

    move-wide/from16 v20, v4

    move-wide v4, v2

    move-wide/from16 v2, v20

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_2
    move-wide v4, v8

    const/4 v1, 0x1

    :goto_1
    move v6, v1

    goto :goto_2

    :cond_3
    move-wide v4, v8

    const/4 v1, 0x1

    :cond_4
    move/from16 v6, v17

    :goto_2
    iput-wide v14, v0, Lcom/d4trainer/plus/GamePressure;->lastAllocated:J

    iput-wide v2, v0, Lcom/d4trainer/plus/GamePressure;->lastRss:J

    nop

    if-eqz v6, :cond_6

    if-eqz v16, :cond_5

    const/16 v6, 0x1f40

    goto :goto_3

    :cond_5
    const/16 v6, 0x2ee0

    :goto_3
    int-to-long v6, v6

    add-long v6, p1, v6

    iput-wide v6, v0, Lcom/d4trainer/plus/GamePressure;->nextPurge:J

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->nativePurgeIdleHeap()Z

    move-result v17

    if-eqz v17, :cond_6

    iget v6, v0, Lcom/d4trainer/plus/GamePressure;->purges:I

    add-int/2addr v6, v1

    iput v6, v0, Lcom/d4trainer/plus/GamePressure;->purges:I

    :cond_6
    if-eqz p3, :cond_7

    iget-boolean v6, v0, Lcom/d4trainer/plus/GamePressure;->recorded:Z

    if-eqz v6, :cond_9

    :cond_7
    iget-wide v6, v0, Lcom/d4trainer/plus/GamePressure;->nextReport:J

    cmp-long v6, p1, v6

    if-ltz v6, :cond_a

    if-nez v16, :cond_9

    iget-wide v6, v0, Lcom/d4trainer/plus/GamePressure;->lastReport:J

    sub-long v6, v2, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/32 v8, 0x10000000

    cmp-long v6, v6, v8

    if-gez v6, :cond_9

    if-eqz v17, :cond_8

    iget v6, v0, Lcom/d4trainer/plus/GamePressure;->purges:I

    if-ne v6, v1, :cond_8

    goto :goto_4

    :cond_8
    move/from16 v1, p3

    goto :goto_5

    :cond_9
    :goto_4
    iput-wide v2, v0, Lcom/d4trainer/plus/GamePressure;->lastReport:J

    const-wide/16 v6, 0x7530

    add-long v6, p1, v6

    iput-wide v6, v0, Lcom/d4trainer/plus/GamePressure;->nextReport:J

    move/from16 v1, p3

    iput-boolean v1, v0, Lcom/d4trainer/plus/GamePressure;->recorded:Z

    const/16 v6, 0x14

    shr-long/2addr v2, v6

    shr-long/2addr v4, v6

    iget-object v7, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v7, v7, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    shr-long/2addr v7, v6

    iget-object v9, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v9, v9, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    shr-long/2addr v9, v6

    iget v6, v0, Lcom/d4trainer/plus/GamePressure;->purges:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " rssMiB="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " idleMiB="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " free="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " lim="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " p="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/d4trainer/plus/GamePressure;->record(Ljava/lang/String;)V

    goto :goto_5

    :cond_a
    move/from16 v1, p3

    :goto_5
    if-nez v1, :cond_b

    if-nez v16, :cond_b

    iget-object v1, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v1, v1, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_d

    iget-object v1, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v1, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-object v3, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v3, v3, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    const-wide/32 v5, 0x20000000

    add-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-gez v1, :cond_d

    :cond_b
    if-eqz v16, :cond_c

    const/16 v1, 0x7d0

    goto :goto_6

    :cond_c
    const/16 v1, 0xfa0

    :goto_6
    int-to-long v1, v1

    add-long v1, p1, v1

    iput-wide v1, v0, Lcom/d4trainer/plus/GamePressure;->nextCheck:J

    :cond_d
    return-void
.end method

.method private record(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/GamePressure;->manager:Landroid/app/ActivityManager;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/GamePressure;->session:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/GamePressure;->manager:Landroid/app/ActivityManager;

    array-length v1, p1

    const/16 v2, 0x80

    if-gt v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/app/ActivityManager;->setProcessStateSummary([B)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    :cond_1
    :goto_1
    nop

    return-void
.end method

.method private residentBytes()J
    .locals 7

    const-wide/16 v0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    const-string v3, "/proc/self/statm"

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-wide v3, p0, Lcom/d4trainer/plus/GamePressure;->pageSize:J

    cmp-long v3, v3, v0

    if-gtz v3, :cond_0

    sget v3, Landroid/system/OsConstants;->_SC_PAGESIZE:I

    invoke-static {v3}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/d4trainer/plus/GamePressure;->pageSize:J

    :cond_0
    iget-object v3, p0, Lcom/d4trainer/plus/GamePressure;->statm:[B

    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    iget-object v4, p0, Lcom/d4trainer/plus/GamePressure;->statm:[B

    iget-wide v5, p0, Lcom/d4trainer/plus/GamePressure;->pageSize:J

    invoke-static {v4, v3, v5, v6}, Lcom/d4trainer/plus/GamePressure;->residentFromStatm([BIJ)J

    move-result-wide v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    move-wide v3, v0

    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return-wide v3

    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v2

    return-wide v0
.end method

.method static residentFromStatm([BIJ)J
    .locals 16

    move/from16 v0, p1

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-gtz v3, :cond_0

    return-wide v1

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x30

    if-ge v3, v0, :cond_1

    aget-byte v5, p0, v3

    if-lt v5, v4, :cond_1

    aget-byte v5, p0, v3

    const/16 v6, 0x39

    if-gt v5, v6, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_9

    if-eq v3, v0, :cond_9

    aget-byte v5, p0, v3

    const/16 v6, 0x20

    if-eq v5, v6, :cond_2

    goto :goto_4

    :cond_2
    :goto_1
    if-ge v3, v0, :cond_3

    aget-byte v5, p0, v3

    if-ne v5, v6, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    move-wide v7, v1

    :goto_2
    if-ge v3, v0, :cond_8

    aget-byte v5, p0, v3

    sub-int/2addr v5, v4

    aget-byte v9, p0, v3

    const-wide v10, 0x7fffffffffffffffL

    if-ne v9, v6, :cond_5

    div-long v10, v10, p2

    cmp-long v0, v7, v10

    if-gtz v0, :cond_4

    mul-long v1, v7, p2

    :cond_4
    return-wide v1

    :cond_5
    if-ltz v5, :cond_7

    const/16 v9, 0x9

    if-gt v5, v9, :cond_7

    int-to-long v12, v5

    sub-long/2addr v10, v12

    const-wide/16 v14, 0xa

    div-long/2addr v10, v14

    cmp-long v5, v7, v10

    if-lez v5, :cond_6

    goto :goto_3

    :cond_6
    mul-long/2addr v7, v14

    add-long/2addr v7, v12

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_7
    :goto_3
    return-wide v1

    :cond_8
    return-wide v1

    :cond_9
    :goto_4
    return-wide v1
.end method

.method public static sample()V
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    iget-object v1, v0, Lcom/d4trainer/plus/GamePressure;->manager:Landroid/app/ActivityManager;

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lcom/d4trainer/plus/GamePressure;->busy:Z

    if-nez v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/d4trainer/plus/GamePressure;->nextCheck:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/d4trainer/plus/GamePressure;->busy:Z

    :try_start_0
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ForkJoinPool;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/d4trainer/plus/GamePressure;->busy:Z

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method static shouldPurge(JJJJJJ)Z
    .locals 9

    const-wide/32 v0, 0x1000000

    cmp-long v2, p0, v0

    const/4 v3, 0x0

    if-gez v2, :cond_0

    return v3

    :cond_0
    const-wide/16 v4, 0x0

    cmp-long v2, p10, v4

    const/4 v6, 0x1

    if-lez v2, :cond_1

    cmp-long v2, p8, v4

    if-lez v2, :cond_1

    const-wide/32 v7, 0x10000000

    add-long v7, p10, v7

    cmp-long v2, p8, v7

    if-gtz v2, :cond_1

    move v2, v6

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    cmp-long v4, p4, v4

    const-wide/32 v7, 0x4000000

    if-lez v4, :cond_2

    sub-long p4, p2, p4

    cmp-long p4, p4, v7

    if-ltz p4, :cond_2

    move p4, v6

    goto :goto_1

    :cond_2
    move p4, v3

    :goto_1
    if-nez v2, :cond_3

    if-nez p4, :cond_3

    cmp-long p4, p6, v0

    if-gez p4, :cond_3

    const-wide p4, 0xc0000000L

    cmp-long p2, p2, p4

    if-ltz p2, :cond_4

    cmp-long p0, p0, v7

    if-ltz p0, :cond_4

    :cond_3
    move v3, v6

    :cond_4
    return v3
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    sget-object v0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    iput-object v1, v0, Lcom/d4trainer/plus/GamePressure;->manager:Landroid/app/ActivityManager;

    sget-object v0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    iput-object v1, v0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    sget-object v0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    invoke-static {p0}, Lcom/d4trainer/plus/LaunchCheck;->heavy(Landroid/content/Context;)Z

    move-result p0

    iput-boolean p0, v0, Lcom/d4trainer/plus/GamePressure;->heavy:Z

    sget-object p0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    sget-object v0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    iget-boolean v0, v0, Lcom/d4trainer/plus/GamePressure;->heavy:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "D4-25M engine="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " tier="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " mods="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " large="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/GamePressure;->session:Ljava/lang/String;

    sget-object p0, Lcom/d4trainer/plus/GamePressure;->INSTANCE:Lcom/d4trainer/plus/GamePressure;

    const-string p1, ""

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/GamePressure;->record(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    nop

    return-void

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x1f40

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/d4trainer/plus/GamePressure;->nextCheck:J

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/d4trainer/plus/GamePressure;->manager:Landroid/app/ActivityManager;

    iget-object v4, p0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    invoke-virtual {v3, v4}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-object v3, p0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-boolean v3, v3, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    iget-object v4, p0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v4, v4, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-object v6, p0, Lcom/d4trainer/plus/GamePressure;->info:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v6, v6, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    invoke-static {v3, v4, v5, v6, v7}, Lcom/d4trainer/plus/GamePressure;->critical(ZJJ)Z

    move-result v3

    invoke-direct {p0, v0, v1, v3}, Lcom/d4trainer/plus/GamePressure;->observeLargeAssets(JZ)V

    if-eqz v3, :cond_1

    iget-wide v3, p0, Lcom/d4trainer/plus/GamePressure;->nextTrim:J

    cmp-long v3, v0, v3

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x7530

    add-long/2addr v3, v0

    iput-wide v3, p0, Lcom/d4trainer/plus/GamePressure;->nextTrim:J

    const/16 v3, 0xf

    invoke-static {v3}, Lcom/d4trainer/plus/D4ExtBridge;->onTrimMemory(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    iput-boolean v2, p0, Lcom/d4trainer/plus/GamePressure;->busy:Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v3

    const-wide/32 v3, 0xea60

    add-long/2addr v0, v3

    :try_start_1
    iput-wide v0, p0, Lcom/d4trainer/plus/GamePressure;->nextCheck:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    iput-boolean v2, p0, Lcom/d4trainer/plus/GamePressure;->busy:Z

    return-void

    :goto_2
    iput-boolean v2, p0, Lcom/d4trainer/plus/GamePressure;->busy:Z

    throw v0
.end method
