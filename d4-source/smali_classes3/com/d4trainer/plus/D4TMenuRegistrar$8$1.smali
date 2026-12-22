.class Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar$8;->b(Le/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$8;

.field final synthetic val$d:Le/d;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/D4TMenuRegistrar$8;Le/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$8;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->val$d:Le/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->val$d:Le/d;

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    const-string v0, "OK:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$8;

    iget-object v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$wantedRefs:[Le/d;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$8;

    iget-object v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$wantedRefs:[Le/d;

    aget-object v0, v0, v1

    int-to-double v2, p1

    invoke-virtual {v0, v2, v3, v1}, Le/d;->e(DZ)V

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$8;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->o:Lc/o;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$8$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$8;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$8;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p1}, Lc/o;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    :cond_1
    return-void
.end method
