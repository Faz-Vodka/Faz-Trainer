.class Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$saves:Ljava/util/List;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$tag:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$dir:Ljava/io/File;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$saves:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->val$myGen:I

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$loadGen:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$pathTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$tag:Ljava/lang/String;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$dir:Ljava/io/File;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$dir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v3, ""

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$currentSaves:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$currentSaves:Ljava/util/List;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->val$saves:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;->this$1:Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$renderSavesRef:[Ljava/lang/Runnable;

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_2
    :goto_1
    return-void
.end method
