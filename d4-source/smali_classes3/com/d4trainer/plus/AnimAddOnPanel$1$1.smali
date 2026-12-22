.class Lcom/d4trainer/plus/AnimAddOnPanel$1$1;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$1;->onReply(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

.field final synthetic val$reply:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/AnimAddOnPanel$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->val$reply:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->val$reply:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->val$reply:Ljava/lang/String;

    const-string v1, "NOT_FOUND"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$host:Lc/v;

    const-string v1, "Add-on animation not mounted in game (check dlclist.xml / mods)"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->val$reply:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->val$reply:Ljava/lang/String;

    const-string v1, "NO_PED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$host:Lc/v;

    const-string v1, "Player unavailable"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$displayName:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$displayName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$host:Lc/v;

    const-string v1, "Playing: "

    const-string v2, "Memutar: "

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$1;

    iget-object v2, v2, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$displayName:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
