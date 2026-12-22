.class Lcom/d4trainer/plus/TouchControlHud$1;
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

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetattached(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForMenu(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForApp(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmy(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmz(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetlx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetly(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmode(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v3

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v4

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmy(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v5

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmz(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v6

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetlx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v7

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetly(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v8

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeed(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v9

    const/4 v10, 0x0

    invoke-static/range {v3 .. v10}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x19

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputstreaming(Lcom/d4trainer/plus/TouchControlHud;Z)V

    :goto_2
    return-void

    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$1;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputstreaming(Lcom/d4trainer/plus/TouchControlHud;Z)V

    return-void
.end method
