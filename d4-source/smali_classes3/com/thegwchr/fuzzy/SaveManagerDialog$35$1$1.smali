.class Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

.field final synthetic val$backups:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->val$backups:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->val$myGen:I

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;->val$loadGen:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;->val$currentBackups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;->val$currentBackups:Ljava/util/List;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->val$backups:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;->val$renderBackupsRef:[Ljava/lang/Runnable;

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
