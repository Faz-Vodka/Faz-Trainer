.class Lcom/thegwchr/fuzzy/SaveManagerDialog$31;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->showRestoreDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$currentBackups:Ljava/util/List;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$currentBackups:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v0, "Select at least 1 backup first."

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$currentBackups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->dir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$dlg:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;->val$onRefresh:Ljava/lang/Runnable;

    invoke-static {v0, p1, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smconfirmRestoreSelectedBackups(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    return-void
.end method
