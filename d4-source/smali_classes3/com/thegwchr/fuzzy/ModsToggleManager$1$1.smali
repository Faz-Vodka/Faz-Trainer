.class Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsToggleManager$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

.field final synthetic val$target:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->val$target:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->val$target:Z

    new-instance v3, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$1;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$1;-><init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;)V

    invoke-static {v1, v2, v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->setModsEnabled(Landroid/content/Context;ZLcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$sfgetsToggling()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    new-instance v1, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;-><init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->-$$Nest$sfgetsToggling()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$2;-><init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw v1
.end method
