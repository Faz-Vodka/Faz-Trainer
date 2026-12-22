.class Lcom/d4trainer/plus/TrainerUiStyle$3;
.super Ljava/lang/Object;
.source "TrainerUiStyle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TrainerUiStyle;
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
    .locals 7

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetsPendingOutsideHost()Lc/v;

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetsPendingOutsideEvTs()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-static {v3}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfputsPendingOutsideHost(Lc/v;)V

    if-eqz v0, :cond_7

    iget-boolean v3, v0, Lc/v;->u:Z

    if-eqz v3, :cond_7

    iget-boolean v3, v0, Lc/v;->v:Z

    if-nez v3, :cond_7

    iget-boolean v3, v0, Lc/v;->w:Z

    if-nez v3, :cond_7

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$smisModalOpen(Lc/v;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    :cond_0
    iget-object v3, v0, Lc/v;->c:Lf/a;

    if-eqz v3, :cond_6

    iget-object v3, v0, Lc/v;->c:Lf/a;

    const-string v4, "tap_outside_close"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetsMenuOpenedMs()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x118

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetsLastClassicPadTouchMs()J

    move-result-wide v3

    sub-long v1, v3, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/16 v5, 0x82

    cmp-long v1, v1, v5

    if-lez v1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    cmp-long v1, v1, v5

    if-gtz v1, :cond_3

    goto :goto_0

    :cond_3
    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lc/v;->n:Lc/C;

    invoke-virtual {v1}, Lc/C;->b()V

    :cond_4
    invoke-virtual {v0}, Lc/v;->g()V

    return-void

    :cond_5
    :goto_0
    return-void

    :cond_6
    :goto_1
    return-void

    :cond_7
    :goto_2
    return-void
.end method
