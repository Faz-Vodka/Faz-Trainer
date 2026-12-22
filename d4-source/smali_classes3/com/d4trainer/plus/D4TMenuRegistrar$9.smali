.class Lcom/d4trainer/plus/D4TMenuRegistrar$9;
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

.field final synthetic val$wantedRefs:[Le/d;


# direct methods
.method constructor <init>([Le/d;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 7

    iget-boolean v0, p1, Le/d;->r:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    aget-object v0, v0, v2

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    aget-object v0, v0, v2

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    aget-object v3, v3, v1

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    aget-object v3, v3, v1

    iget-wide v3, v3, Le/d;->s:D

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-eqz v3, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$wantedRefs:[Le/d;

    aget-object v0, v0, v1

    invoke-virtual {v0, v5, v6, v1}, Le/d;->e(DZ)V

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$9;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    :cond_2
    iget-boolean p1, p1, Le/d;->r:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_pl_never_wanted:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method
