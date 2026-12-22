.class Lcom/d4trainer/plus/D4TMenuRegistrar$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->triggerVehicleCatalogLiveFilter(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$1;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfputsVehFilterRunning(Z)V

    if-eqz p1, :cond_0

    const-string v0, "OK:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->applyLiveValidMask(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$1;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$1;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$1;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$1;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->show(Lc/v;)V

    :cond_0
    return-void
.end method
