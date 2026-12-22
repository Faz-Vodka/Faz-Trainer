.class Lcom/d4trainer/plus/PedModScanner$1;
.super Ljava/lang/Object;
.source "PedModScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/PedModScanner;->populateSubmenuAsync(Lc/v;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/PedModScanner$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    nop

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/d4trainer/plus/PedModScanner$1;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smreadManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/PedModScanner$ManifestInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/PedModScanner$1;->val$ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smcomputeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsLastSigCheckMs(J)V

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetsLastSignature()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/d4trainer/plus/PedModScanner$1;->val$ctx:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smscanAllPedDlcPacks(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsCachedPacks(Ljava/util/List;)V

    invoke-static {v2}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsLastSignature(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    goto :goto_1

    :cond_0
    move-object v1, v0

    :goto_0
    goto :goto_1

    :catchall_1
    move-exception v1

    move-object v1, v0

    :goto_1
    nop

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_2
    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetsPendingForceRescan()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-static {v4}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsPendingForceRescan(Z)V

    goto :goto_2

    :cond_1
    invoke-static {v4}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsScanning(Z)V

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetsPendingHostRef()Ljava/lang/ref/WeakReference;

    move-result-object v4

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsPendingHostRef(Ljava/lang/ref/WeakReference;)V

    move-object v0, v4

    :goto_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v3, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/PedModScanner$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smrunFullPedScanWorker(Landroid/content/Context;)V

    return-void

    :cond_2
    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/v;

    nop

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/d4trainer/plus/PedModScanner$1$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/d4trainer/plus/PedModScanner$1$1;-><init>(Lcom/d4trainer/plus/PedModScanner$1;Lc/v;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void

    :catchall_2
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v0
.end method
