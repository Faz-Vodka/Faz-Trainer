.class Lcom/d4trainer/plus/D4TMenuRegistrar$94;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$generation:I

.field final synthetic val$host:Lc/v;

.field final synthetic val$retriesLeft:I

.field final synthetic val$serial:I

.field final synthetic val$showToast:Z


# direct methods
.method constructor <init>(IZLc/v;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$generation:I

    iput-boolean p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    iput p4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$retriesLeft:I

    iput p5, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$serial:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReply$0(Lc/v;ZI)V
    .locals 0

    add-int/lit8 p2, p2, -0x1

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smsyncWardrobeSelectors(Lc/v;ZI)V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 13

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$generation:I

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetwardrobeGeneration()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    const-string v0, "-3|"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    :cond_1
    return-void

    :cond_2
    const-string v0, "BUSY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$retriesLeft:I

    if-lez p1, :cond_4

    :try_start_0
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsMainHandler()Landroid/os/Handler;

    move-result-object p1

    if-nez p1, :cond_3

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfputsMainHandler(Landroid/os/Handler;)V

    :cond_3
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    iget-boolean v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    iget v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$retriesLeft:I

    new-instance v3, Lcom/d4trainer/plus/D4TMenuRegistrar$94$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar$94$$ExternalSyntheticLambda0;-><init>(Lc/v;ZI)V

    invoke-static {v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfputpendingRefresh(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetpendingRefresh()Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x15e

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    goto :goto_1

    :cond_4
    iget-boolean p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    const-string v0, "Model still loading, try Refresh again"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void

    :cond_6
    if-eqz p1, :cond_15

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "NO_PED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto/16 :goto_7

    :cond_7
    nop

    nop

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    nop

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_2
    if-gt v2, v0, :cond_11

    const/16 v6, 0x13

    if-ge v3, v6, :cond_11

    const/16 v6, 0x2c

    invoke-virtual {p1, v6, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    if-gez v6, :cond_8

    move v7, v0

    goto :goto_3

    :cond_8
    move v7, v6

    :goto_3
    const/16 v8, 0x3a

    invoke-virtual {p1, v8, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v8

    if-le v8, v2, :cond_f

    if-ge v8, v7, :cond_f

    :try_start_1
    invoke-virtual {p1, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {p1, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    if-le v7, v8, :cond_9

    add-int/lit8 v4, v4, 0x1

    :cond_9
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardLists()[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    move-result-object v9

    aget-object v9, v9, v3

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardItems()[Le/d;

    move-result-object v10

    aget-object v10, v10, v3

    if-eqz v9, :cond_e

    if-eqz v10, :cond_e

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetrequested()[I

    move-result-object v11

    aget v11, v11, v3

    iget v12, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$serial:I

    if-gt v11, v12, :cond_e

    invoke-virtual {v9}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->size()I

    move-result v11

    invoke-virtual {v9, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->setCount(I)V

    invoke-virtual {v9}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->size()I

    move-result v7

    sub-int/2addr v7, v8

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    if-gez v2, :cond_a

    move v2, v1

    goto :goto_4

    :cond_a
    if-le v2, v7, :cond_b

    move v2, v7

    :cond_b
    :goto_4
    invoke-virtual {v9}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->size()I

    move-result v7

    if-ne v11, v7, :cond_c

    iget v7, v10, Le/d;->t:I

    if-eq v7, v2, :cond_d

    :cond_c
    move v5, v8

    :cond_d
    iput v2, v10, Le/d;->t:I

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardLastIdx()[I

    move-result-object v7

    aput v2, v7, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v2

    :cond_e
    :goto_5
    nop

    :cond_f
    add-int/lit8 v3, v3, 0x1

    if-gez v6, :cond_10

    goto :goto_6

    :cond_10
    add-int/lit8 v2, v6, 0x1

    goto/16 :goto_2

    :cond_11
    :goto_6
    if-nez v5, :cond_12

    iget-boolean p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    if-eqz p1, :cond_13

    :cond_12
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->o:Lc/o;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p1}, Lc/o;->invalidate()V

    :cond_13
    iget-boolean p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    const-string v0, "Wardrobe data refreshed"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_14
    return-void

    :cond_15
    :goto_7
    iget-boolean p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$showToast:Z

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$94;->val$host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_16
    return-void
.end method
