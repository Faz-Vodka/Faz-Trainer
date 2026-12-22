.class Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar$69;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$69;

.field final synthetic val$activeBaseToggles:Ljava/util/List;

.field final synthetic val$bridge:La/d;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/D4TMenuRegistrar$69;Ljava/util/List;La/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$69;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;->val$activeBaseToggles:Ljava/util/List;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;->val$bridge:La/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;->val$activeBaseToggles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Le/d;

    :try_start_0
    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;->val$bridge:La/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_1
    nop

    goto :goto_0

    :cond_0
    return-void
.end method
