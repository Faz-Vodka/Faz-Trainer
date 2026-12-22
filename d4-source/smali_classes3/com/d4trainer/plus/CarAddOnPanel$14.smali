.class Lcom/d4trainer/plus/CarAddOnPanel$14;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/CarAddOnScanner$ScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel;->triggerForceScan(Lc/v;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$targetSub:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$targetSub:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanComplete(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$targetSub:Ljava/lang/String;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$host:Lc/v;

    iget-object v1, v1, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "veh_addons"

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$targetSub:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$14;->val$host:Lc/v;

    const-string v1, "Add-on cars found"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method
