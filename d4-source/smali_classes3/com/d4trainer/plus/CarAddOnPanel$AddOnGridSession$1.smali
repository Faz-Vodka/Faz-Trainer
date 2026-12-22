.class Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$1;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$1;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$1;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-boolean v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$1;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applyFilterAndBind(Z)V

    return-void
.end method
