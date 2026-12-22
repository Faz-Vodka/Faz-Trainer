.class Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->val$btnRef:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->val$ok:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v2, "Selected save will load on next launch."

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v1, "Cannot update save timestamp (folder not writable)."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
