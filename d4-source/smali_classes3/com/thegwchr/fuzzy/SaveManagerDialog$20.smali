.class Lcom/thegwchr/fuzzy/SaveManagerDialog$20;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->showFolderPicker(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$errTv:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    move-object v2, v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$errTv:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$dlg:Landroid/app/Dialog;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;->val$onRefresh:Ljava/lang/Runnable;

    const/4 v3, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smapplySaveFolderSelection(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method
