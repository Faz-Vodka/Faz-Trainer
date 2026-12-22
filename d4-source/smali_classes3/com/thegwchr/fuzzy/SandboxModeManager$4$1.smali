.class Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;
.super Ljava/lang/Object;
.source "SandboxModeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SandboxModeManager$4;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SandboxModeManager$4;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    nop

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/SandboxModeManager;->resetSandbox(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/thegwchr/fuzzy/SandboxModeManager;->-$$Nest$sfgetsResetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_1
    const-string v2, "SandboxModeManager"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Background resetSandbox failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    invoke-static {}, Lcom/thegwchr/fuzzy/SandboxModeManager;->-$$Nest$sfgetsResetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    nop

    :goto_0
    nop

    :try_start_2
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;-><init>(Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;Z)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    nop

    return-void

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/thegwchr/fuzzy/SandboxModeManager;->-$$Nest$sfgetsResetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method
