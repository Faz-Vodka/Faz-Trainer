.class Lcom/d4trainer/plus/D4TMenuRegistrar$92;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;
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

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$92;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$92;->val$cb:Le/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$92;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smisOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$92;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$92;->val$cb:Le/c;

    invoke-interface {v0, p1}, Le/c;->b(Le/d;)V

    return-void
.end method
