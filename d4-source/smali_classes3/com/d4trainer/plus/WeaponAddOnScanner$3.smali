.class Lcom/d4trainer/plus/WeaponAddOnScanner$3;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$3;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    nop

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->computeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsLastSigCheckMs(J)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsLastSignature()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$smscanAllAddOnWeapons(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsCachedWeapons(Ljava/util/List;)V

    invoke-static {v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsLastSignature(Ljava/lang/String;)V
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

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_2
    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingForceRescan()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-static {v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsPendingForceRescan(Z)V

    goto :goto_2

    :cond_1
    invoke-static {v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsScanning(Z)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingCallbacks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingCallbacks()Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingCallbacks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->clear()V

    :cond_2
    :goto_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$smrunFullScanWorker(Landroid/content/Context;)V

    return-void

    :cond_3
    if-eqz v1, :cond_4

    if-eqz v0, :cond_4

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$smdispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V

    :cond_4
    return-void

    :catchall_2
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v0
.end method
