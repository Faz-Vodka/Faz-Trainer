.class Lcom/d4trainer/plus/CarAddOnPanel$2;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$session:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$2;->val$session:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$2;->val$session:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    invoke-virtual {p1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->dispose()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetsActiveSession()Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$2;->val$session:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsActiveSession(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V

    :cond_0
    return-void
.end method
