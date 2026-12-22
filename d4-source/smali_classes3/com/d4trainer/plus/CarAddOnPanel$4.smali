.class Lcom/d4trainer/plus/CarAddOnPanel$4;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel;->spawnDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$host:Lc/v;

    const-string v0, "Add-on not mounted in game (check dlclist.xml / mods)"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$code:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->resetLiveFilter()V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$code:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/DualVehicleCatalog;->spawnAddOn(Lc/v;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$4;->val$host:Lc/v;

    const-string v0, "Vehicle spawn unavailable"

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
