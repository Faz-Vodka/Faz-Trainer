.class Lcom/d4trainer/plus/TrainerUiStyle$4;
.super Ljava/lang/Object;
.source "TrainerUiStyle.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TrainerUiStyle;->applyMenuWindowPosition(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$targetHost:Lc/v;


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x4

    if-eq p2, v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    iget-boolean p2, p2, Lc/v;->u:Z

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    iget-boolean p2, p2, Lc/v;->v:Z

    if-nez p2, :cond_5

    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    iget-boolean p2, p2, Lc/v;->w:Z

    if-nez p2, :cond_5

    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    invoke-static {p2}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$smisModalOpen(Lc/v;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    iget-object p2, p2, Lc/v;->c:Lf/a;

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    iget-object p2, p2, Lc/v;->c:Lf/a;

    const-string v1, "tap_outside_close"

    invoke-virtual {p2, v1, v0}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetsMenuOpenedMs()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x118

    cmp-long p2, v3, v5

    if-gez p2, :cond_3

    return v0

    :cond_3
    iget-object p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$4;->val$targetHost:Lc/v;

    invoke-static {p2}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfputsPendingOutsideHost(Lc/v;)V

    invoke-static {v1, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfputsPendingOutsideEvTs(J)V

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetOUTSIDE_CLOSE_RUNNABLE()Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->-$$Nest$sfgetOUTSIDE_CLOSE_RUNNABLE()Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x23

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_0
    return v0

    :cond_5
    :goto_1
    return v0

    :cond_6
    :goto_2
    return v0
.end method
