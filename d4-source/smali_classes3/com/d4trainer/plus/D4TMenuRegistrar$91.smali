.class Lcom/d4trainer/plus/D4TMenuRegistrar$91;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Le/c;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Le/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$cb:Le/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smisOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    iget-boolean v0, p1, Le/d;->r:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Le/d;->b(ZZ)V

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$host:Lc/v;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->o:Lc/o;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p1}, Lc/o;->invalidate()V

    :cond_1
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$91;->val$cb:Le/c;

    invoke-interface {v0, p1}, Le/c;->b(Le/d;)V

    return-void
.end method
