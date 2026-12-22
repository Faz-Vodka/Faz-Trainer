.class final Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WardrobeSlotChange"
.end annotation


# instance fields
.field private final host:Lc/v;

.field private final mode:I

.field private final nativeSlot:I

.field private final slotIdx:I


# direct methods
.method static bridge synthetic -$$Nest$fgethost(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)Lc/v;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->host:Lc/v;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmode(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->mode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetslotIdx(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    return p0
.end method

.method constructor <init>(Lc/v;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->host:Lc/v;

    iput p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    iput p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->nativeSlot:I

    iput p4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->mode:I

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 7

    if-eqz p1, :cond_c

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardItems()[Le/d;

    move-result-object v0

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    aget-object v0, v0, v1

    if-eq p1, v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smisOnlineBlocked(Lc/v;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardLists()[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    move-result-object v0

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->size()I

    move-result v0

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardLastIdx()[I

    move-result-object v2

    iget v3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    aget v2, v2, v3

    nop

    if-le v0, v1, :cond_6

    if-ltz v2, :cond_6

    iget v3, p1, Le/d;->t:I

    sub-int/2addr v3, v2

    const/4 v4, -0x1

    if-eq v3, v4, :cond_5

    if-nez v2, :cond_3

    iget v5, p1, Le/d;->t:I

    add-int/lit8 v6, v0, -0x1

    if-ne v5, v6, :cond_3

    goto :goto_1

    :cond_3
    if-gez v3, :cond_6

    sub-int/2addr v0, v1

    if-ne v2, v0, :cond_4

    iget v0, p1, Le/d;->t:I

    if-eqz v0, :cond_6

    :cond_4
    goto :goto_2

    :cond_5
    :goto_1
    goto :goto_2

    :cond_6
    move v4, v1

    :goto_2
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardLastIdx()[I

    move-result-object v0

    iget v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    iget v3, p1, Le/d;->t:I

    aput v3, v0, v2

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->mode:I

    const-string v2, ":"

    if-nez v0, :cond_7

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->nativeSlot:I

    iget v3, p1, Le/d;->t:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ext_wardrobe_set_comp:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_7
    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->mode:I

    if-ne v0, v1, :cond_8

    iget v0, p1, Le/d;->t:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ext_wardrobe_set_comp_tex:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_8
    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->mode:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_9

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->nativeSlot:I

    iget v3, p1, Le/d;->t:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ext_wardrobe_set_prop:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_9
    iget v0, p1, Le/d;->t:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_wardrobe_set_prop_tex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetselectionSerial()I

    move-result v2

    add-int/2addr v2, v1

    invoke-static {v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfputselectionSerial(I)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetrequested()[I

    move-result-object v1

    iget v3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    aput v2, v1, v3

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;

    invoke-direct {v1, p0, v2, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange$1;-><init>(Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;ILe/d;)V

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_a
    :goto_4
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsWardLastIdx()[I

    move-result-object v0

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->slotIdx:I

    aget v0, v0, v1

    iput v0, p1, Le/d;->t:I

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smisOnlineBlocked(Lc/v;)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_b
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;->host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    return-void

    :cond_c
    :goto_5
    return-void
.end method
