.class Lcom/thegwchr/fuzzy/SaveManagerDialog$30;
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

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectBtn:Landroid/widget/TextView;

.field final synthetic val$selectMode:[Z

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/util/List;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectMode:[Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectBtn:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$currentBackups:Ljava/util/List;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$renderBackupsRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->clear()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectMode:[Z

    const/4 v0, 0x0

    aput-boolean v0, p1, v0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$selectBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$currentBackups:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;->val$renderBackupsRef:[Ljava/lang/Runnable;

    aget-object p1, p1, v0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
