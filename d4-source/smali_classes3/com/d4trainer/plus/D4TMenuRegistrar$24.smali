.class Lcom/d4trainer/plus/D4TMenuRegistrar$24;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$24;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 6

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$24;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v1, "ext_veh_rb_neon"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, v0, Le/d;->r:Z

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetNEON_RGB()[[I

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetNEON_RGB()[[I

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    iget p1, p1, Le/d;->t:I

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p1, v0, p1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$24;->val$host:Lc/v;

    aget v1, p1, v1

    aget v2, p1, v3

    const/4 v3, 0x2

    aget v3, p1, v3

    const/4 v4, 0x3

    aget p1, p1, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ext_lsc_neon:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
