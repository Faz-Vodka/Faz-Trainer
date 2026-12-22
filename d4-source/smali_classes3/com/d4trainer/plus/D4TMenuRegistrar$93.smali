.class Lcom/d4trainer/plus/D4TMenuRegistrar$93;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->applyPlayerModelChecked(Lc/v;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$modelName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$modelName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "-3|"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    goto/16 :goto_1

    :cond_1
    const-string v0, "INVALID_MODEL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ": "

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    const-string v0, "Model not available on"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v2}, Lcom/d4trainer/plus/GameVersionDetector;->getShortDataLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$modelName:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "BUSY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    const-string v0, "Vehicle spawn busy"

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v0, "NO_PED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    const-string v0, "Model"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$modelName:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->scheduleWardrobeSync(Lc/v;)V

    goto :goto_1

    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$93;->val$host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
