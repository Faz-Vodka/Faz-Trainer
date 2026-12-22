.class Lcom/d4trainer/plus/WeaponAddOnScanner$2;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;->dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cbs:Ljava/util/List;

.field final synthetic val$res:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$2;->val$cbs:Ljava/util/List;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$2;->val$res:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$2;->val$cbs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    :try_start_0
    iget-object v1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$2;->val$cbs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;

    iget-object v2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$2;->val$res:Ljava/util/List;

    invoke-interface {v1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;->onScanComplete(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
