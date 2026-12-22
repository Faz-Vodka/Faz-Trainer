.class Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

.field final synthetic val$status:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$21;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iput p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->val$status:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$btnRef:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->val$status:I

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$successToast:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$successToast:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$successToast:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$pickerDlg:Landroid/app/Dialog;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$pickerDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$pickerDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_3
    return-void

    :cond_4
    iget v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->val$status:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_6

    const-string v0, "All Files Access permission is required for shared external folders."

    const-string v2, "Izin Akses Semua File diperlukan untuk folder penyimpanan eksternal."

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_5
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$path:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smshowAllFilesAccessDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_6
    iget v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->val$status:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_8

    const-string v0, "sandbox_userdata is reserved for Sandbox 100% mode and cannot be used for Story saves."

    const-string v2, "Folder sandbox_userdata khusus untuk mode Sandbox 100% dan tidak dapat dipakai untuk save Story."

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_7
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_8
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$path:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Folder cannot be created or is not writable: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$path:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Folder tidak dapat dibuat atau tidak dapat ditulisi: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    if-eqz v2, :cond_9

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_9
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
