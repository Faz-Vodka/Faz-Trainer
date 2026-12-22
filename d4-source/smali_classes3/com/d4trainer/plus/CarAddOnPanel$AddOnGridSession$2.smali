.class Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;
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

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->focusInput(Lc/v;Landroid/widget/EditText;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->-$$Nest$mapplySearchBoxBg(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Z)V

    return-void
.end method
