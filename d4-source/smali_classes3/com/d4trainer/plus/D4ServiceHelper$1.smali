.class Lcom/d4trainer/plus/D4ServiceHelper$1;
.super Ljava/lang/Object;
.source "D4ServiceHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/D4ServiceHelper;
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
.method public run()V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsGameAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsGameForeground()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    if-nez v1, :cond_3

    invoke-static {v0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    nop

    :try_start_0
    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return-void

    :catchall_0
    move-exception v1

    :cond_1
    nop

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsReconnectAttempt()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfputsReconnectAttempt(I)V

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsReconnectAttempt()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Auto-recovering :trainer overlay binding (attempt "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "D4ServiceHelper"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_1
    invoke-static {v0}, Lcom/d4trainer/adapter/GameSessionBridge;->b(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Auto-recover :trainer failed: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsGameForeground()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsReconnectAttempt()I

    move-result v0

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetRECONNECT_DELAYS_MS()[J

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetRECONNECT_DELAYS_MS()[J

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->-$$Nest$sfgetsReconnectAttempt()I

    move-result v2

    aget-wide v1, v1, v2

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method
