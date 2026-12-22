.class Lcom/d4trainer/plus/GamepadManager$2;
.super Ljava/lang/Object;
.source "GamepadManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/GamepadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->-$$Nest$sfgetsOverlayRepeatDir()I

    move-result v0

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->-$$Nest$sfgetsHost()Lc/v;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lc/v;->u:Z

    if-eqz v2, :cond_1

    iget-boolean v1, v1, Lc/v;->v:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/GamepadManager;->-$$Nest$smhandleEventOnMain(II)V

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x55

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->-$$Nest$sfputsOverlayRepeatDir(I)V

    return-void
.end method
