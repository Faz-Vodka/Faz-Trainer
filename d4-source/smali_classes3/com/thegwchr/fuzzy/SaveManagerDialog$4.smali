.class Lcom/thegwchr/fuzzy/SaveManagerDialog$4;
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

.field final synthetic val$renderSavesRef:[Ljava/lang/Runnable;

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$currentSaves:Ljava/util/List;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$backupSelectMode:[Z

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$normalBar:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$renderSavesRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$currentSaves:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v1, "No save files to back up in this folder."

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->clear()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$backupSelectMode:[Z

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$normalBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$selectBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;->val$renderSavesRef:[Ljava/lang/Runnable;

    aget-object p1, p1, v0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
