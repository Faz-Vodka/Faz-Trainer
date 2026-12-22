.class Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsToggleManager$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$2;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/ModsToggleManager$2;)V
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$2;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$2;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$onReady:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$2$1;->this$0:Lcom/thegwchr/fuzzy/ModsToggleManager$2;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsToggleManager$2;->val$onReady:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
