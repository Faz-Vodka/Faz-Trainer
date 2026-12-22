.class Lcom/thegwchr/fuzzy/SaveManagerDialog$44;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmDeleteBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$info:Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

.field final synthetic val$onRebuildBackups:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$44;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$44;->val$info:Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$44;->val$onRebuildBackups:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$44;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    nop

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetIO_EXEC()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$44$1;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$44$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$44;Landroid/view/View;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
