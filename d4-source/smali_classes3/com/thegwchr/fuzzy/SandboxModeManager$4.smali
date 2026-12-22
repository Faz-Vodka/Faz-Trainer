.class Lcom/thegwchr/fuzzy/SandboxModeManager$4;
.super Ljava/lang/Object;
.source "SandboxModeManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SandboxModeManager;->showResetSandboxDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$onAfterReset:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$onAfterReset:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    invoke-static {}, Lcom/thegwchr/fuzzy/SandboxModeManager;->-$$Nest$sfgetsResetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    :goto_0
    new-instance p2, Ljava/lang/Thread;

    new-instance v1, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;-><init>(Lcom/thegwchr/fuzzy/SandboxModeManager$4;Landroid/content/Context;)V

    const-string p1, "d4t-sandbox-reset"

    invoke-direct {p2, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method
