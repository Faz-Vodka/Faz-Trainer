.class Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildActionStrip(Landroid/widget/LinearLayout;Lc/v;II)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;->val$host:Lc/v;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->-$$Nest$mdismissSearchFocus(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;->val$host:Lc/v;

    const-string v0, "veh_addons"

    invoke-static {p1, v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smtriggerForceScan(Lc/v;Ljava/lang/String;)V

    return-void
.end method
