.class Lcom/d4trainer/plus/TrainerUiStyle$2$1;
.super Ljava/lang/Object;
.source "TrainerUiStyle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TrainerUiStyle$2;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/TrainerUiStyle$2;

.field final synthetic val$bridge:La/d;

.field final synthetic val$classBItems:Ljava/util/ArrayList;

.field final synthetic val$flags:I


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TrainerUiStyle$2;Ljava/util/ArrayList;La/d;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->this$0:Lcom/d4trainer/plus/TrainerUiStyle$2;

    iput-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$classBItems:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$bridge:La/d;

    iput p4, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$flags:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$classBItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$classBItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Le/d;

    :try_start_0
    iget-object v2, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$bridge:La/d;

    const-string v7, ""

    iget v8, p0, Lcom/d4trainer/plus/TrainerUiStyle$2$1;->val$flags:I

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

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
