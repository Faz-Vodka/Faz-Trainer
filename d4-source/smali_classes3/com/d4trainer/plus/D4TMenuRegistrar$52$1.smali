.class Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar$52;->b(Le/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$52;

.field final synthetic val$item:Le/d;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/D4TMenuRegistrar$52;Le/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$52;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;->val$item:Le/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;->val$item:Le/d;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    const-string v0, "ext_weap_gravity_gun:0"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$52;

    iget-object v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$52;

    iget-object v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    :cond_0
    return-void
.end method
