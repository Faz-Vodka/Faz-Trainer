.class public final Lcom/d4trainer/adapter/NativeBridge;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile a:Z = false

.field public static volatile b:Z = false

.field public static volatile c:Ljava/lang/String; = ""


# direct methods
.method public static declared-synchronized a()Z
    .locals 6

    const-string v0, "Failed to load libd4trainer.so (failing closed): "

    const-class v1, Lcom/d4trainer/adapter/NativeBridge;

    monitor-enter v1

    :try_start_0
    sget-boolean v2, Lcom/d4trainer/adapter/NativeBridge;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    monitor-exit v1

    return v3

    :cond_0
    :try_start_1
    const/4 v4, 0x0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    sput-boolean v3, Lcom/d4trainer/adapter/NativeBridge;->a:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getTrainerLibName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    sput-boolean v3, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    const-string v2, "libd4trainer.so loaded in :game process"

    invoke-static {v2}, La/i;->p(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v1

    return v3

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v2

    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    :goto_0
    sput-object v3, Lcom/d4trainer/adapter/NativeBridge;->c:Ljava/lang/String;

    sget-object v3, Lcom/d4trainer/adapter/NativeBridge;->c:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v1

    return v4

    :goto_1
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0
.end method

.method public static b(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    if-nez v0, :cond_0

    const-string p0, "-1|libd4trainer.so not loaded in :game"

    return-object p0

    :cond_0
    const-string v0, ""

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    if-eqz p4, :cond_2

    goto :goto_1

    :cond_2
    move-object p4, v0

    :goto_1
    :try_start_0
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/adapter/NativeBridge;->nativeExecCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    const-string p0, "-5|Empty native response"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    const-string p1, "nativeExecCommand failed"

    invoke-static {p1, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, "-5|Native invocation fault"

    return-object p0
.end method

.method public static c()I
    .locals 2

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->nativeGetStatusCode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method public static d()Ljava/lang/String;
    .locals 3

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/adapter/NativeBridge;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "libd4trainer load error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "libd4trainer not loaded"

    return-object v0

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->nativeGetStatusText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    const-string v0, "Unknown"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, "Native status error"

    return-object v0
.end method

.method public static e()J
    .locals 3

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->nativeGetTickCount()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    return-wide v1
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 1

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->a()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const-string v0, ""

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move-object p1, v0

    :goto_1
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/d4trainer/adapter/NativeBridge;->nativeInit(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    const-string p1, "nativeInit failed"

    invoke-static {p1, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, -0x5

    return p0
.end method

.method public static g(Z)V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/adapter/NativeBridge;->nativeSetOnlineBlocked(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static h()V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->nativeShutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static native nativeExecCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;
.end method

.method private static native nativeGetStatusCode()I
.end method

.method private static native nativeGetStatusText()Ljava/lang/String;
.end method

.method private static native nativeGetTickCount()J
.end method

.method private static native nativeInit(Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method private static native nativeResetAll()V
.end method

.method private static native nativeSetOnlineBlocked(Z)V
.end method

.method private static native nativeShutdown()V
.end method
