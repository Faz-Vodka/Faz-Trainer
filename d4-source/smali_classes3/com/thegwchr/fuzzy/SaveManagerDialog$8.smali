.class Lcom/thegwchr/fuzzy/SaveManagerDialog$8;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->show(Lcom/thegwchr/fuzzy/LauncherActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$backupSelectMode:[Z

.field final synthetic val$currentSaves:Ljava/util/List;

.field final synthetic val$normalBar:Landroid/widget/LinearLayout;

.field final synthetic val$refreshRef:[Ljava/lang/Runnable;

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$currentSaves:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$backupSelectMode:[Z

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$normalBar:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$refreshRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v0, "Select at least 1 save file first."

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$currentSaves:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v4, v2, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->file:Ljava/io/File;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    goto :goto_0

    :cond_2
    nop

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smsetBusy(Landroid/view/View;Z)V

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetIO_EXEC()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$8;Ljava/util/List;Landroid/view/View;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
