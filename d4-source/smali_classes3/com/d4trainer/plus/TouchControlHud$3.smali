.class Lcom/d4trainer/plus/TouchControlHud$3;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TouchControlHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetattached(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForApp(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethost(Lcom/d4trainer/plus/TouchControlHud;)Lc/v;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethost(Lcom/d4trainer/plus/TouchControlHud;)Lc/v;

    move-result-object v0

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethost(Lcom/d4trainer/plus/TouchControlHud;)Lc/v;

    move-result-object v0

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/TouchControlHud;)Landroid/content/Context;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->readTouchAbortSeq(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetlastTouchAbortSeq(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v1

    if-eq v0, v1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v1, v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputlastTouchAbortSeq(Lcom/d4trainer/plus/TouchControlHud;I)V

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->exitActiveMode()V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$3;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_3
    :goto_1
    return-void
.end method
