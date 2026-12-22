.class Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildSearchBar(Landroid/widget/LinearLayout;Lc/v;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->val$host:Lc/v;

    invoke-static {p1, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->-$$Nest$mdismissSearchFocus(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filterRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iput-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applyFilterAndBind(Z)V

    return-void
.end method
