.class Lcom/thegwchr/fuzzy/SaveManagerDialog$18;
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

.field final synthetic val$dlPath:Ljava/lang/String;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$dlPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$errTv:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$dlPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$errTv:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$dlg:Landroid/app/Dialog;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;->val$onRefresh:Ljava/lang/Runnable;

    const-string v2, "Switched to Download/GTAV_Saves."

    move-object v5, p1

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smapplySaveFolderSelection(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method
