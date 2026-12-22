.class Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$8;

.field final synthetic val$btnRef:Landroid/view/View;

.field final synthetic val$chosen:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$8;Ljava/util/List;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$8;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;->val$chosen:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;->val$btnRef:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$8;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;->val$chosen:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManager;->createSelectedBackup(Landroid/content/Context;Ljava/util/List;)Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1$1;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$8$1;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
