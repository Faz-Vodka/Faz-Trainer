.class Lcom/d4trainer/plus/NitroSpeedoHud$1;
.super Ljava/lang/Object;
.source "NitroSpeedoHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/NitroSpeedoHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetpolling(Lcom/d4trainer/plus/NitroSpeedoHud;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetappHidden(Lcom/d4trainer/plus/NitroSpeedoHud;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetspeedoOn(Lcom/d4trainer/plus/NitroSpeedoHud;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetnitroOn(Lcom/d4trainer/plus/NitroSpeedoHud;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mtickOnce(Lcom/d4trainer/plus/NitroSpeedoHud;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetpolling(Lcom/d4trainer/plus/NitroSpeedoHud;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$1;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fputpolling(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V

    return-void
.end method
