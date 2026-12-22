.class Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar$86;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/D4TMenuRegistrar$86;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "-3|"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smtoastOnlineBlocked(Lc/v;)V

    goto/16 :goto_1

    :cond_1
    const-string v0, "NO_VEH"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    const-string v0, "Enter a vehicle first"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_2
    const-string v0, "NONE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    const-string v0, "Not supported on this vehicle"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_3
    const-string v0, "NO_PED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object v1, v1, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$label:Ljava/lang/String;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$label:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": OK"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$86$1;->this$0:Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    iget-object p1, p1, Lcom/d4trainer/plus/D4TMenuRegistrar$86;->val$host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
