.class Lcom/d4trainer/plus/CarAddOnPanel$1;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/CarAddOnScanner$ScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeSub:Ljava/lang/String;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$activeSub:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanComplete(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$activeSub:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$activeSub:Ljava/lang/String;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "veh_manage_cars"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smisManageInputActive()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$1;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_1
    :goto_0
    return-void
.end method
