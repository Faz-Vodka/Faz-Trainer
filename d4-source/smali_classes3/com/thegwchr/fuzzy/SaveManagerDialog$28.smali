.class Lcom/thegwchr/fuzzy/SaveManagerDialog$28;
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

.field final synthetic val$renderBackupsRef:[Ljava/lang/Runnable;

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectMode:[Z

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$currentBackups:Ljava/util/List;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$selectMode:[Z

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$renderBackupsRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$currentBackups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v0, "No backups available to select."

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->clear()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$selectMode:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$selectBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;->val$renderBackupsRef:[Ljava/lang/Runnable;

    aget-object p1, p1, v1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
