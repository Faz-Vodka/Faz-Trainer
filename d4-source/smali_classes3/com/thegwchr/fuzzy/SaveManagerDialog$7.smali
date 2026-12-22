.class Lcom/thegwchr/fuzzy/SaveManagerDialog$7;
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
.field final synthetic val$backupSelectMode:[Z

.field final synthetic val$normalBar:Landroid/widget/LinearLayout;

.field final synthetic val$renderSavesRef:[Ljava/lang/Runnable;

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$backupSelectMode:[Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$normalBar:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$renderSavesRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->clear()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$backupSelectMode:[Z

    const/4 v0, 0x0

    aput-boolean v0, p1, v0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$selectBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$normalBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;->val$renderSavesRef:[Ljava/lang/Runnable;

    aget-object p1, p1, v0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
