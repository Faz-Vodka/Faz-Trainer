.class Lcom/d4trainer/plus/D4TMenuRegistrar$7;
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

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$wantedRefs:[Le/d;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 3

    iget-wide v0, p1, Le/d;->s:D

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, v0

    :cond_0
    const/4 v1, 0x5

    if-le p1, v1, :cond_1

    move p1, v1

    :cond_1
    if-lez p1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$wantedRefs:[Le/d;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$wantedRefs:[Le/d;

    aget-object v1, v1, v2

    iget-boolean v1, v1, Le/d;->r:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$wantedRefs:[Le/d;

    aget-object v1, v1, v2

    invoke-virtual {v1, v0, v0}, Le/d;->b(ZZ)V

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$host:Lc/v;

    iget-object v1, v1, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$7;->val$host:Lc/v;

    iget-object v1, v1, Lc/v;->o:Lc/o;

    invoke-virtual {v1}, Lc/o;->invalidate()V

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_pl_wanted:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method
