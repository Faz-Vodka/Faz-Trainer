.class Lcom/thegwchr/fuzzy/SaveManagerDialog$21;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->applySaveFolderSelection(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$btnRef:Landroid/view/View;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$pickerDlg:Landroid/app/Dialog;

.field final synthetic val$successToast:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$btnRef:Landroid/view/View;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$successToast:Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$pickerDlg:Landroid/app/Dialog;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$errTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;->val$path:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManager;->setCustomSaveDirWithStatus(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog$21$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$21;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
