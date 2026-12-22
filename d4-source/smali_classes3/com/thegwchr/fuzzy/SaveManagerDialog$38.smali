.class Lcom/thegwchr/fuzzy/SaveManagerDialog$38;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->buildBackupCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Landroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$info:Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

.field final synthetic val$onRefreshMain:Ljava/lang/Runnable;

.field final synthetic val$parentDlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$info:Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$parentDlg:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$onRefreshMain:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$info:Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$parentDlg:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;->val$onRefreshMain:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smconfirmRestoreBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    return-void
.end method
