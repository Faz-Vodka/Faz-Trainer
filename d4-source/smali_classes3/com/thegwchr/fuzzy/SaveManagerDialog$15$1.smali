.class Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

.field final synthetic val$btnRef:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$15;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->val$btnRef:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;->val$info:Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->file:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SaveManager;->selectSaveToLoad(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$15$1;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
