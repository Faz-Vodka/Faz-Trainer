.class public final Lcom/d4trainer/bodyguard/BodyguardNativeBridge;
.super Ljava/lang/Object;
.source "BodyguardNativeBridge.java"


# static fields
.field private static volatile initialized:Z

.field private static volatile libraryFailed:Z

.field private static volatile libraryLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryLoaded:Z

    .line 13
    sput-boolean v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryFailed:Z

    .line 14
    sput-boolean v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method private static declared-synchronized ensureLoaded()Z
    .locals 4

    const-class v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;

    monitor-enter v0

    .line 20
    :try_start_0
    sget-boolean v1, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 21
    monitor-exit v0

    return v2

    .line 23
    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryFailed:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 24
    monitor-exit v0

    return v3

    .line 27
    :cond_1
    :try_start_2
    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getBodyguardLibName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 28
    sput-boolean v2, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryLoaded:Z

    .line 29
    const-string v1, "libd4bodyguard.so loaded"

    invoke-static {v1}, La/i;->p(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 30
    monitor-exit v0

    return v2

    .line 31
    :catchall_0
    move-exception v1

    .line 32
    :try_start_3
    sput-boolean v2, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryFailed:Z

    .line 33
    const-string v2, "Failed to load libd4bodyguard.so (fail-closed)"

    invoke-static {v2, v1}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 34
    monitor-exit v0

    return v3

    .line 19
    :catchall_1
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method public static execCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;
    .locals 6

    .line 65
    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->setOnlineBlocked(Z)V

    .line 67
    const-string p0, "-3|Disabled in Online session (SP-only)"

    return-object p0

    .line 69
    :cond_0
    sget-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-nez v0, :cond_1

    .line 70
    const-string p0, "-1|Launch Story mode first (:game native not ready)"

    return-object p0

    .line 72
    :cond_1
    sget-boolean v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z

    if-nez v0, :cond_2

    .line 73
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initSafe(Z)I

    move-result v0

    .line 74
    if-eqz v0, :cond_2

    .line 75
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|Bodyguard native bridge unavailable (rc="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 79
    :cond_2
    if-eqz p4, :cond_3

    goto :goto_0

    :cond_3
    :try_start_0
    const-string p4, ""

    :goto_0
    move-object v4, p4

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v5, p5

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->nativeExecCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 80
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    const-string p0, "-5|Empty bodyguard native reply"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    return-object p0

    .line 81
    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 82
    const-string p1, "BodyguardNativeBridge.execCommand error"

    invoke-static {p1, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    const-string p0, "-5|Bodyguard native call failed"

    return-object p0
.end method

.method public static declared-synchronized initSafe(Z)I
    .locals 5

    const-class v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;

    monitor-enter v0

    .line 39
    :try_start_0
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->ensureLoaded()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 40
    monitor-exit v0

    const/4 p0, -0x1

    return p0

    .line 43
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->nativeInit(Z)I

    move-result v2

    .line 44
    if-nez v2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_0
    sput-boolean v3, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z

    .line 45
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BodyguardNativeBridge.initSafe rc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " online="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    monitor-exit v0

    return v2

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    :try_start_2
    sput-boolean v1, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z

    .line 49
    const-string v1, "BodyguardNativeBridge.initSafe failed"

    invoke-static {v1, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 50
    monitor-exit v0

    const/4 p0, -0x5

    return p0

    .line 38
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static native nativeExecCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;
.end method

.method private static native nativeInit(Z)I
.end method

.method private static native nativeSetOnlineBlocked(Z)V
.end method

.method private static native nativeShutdown()V
.end method

.method public static setOnlineBlocked(Z)V
    .locals 1

    .line 55
    sget-boolean v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryLoaded:Z

    if-nez v0, :cond_0

    .line 56
    return-void

    .line 59
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->nativeSetOnlineBlocked(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    goto :goto_0

    .line 60
    :catchall_0
    move-exception p0

    .line 62
    :goto_0
    return-void
.end method

.method public static declared-synchronized shutdown()V
    .locals 4

    const-class v0, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;

    monitor-enter v0

    .line 88
    :try_start_0
    sget-boolean v1, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->libraryLoaded:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 89
    sput-boolean v2, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 90
    monitor-exit v0

    return-void

    .line 93
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->nativeShutdown()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    :goto_0
    :try_start_2
    sput-boolean v2, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 98
    goto :goto_1

    .line 94
    :catchall_0
    move-exception v1

    .line 95
    :try_start_3
    const-string v3, "BodyguardNativeBridge.shutdown error"

    invoke-static {v3, v1}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    .line 99
    :goto_1
    monitor-exit v0

    return-void

    .line 97
    :catchall_1
    move-exception v1

    :try_start_4
    sput-boolean v2, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initialized:Z

    .line 98
    throw v1

    .line 87
    :catchall_2
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v1
.end method
