.class Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->val$btnRef:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->val$ok:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->val$dirs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v3, v3, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->val$dirs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    const-string v3, " backup"

    goto :goto_0

    :cond_1
    const-string v3, " backups"

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Restored "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & set to load next."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$onRefreshMain:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$restoreListDlg:Landroid/app/Dialog;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$restoreListDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$restoreListDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v2, "Failed to restore selected backups."

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_4
    :goto_1
    return-void
.end method
