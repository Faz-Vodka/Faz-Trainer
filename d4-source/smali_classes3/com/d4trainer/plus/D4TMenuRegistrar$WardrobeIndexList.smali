.class final Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;
.super Ljava/util/AbstractList;
.source "D4TMenuRegistrar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WardrobeIndexList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private cachedIdx:I

.field private cachedMax:I

.field private cachedStr:Ljava/lang/String;

.field private count:I


# direct methods
.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedIdx:I

    iput v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedMax:I

    const-string v0, "0/0"

    iput-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedStr:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->count:I

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->get(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->count:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-gez p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    if-le p1, v0, :cond_1

    move p1, v0

    :cond_1
    :goto_0
    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedIdx:I

    if-ne p1, v1, :cond_2

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedMax:I

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedStr:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedStr:Ljava/lang/String;

    return-object p1

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedIdx:I

    iput v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedMax:I

    iput-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedStr:Ljava/lang/String;

    return-object v1
.end method

.method setCount(I)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->count:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->count:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->cachedIdx:I

    :cond_0
    return-void
.end method

.method public size()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->count:I

    return v0
.end method
