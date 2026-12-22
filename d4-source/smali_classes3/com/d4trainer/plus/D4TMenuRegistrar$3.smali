.class Lcom/d4trainer/plus/D4TMenuRegistrar$3;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public trySpawnHash(Lc/v;Ljava/lang/String;)Z
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p1, Lc/v;->d:La/d;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lc/v;->d:La/d;

    iget-boolean v0, v0, La/d;->b:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p1, Lc/v;->d:La/d;

    iget-boolean v0, v0, La/d;->c:Z

    if-nez v0, :cond_1

    iget-object p2, p1, Lc/v;->d:La/d;

    iget-object p2, p2, La/d;->d:Ljava/lang/String;

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->fingerprintError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lc/v;->w(Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smcollectSpawnFlags(Lc/v;)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_veh_spawn_hash:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$3$1;

    invoke-direct {v2, p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar$3$1;-><init>(Lcom/d4trainer/plus/D4TMenuRegistrar$3;Lc/v;Ljava/lang/String;)V

    invoke-static {p0, v0, v2}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return v1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
