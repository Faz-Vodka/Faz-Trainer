.class Lcom/d4trainer/plus/PedModScanner$2;
.super Ljava/lang/Object;
.source "PedModScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/PedModScanner;->runFullPedScanWorker(Landroid/content/Context;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/PedModScanner$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    nop

    :goto_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const-string v1, ""

    :try_start_0
    iget-object v2, p0, Lcom/d4trainer/plus/PedModScanner$2;->val$ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smreadManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/PedModScanner$ManifestInfo;

    move-result-object v2

    iget-object v3, p0, Lcom/d4trainer/plus/PedModScanner$2;->val$ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smcomputeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/d4trainer/plus/PedModScanner$2;->val$ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smscanAllPedDlcPacks(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :goto_1
    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsCachedPacks(Ljava/util/List;)V

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsLastSignature(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsLastSigCheckMs(J)V

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_1
    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetsPendingForceRescan()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsPendingForceRescan(Z)V

    monitor-exit v1

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsScanning(Z)V

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetsPendingHostRef()Ljava/lang/ref/WeakReference;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfputsPendingHostRef(Ljava/lang/ref/WeakReference;)V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lc/v;

    :cond_1
    if-eqz v3, :cond_2

    nop

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/plus/PedModScanner$2$1;

    invoke-direct {v2, p0, v3, v0}, Lcom/d4trainer/plus/PedModScanner$2$1;-><init>(Lcom/d4trainer/plus/PedModScanner$2;Lc/v;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void

    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method
