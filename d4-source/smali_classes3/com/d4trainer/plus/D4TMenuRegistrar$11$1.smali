.class Lcom/d4trainer/plus/D4TMenuRegistrar$11$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar$11;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$11;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/D4TMenuRegistrar$11;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$11$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "-3|"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$11$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$11;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$11;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    goto :goto_1

    :cond_1
    const-string v0, "NO_OBJECTIVE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$11$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$11;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$11;->val$host:Lc/v;

    const-string v0, "No active mission objective"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "NO_PED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$11$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$11;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$11;->val$host:Lc/v;

    const-string v0, "Teleported to mission objective"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$11$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$11;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$11;->val$host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
