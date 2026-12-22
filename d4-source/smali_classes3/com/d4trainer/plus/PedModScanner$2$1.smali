.class Lcom/d4trainer/plus/PedModScanner$2$1;
.super Ljava/lang/Object;
.source "PedModScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/PedModScanner$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/PedModScanner$2;

.field final synthetic val$result:Ljava/util/List;

.field final synthetic val$targetHost:Lc/v;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/PedModScanner$2;Lc/v;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->this$0:Lcom/d4trainer/plus/PedModScanner$2;

    iput-object p2, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$targetHost:Lc/v;

    iput-object p3, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$result:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$targetHost:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$result:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smapplyPacksToMenu(Lc/v;Ljava/util/List;)V

    const-string v0, "player_model_mods"

    iget-object v1, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$targetHost:Lc/v;

    iget-object v1, v1, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$targetHost:Lc/v;

    invoke-virtual {v0}, Lc/v;->p()V

    iget-object v0, p0, Lcom/d4trainer/plus/PedModScanner$2$1;->val$targetHost:Lc/v;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc/v;->q(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    return-void
.end method
