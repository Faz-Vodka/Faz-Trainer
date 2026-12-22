.class Lcom/d4trainer/plus/TrainerHybridMenuView$1;
.super Ljava/lang/Object;
.source "TrainerHybridMenuView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TrainerHybridMenuView;->scheduleLongPressFavorite(Lc/o;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$idx:I

.field final synthetic val$view:Lc/o;


# direct methods
.method constructor <init>(ILc/o;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$idx:I

    iput-object p2, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$view:Lc/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->-$$Nest$sfgetsTouchMode()I

    move-result v0

    if-nez v0, :cond_5

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->-$$Nest$sfgetsDownIdx()I

    move-result v0

    iget v1, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$idx:I

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$view:Lc/o;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$view:Lc/o;

    iget-object v0, v0, Lc/o;->F:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$idx:I

    if-ltz v0, :cond_4

    iget v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$idx:I

    iget-object v1, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$view:Lc/o;

    iget-object v1, v1, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$view:Lc/o;

    iget-object v0, v0, Lc/o;->F:Ljava/util/List;

    iget v1, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$idx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/h;

    if-eqz v0, :cond_3

    iget-boolean v1, v0, Le/h;->b:Z

    if-eqz v1, :cond_3

    iget-object v1, v0, Le/h;->a:Le/d;

    if-eqz v1, :cond_3

    iget-object v1, v0, Le/h;->a:Le/d;

    invoke-static {v1}, Lc/o;->m(Le/d;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->-$$Nest$sfputsLongPressFired(Z)V

    iget-object v1, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;->val$view:Lc/o;

    iget-object v0, v0, Le/h;->a:Le/d;

    invoke-static {v1, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->-$$Nest$smtoggleFavourite(Lc/o;Le/d;)V

    return-void

    :cond_3
    :goto_0
    return-void

    :cond_4
    :goto_1
    return-void

    :cond_5
    :goto_2
    return-void
.end method
