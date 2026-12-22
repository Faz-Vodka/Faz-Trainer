.class Lcom/thegwchr/fuzzy/SaveManagerDialog$40;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmRestoreSelectedBackups(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$chosenBackups:Ljava/util/List;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onRefreshMain:Ljava/lang/Runnable;

.field final synthetic val$restoreListDlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$chosenBackups:Ljava/util/List;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$onRefreshMain:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$restoreListDlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;->val$chosenBackups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->dir:Ljava/io/File;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    nop

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetIO_EXEC()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$40$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$40;Ljava/util/List;Landroid/view/View;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
