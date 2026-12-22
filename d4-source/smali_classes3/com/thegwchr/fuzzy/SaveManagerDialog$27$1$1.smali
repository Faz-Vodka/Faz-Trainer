.class Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

.field final synthetic val$backupResult:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->val$backupResult:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->val$btnRef:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->val$backupResult:Ljava/io/File;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v2, "Backed up saves and prepared New Game."

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v1, "Failed to back up saves. Existing saves were not deleted."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    return-void
.end method
