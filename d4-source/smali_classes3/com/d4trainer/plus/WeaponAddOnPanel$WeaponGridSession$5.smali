.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->buildSearchBar(Landroid/widget/LinearLayout;Lc/v;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-boolean v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, ""

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->clearBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->clearBtn:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x8

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->currentQuery:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iput-object p1, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->currentQuery:Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->filterRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$5;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->filterRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x50

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
