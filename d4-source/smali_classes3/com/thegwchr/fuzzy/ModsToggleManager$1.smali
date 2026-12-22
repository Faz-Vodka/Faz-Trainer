.class Lcom/thegwchr/fuzzy/ModsToggleManager$1;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsToggleManager;->createModsToggleRow(Landroid/app/Activity;Ljava/lang/Runnable;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsEngine;->get()Lcom/thegwchr/fuzzy/ModsEngine;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/ModsEngine;->isBusy()Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->showToggleBusyMessage(Landroid/content/Context;)V

    return-void

    :cond_2
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$sfgetsToggling()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result p1

    xor-int/2addr p1, v1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->syncToggleRow(Landroid/content/Context;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$smnotifyActiveUiCallback()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;-><init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1;Z)V

    const-string p1, "d4t-mods-toggle"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
