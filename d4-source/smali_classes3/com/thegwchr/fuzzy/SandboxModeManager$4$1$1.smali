.class Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;
.super Ljava/lang/Object;
.source "SandboxModeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

.field final synthetic val$result:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->val$result:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$onAfterReset:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->this$0:Lcom/thegwchr/fuzzy/SandboxModeManager$4;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SandboxModeManager$4;->val$onAfterReset:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->val$result:Z

    if-eqz v0, :cond_1

    const-string v0, "Sandbox reset to the 100% save template."

    goto :goto_1

    :cond_1
    const-string v0, "Failed to reset Sandbox. Check device storage permissions."

    :goto_1
    nop

    :try_start_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1$1;->this$1:Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SandboxModeManager$4$1;->val$appCtx:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :goto_2
    nop

    return-void
.end method
