.class Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;)V
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;->this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;->this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;->this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->syncToggleRow(Landroid/content/Context;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsEngine;->get()Lcom/thegwchr/fuzzy/ModsEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;->this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/ModsEngine;->isBusy()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->isRunning()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$smnotifyActiveUiCallback()V

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;->this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/ModsEngine;->refresh(Landroid/content/Context;)V

    :cond_2
    return-void
.end method
