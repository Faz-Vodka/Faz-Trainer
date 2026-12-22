.class Lcom/thegwchr/fuzzy/SaveManagerDialog$33;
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
.field final synthetic val$currentBackups:Ljava/util/List;

.field final synthetic val$renderBackupsRef:[Ljava/lang/Runnable;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/LinkedHashSet;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$currentBackups:Ljava/util/List;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$renderBackupsRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$currentBackups:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result p1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$currentBackups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->clear()V

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$currentBackups:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;->val$renderBackupsRef:[Ljava/lang/Runnable;

    aget-object p1, p1, v0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
