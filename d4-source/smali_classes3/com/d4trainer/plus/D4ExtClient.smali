.class public final Lcom/d4trainer/plus/D4ExtClient;
.super Ljava/lang/Object;
.source "D4ExtClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/D4ExtClient$Request;,
        Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;
    }
.end annotation


# static fields
.field private static final EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;

.field private static final ONLINE_BLOCKED_REPLY:Ljava/lang/String; = "-3|Disabled in Online session (SP-only)"

.field private static final ONLINE_CACHE_TTL_MS:J = 0x7d0L

.field public static final TOUCH_ACT_LOOK_DELTA:I = 0x40000000

.field private static lastWardrobeSend:J

.field private static volatile sOnlineCacheBinder:Landroid/os/IBinder;

.field private static volatile sOnlineCacheTimeMs:J

.field private static volatile sOnlineCacheVal:Z

.field private static volatile sSession:La/d;

.field private static tail:Lcom/d4trainer/plus/D4ExtClient$Request;


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlastWardrobeSend()J
    .locals 2

    sget-wide v0, Lcom/d4trainer/plus/D4ExtClient;->lastWardrobeSend:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgettail()Lcom/d4trainer/plus/D4ExtClient$Request;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputlastWardrobeSend(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/D4ExtClient;->lastWardrobeSend:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputtail(Lcom/d4trainer/plus/D4ExtClient$Request;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    return-void
.end method

.method static bridge synthetic -$$Nest$smbinder()Landroid/os/IBinder;
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->binder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smexec(Ljava/lang/String;ZLandroid/os/IBinder;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/D4ExtClient;->exec(Ljava/lang/String;ZLandroid/os/IBinder;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/D4ExtClient;->MAIN:Landroid/os/Handler;

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->createIpcExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4ExtClient;->EXEC:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(La/d;)V
    .locals 2

    sput-object p0, Lcom/d4trainer/plus/D4ExtClient;->sSession:La/d;

    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheBinder:Landroid/os/IBinder;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheTimeMs:J

    const/4 p0, 0x0

    sput-boolean p0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheVal:Z

    return-void
.end method

.method private static binder()Landroid/os/IBinder;
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->sSession:La/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-object v0, v0, La/d;->f:Landroid/os/IBinder;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_0
    return-object v1
.end method

.method private static createIpcExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 8

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/d4trainer/plus/D4ExtClient$1;

    invoke-direct {v7}, Lcom/d4trainer/plus/D4ExtClient$1;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x3c

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-object v0
.end method

.method public static exec(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/D4ExtClient;->exec(Ljava/lang/String;ZLandroid/os/IBinder;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static exec(Ljava/lang/String;ZLandroid/os/IBinder;)Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isOnlineSession()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "-3|Disabled in Online session (SP-only)"

    return-object p0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->binder()Landroid/os/IBinder;

    move-result-object v0

    if-eqz p2, :cond_1

    if-eq v0, p2, :cond_1

    const-string p0, "ERR:SESSION_CHANGED"

    return-object p0

    :cond_1
    if-nez v0, :cond_2

    const-string p0, "ERR:NOT_CONNECTED"

    return-object p0

    :cond_2
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_0
    const-string v2, "com.d4trainer.IGameSession"

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeInt(I)V

    nop

    xor-int/lit8 p0, p1, 0x1

    if-eqz p1, :cond_4

    move-object v2, v1

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x66

    invoke-interface {v0, v3, p2, v2, p0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_5

    const-string p0, "ERR:TRANSACT"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :cond_5
    if-nez p1, :cond_6

    :try_start_1
    const-string p0, "QUEUED"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :cond_6
    :try_start_2
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    goto :goto_2

    :cond_7
    const-string p0, "OK"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_1
    move-exception p0

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method public static declared-synchronized execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V
    .locals 4

    const-class v0, Lcom/d4trainer/plus/D4ExtClient;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    const-class v2, Lcom/d4trainer/plus/D4ExtClient;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    sget-object v2, Lcom/d4trainer/plus/D4ExtClient;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/d4trainer/plus/D4ExtClient$Request;

    invoke-direct {v3, v1, p0, p1, p2}, Lcom/d4trainer/plus/D4ExtClient$Request;-><init>(Ljava/lang/Object;Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static isConnected()Z
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isOnlineSessionFast()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->binder()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static isOnlineSession()Z
    .locals 10

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->sSession:La/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-boolean v2, v0, La/d;->h:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    return v3

    :cond_1
    iget-object v0, v0, La/d;->f:Landroid/os/IBinder;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-object v2, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheBinder:Landroid/os/IBinder;

    if-ne v0, v2, :cond_3

    sget-wide v6, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheTimeMs:J

    const-wide/16 v8, 0x0

    cmp-long v2, v6, v8

    if-lez v2, :cond_3

    sget-wide v6, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheTimeMs:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x7d0

    cmp-long v2, v6, v8

    if-gez v2, :cond_3

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheVal:Z

    return v0

    :cond_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    if-ne v2, v6, :cond_5

    sget-object v2, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheBinder:Landroid/os/IBinder;

    if-ne v0, v2, :cond_4

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheVal:Z

    if-eqz v0, :cond_4

    move v1, v3

    :cond_4
    return v1

    :cond_5
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    nop

    :try_start_0
    const-string v7, "com.d4trainer.IGameSession"

    invoke-virtual {v2, v7}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v7, 0x2

    invoke-interface {v0, v7, v2, v6, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual {v6}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v6}, Landroid/os/Parcel;->readInt()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_6

    move v1, v3

    goto :goto_0

    :catchall_0
    move-exception v3

    nop

    :cond_6
    :goto_0
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    nop

    sput-object v0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheBinder:Landroid/os/IBinder;

    sput-wide v4, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheTimeMs:J

    sput-boolean v1, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheVal:Z

    return v1

    :cond_7
    :goto_1
    return v1
.end method

.method public static isOnlineSessionFast()Z
    .locals 8

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->sSession:La/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-boolean v2, v0, La/d;->h:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    return v3

    :cond_1
    iget-object v0, v0, La/d;->f:Landroid/os/IBinder;

    if-eqz v0, :cond_2

    sget-object v2, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheBinder:Landroid/os/IBinder;

    if-ne v0, v2, :cond_2

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheVal:Z

    if-eqz v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lcom/d4trainer/plus/D4ExtClient;->sOnlineCacheTimeMs:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x7d0

    cmp-long v0, v4, v6

    if-gez v0, :cond_2

    return v3

    :cond_2
    return v1
.end method

.method public static pushGamepadConfig([I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/D4ExtClient$3;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/D4ExtClient$3;-><init>([I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static pushMenuState(Z)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/D4ExtClient$4;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/D4ExtClient$4;-><init>(Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static registerGamepadCallback(Landroid/os/IBinder;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/D4ExtClient;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/D4ExtClient$2;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/D4ExtClient$2;-><init>(Landroid/os/IBinder;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static declared-synchronized sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V
    .locals 3

    const-class v0, Lcom/d4trainer/plus/D4ExtClient;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    iget-object v1, v1, Lcom/d4trainer/plus/D4ExtClient$Request;->slot:Ljava/lang/Object;

    if-ne v1, p0, :cond_0

    sget-object v1, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    iget-object v1, v1, Lcom/d4trainer/plus/D4ExtClient$Request;->session:Landroid/os/IBinder;

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->binder()Landroid/os/IBinder;

    move-result-object v2

    if-ne v1, v2, :cond_0

    sget-object p0, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    iput-object p1, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->cmd:Ljava/lang/String;

    sget-object p0, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    iput-object p2, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->callback:Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    new-instance v1, Lcom/d4trainer/plus/D4ExtClient$Request;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2, p2}, Lcom/d4trainer/plus/D4ExtClient$Request;-><init>(Ljava/lang/Object;Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    sput-object v1, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    const-class p0, Lcom/d4trainer/plus/D4ExtClient;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    sget-object p0, Lcom/d4trainer/plus/D4ExtClient;->EXEC:Ljava/util/concurrent/ExecutorService;

    sget-object p1, Lcom/d4trainer/plus/D4ExtClient;->tail:Lcom/d4trainer/plus/D4ExtClient$Request;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static sendLookDelta(IFF)V
    .locals 9

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v1, p0

    move v5, p1

    move v6, p2

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    return-void
.end method

.method public static sendTouch(IFFFFFFI)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isOnlineSessionFast()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->binder()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_0
    const-string v2, "com.d4trainer.IGameSession"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {v1, p3}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {v1, p4}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {v1, p5}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {v1, p6}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {v1, p7}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    const/16 p2, 0x65

    invoke-interface {v0, p2, v1, p0, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    nop

    return-void
.end method

.method public static setAspectRatio(F)V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isOnlineSessionFast()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->binder()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_0
    const-string v2, "com.d4trainer.IGameSession"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 p0, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x67

    invoke-interface {v0, v3, v1, p0, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    nop

    return-void
.end method
