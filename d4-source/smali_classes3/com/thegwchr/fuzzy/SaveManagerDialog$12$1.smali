.class Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

.field final synthetic val$myGen:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$12;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iput p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->val$myGen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManager;->getActiveSaveDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/SaveManager;->isUsingCustomDir(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "[Custom] "

    goto :goto_0

    :cond_0
    const-string v1, "[Default] "

    :goto_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/SaveManager;->scanSaves(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$12$1;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
