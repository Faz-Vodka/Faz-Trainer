.class Lcom/d4trainer/plus/TrainerUiStyle$2;
.super Ljava/lang/Object;
.source "TrainerUiStyle.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TrainerUiStyle;->populateActiveCheatsView(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeToggles:Ljava/util/ArrayList;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Ljava/util/ArrayList;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$activeToggles:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$activeToggles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$activeToggles:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_2

    iget-boolean v4, v3, Le/d;->r:Z

    if-nez v4, :cond_0

    goto :goto_4

    :cond_0
    iget-object v4, v3, Le/d;->g:Le/j;

    sget-object v5, Le/j;->b:Le/j;

    if-ne v4, v5, :cond_1

    :try_start_0
    invoke-virtual {v3, v1, v1}, Le/d;->b(ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v4

    goto :goto_1

    :goto_2
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_1
    const/4 v4, 0x1

    :try_start_1
    invoke-virtual {v3, v1, v4}, Le/d;->b(ZZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_3
    goto :goto_4

    :catchall_1
    move-exception v3

    goto :goto_3

    :cond_2
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->d:La/d;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->d:La/d;

    iget-object v3, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$host:Lc/v;

    invoke-virtual {v3}, Lc/v;->n()I

    move-result v3

    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/d4trainer/plus/TrainerUiStyle$2$1;

    invoke-direct {v5, p0, v0, v2, v3}, Lcom/d4trainer/plus/TrainerUiStyle$2$1;-><init>(Lcom/d4trainer/plus/TrainerUiStyle$2;Ljava/util/ArrayList;La/d;I)V

    const-string v0, "d4t-disable-active"

    invoke-direct {v4, v5, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    :cond_4
    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->invalidateActiveStateCache()V

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$host:Lc/v;

    invoke-virtual {v0, v1}, Lc/v;->q(Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$2;->val$host:Lc/v;

    const-string v1, "All active cheats disabled"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method
