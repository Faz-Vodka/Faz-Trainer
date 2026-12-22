.class Lcom/d4trainer/plus/D4TMenuRegistrar$8;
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

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$wantedRefs:[Le/d;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 3

    iget-boolean v0, p1, Le/d;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$wantedRefs:[Le/d;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$wantedRefs:[Le/d;

    aget-object v0, v0, v1

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$wantedRefs:[Le/d;

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    :cond_0
    iget-boolean v0, p1, Le/d;->r:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_pl_freeze_wanted:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p1, Le/d;->r:Z

    iget-boolean v2, p1, Le/d;->r:Z

    if-eqz v2, :cond_1

    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;

    invoke-direct {v2, p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;-><init>(Lcom/d4trainer/plus/D4TMenuRegistrar$8;Le/d;)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method
