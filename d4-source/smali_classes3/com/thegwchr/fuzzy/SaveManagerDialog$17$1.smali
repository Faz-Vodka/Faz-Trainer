.class Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$17;

.field final synthetic val$btnRef:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$17;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$17;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1;->val$btnRef:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1;->this$0:Lcom/thegwchr/fuzzy/SaveManagerDialog$17;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$17;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SaveManager;->resetToDefaultDir(Landroid/content/Context;)V

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1$1;-><init>(Lcom/thegwchr/fuzzy/SaveManagerDialog$17$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
