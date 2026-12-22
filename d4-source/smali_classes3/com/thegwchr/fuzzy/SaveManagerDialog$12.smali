.class Lcom/thegwchr/fuzzy/SaveManagerDialog$12;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$currentSaves:Ljava/util/List;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$loadGen:[I

.field final synthetic val$pathTv:Landroid/widget/TextView;

.field final synthetic val$renderSavesRef:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>([ILcom/thegwchr/fuzzy/LauncherActivity;Landroid/app/Dialog;Landroid/widget/TextView;Ljava/util/List;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$loadGen:[I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$pathTv:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$currentSaves:Ljava/util/List;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$renderSavesRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$loadGen:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetIO_EXEC()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    invoke-direct {v1, p0, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$12;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
