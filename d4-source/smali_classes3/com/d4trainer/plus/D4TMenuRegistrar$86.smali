.class Lcom/d4trainer/plus/D4TMenuRegistrar$86;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cmd:Ljava/lang/String;

.field final synthetic val$host:Lc/v;

.field final synthetic val$label:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$cmd:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smisOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$cmd:Ljava/lang/String;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;-><init>(Lcom/d4trainer/plus/D4TMenuRegistrar$86;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method
