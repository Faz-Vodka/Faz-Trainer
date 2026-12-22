.class Lcom/d4trainer/plus/DualVehicleCatalog$1;
.super Ljava/lang/Object;
.source "DualVehicleCatalog.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/DualVehicleCatalog;->guardSpawnCode(Lc/v;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fcode:Ljava/lang/String;

.field final synthetic val$h:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$h:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$fcode:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 4

    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$h:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$fcode:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/DualVehicleCatalog;->spawnAddOn(Lc/v;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$h:Lc/v;

    const-string v0, "Model not available on"

    const-string v1, "Model tidak tersedia di"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$h:Lc/v;

    iget-object v1, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->getShortDataLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/DualVehicleCatalog$1;->val$fcode:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
