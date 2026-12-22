.class Lcom/d4trainer/plus/AnimAddOnPanel$4$1;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$4;->onReply(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/AnimAddOnPanel$4;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/AnimAddOnPanel$4;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$4;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$host:Lc/v;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$4;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$4;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->h:Ljava/lang/String;

    const-string v1, "anim_addons"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$4;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_0
    return-void
.end method
