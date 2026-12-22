.class final Lcom/d4trainer/plus/D4ExtClient$Request;
.super Ljava/lang/Object;
.source "D4ExtClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/D4ExtClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field callback:Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;

.field cmd:Ljava/lang/String;

.field final session:Landroid/os/IBinder;

.field final slot:Ljava/lang/Object;

.field final waitReply:Z


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->slot:Ljava/lang/Object;

    iput-object p2, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->cmd:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->waitReply:Z

    iput-object p4, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->callback:Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$smbinder()Landroid/os/IBinder;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->session:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-d4trainer-plus-D4ExtClient$Request(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->slot:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->session:Landroid/os/IBinder;

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$smbinder()Landroid/os/IBinder;

    move-result-object v1

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->callback:Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;

    invoke-interface {v0, p1}, Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;->onReply(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->slot:Ljava/lang/Object;

    if-eqz v0, :cond_4

    const-class v0, Lcom/d4trainer/plus/D4ExtClient;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->cmd:Ljava/lang/String;

    const-string v2, "ext_wardrobe_set_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :goto_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfgettail()Lcom/d4trainer/plus/D4ExtClient$Request;

    move-result-object v1

    if-ne v1, p0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfgetlastWardrobeSend()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfgetlastWardrobeSend()J

    move-result-wide v1

    const-wide/16 v5, 0x60

    add-long/2addr v1, v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v1, v5

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    :try_start_1
    const-class v3, Lcom/d4trainer/plus/D4ExtClient;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfputlastWardrobeSend(J)V

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfgettail()Lcom/d4trainer/plus/D4ExtClient$Request;

    move-result-object v1

    if-ne v1, p0, :cond_2

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfputtail(Lcom/d4trainer/plus/D4ExtClient$Request;)V

    :cond_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->session:Landroid/os/IBinder;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->session:Landroid/os/IBinder;

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$smbinder()Landroid/os/IBinder;

    move-result-object v1

    if-eq v0, v1, :cond_4

    :cond_3
    return-void

    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1

    :cond_4
    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->cmd:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->waitReply:Z

    iget-object v2, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->session:Landroid/os/IBinder;

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$smexec(Ljava/lang/String;ZLandroid/os/IBinder;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/D4ExtClient$Request;->callback:Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;

    if-eqz v1, :cond_5

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;-><init>(Lcom/d4trainer/plus/D4ExtClient$Request;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void
.end method
