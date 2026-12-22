.class Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildSearchBar()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iput-object p1, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->debouncedFilter:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->debouncedFilter:Ljava/lang/Runnable;

    const-wide/16 v1, 0x50

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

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
