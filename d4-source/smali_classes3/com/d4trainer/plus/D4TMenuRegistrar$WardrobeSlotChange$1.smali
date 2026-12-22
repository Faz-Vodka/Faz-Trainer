.class Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->b(Le/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

.field final synthetic val$d:Le/d;

.field final synthetic val$serial:I


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;ILe/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    iput p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$serial:I

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$d:Le/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 8

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetrequested()[I

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgetslotIdx(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I

    move-result v1

    aget v0, v0, v1

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$serial:I

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$d:Le/d;

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardItems()[Le/d;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {v2}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgetslotIdx(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I

    move-result v2

    aget-object v1, v1, v2

    if-eq v0, v1, :cond_0

    goto/16 :goto_6

    :cond_0
    const-string v0, "STALE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    const-string v0, "Variation unavailable"

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    invoke-static {p1, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smsyncWardrobeSelectors(Lc/v;ZI)V

    goto/16 :goto_5

    :cond_1
    if-eqz p1, :cond_f

    const-string v0, "DROPPED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "BUSY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_4

    :cond_2
    const-string v0, "OK:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x3

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    :try_start_0
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object v3, p1, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {v4}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgetslotIdx(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I

    move-result v4

    invoke-static {v4, v0, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smupdateWardrobeSlotState(III)V

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgetmode(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x4

    const-string v4, "U"

    const/4 v5, 0x5

    const/4 v6, -0x1

    if-eqz v0, :cond_3

    :try_start_1
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgetmode(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I

    move-result v0

    if-ne v0, v2, :cond_7

    :cond_3
    array-length v0, p1

    if-lt v0, v5, :cond_7

    aget-object v0, p1, v1

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    aget-object v0, p1, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object v1, p1, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {v2}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgetmode(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I

    move-result v2

    if-nez v2, :cond_4

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetrequested()[I

    move-result-object v2

    const/16 v3, 0xc

    aget v2, v2, v3

    iget v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$serial:I

    if-gt v2, v7, :cond_5

    invoke-static {v3, v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smupdateWardrobeSlotState(III)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetrequested()[I

    move-result-object v2

    const/16 v3, 0x12

    aget v2, v2, v3

    iget v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$serial:I

    if-gt v2, v7, :cond_5

    invoke-static {v3, v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smupdateWardrobeSlotState(III)V

    :cond_5
    :goto_0
    array-length v0, p1

    const/4 v1, 0x7

    if-lt v0, v1, :cond_6

    aget-object v0, p1, v5

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x6

    move v3, v0

    goto :goto_1

    :cond_6
    move v3, v6

    :goto_1
    goto :goto_2

    :cond_7
    array-length v0, p1

    if-lt v0, v5, :cond_8

    aget-object v0, p1, v1

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_2

    :cond_8
    move v3, v6

    :goto_2
    if-ltz v3, :cond_9

    aget-object p1, p1, v3

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->val$serial:I

    invoke-static {p1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smapplyWardrobeCompanionPayload(Ljava/lang/String;I)V

    :cond_9
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    iget-object p1, p1, Lc/v;->o:Lc/o;

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    iget-object p1, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p1}, Lc/o;->invalidate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    :cond_a
    :goto_3
    nop

    :cond_b
    goto :goto_5

    :cond_c
    const-string v0, "-3|"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    goto :goto_5

    :cond_d
    const-string v0, "NO_PED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_10

    :cond_e
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    invoke-static {p1, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smsyncWardrobeSelectors(Lc/v;ZI)V

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_5

    :cond_f
    :goto_4
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->-$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;

    move-result-object p1

    const/16 v0, 0x8

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smsyncWardrobeSelectors(Lc/v;ZI)V

    :cond_10
    :goto_5
    return-void

    :cond_11
    :goto_6
    return-void
.end method
