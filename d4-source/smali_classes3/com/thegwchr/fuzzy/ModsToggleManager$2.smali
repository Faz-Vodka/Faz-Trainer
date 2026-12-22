.class Lcom/thegwchr/fuzzy/ModsToggleManager$2;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsToggleManager;->ensureSyncedForLaunchAsyncIfDirty(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$onReady:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$onReady:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$appCtx:Landroid/content/Context;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->ensureSyncedForLaunch(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$sfgetsLaunchSyncing()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :try_start_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;-><init>(Lcom/thegwchr/fuzzy/ModsToggleManager$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$sfgetsLaunchSyncing()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :try_start_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;-><init>(Lcom/thegwchr/fuzzy/ModsToggleManager$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    goto :goto_1

    :catchall_1
    move-exception v0

    nop

    :goto_1
    return-void
.end method
