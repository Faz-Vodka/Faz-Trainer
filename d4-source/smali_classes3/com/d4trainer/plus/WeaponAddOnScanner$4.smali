.class Lcom/d4trainer/plus/WeaponAddOnScanner$4;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$4;->val$appCtx:Landroid/content/Context;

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
    iget-object v2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$4;->val$appCtx:Landroid/content/Context;

    invoke-static {v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;

    move-result-object v2

    iget-object v3, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$4;->val$appCtx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->computeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$4;->val$appCtx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$smscanAllAddOnWeapons(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :goto_1
    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsCachedWeapons(Ljava/util/List;)V

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsLastSignature(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsLastSigCheckMs(J)V

    nop

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_1
    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingForceRescan()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsPendingForceRescan(Z)V

    monitor-exit v1

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfputsScanning(Z)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingCallbacks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingCallbacks()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$sfgetsPendingCallbacks()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->clear()V

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_2

    invoke-static {v2, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->-$$Nest$smdispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V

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
