.class Lcom/d4trainer/plus/VehicleDoorsOverlay$25;
.super Ljava/lang/Object;
.source "VehicleDoorsOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleDoorsOverlay;->attachDragListener(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private maxX:I

.field private maxY:I

.field private minX:I

.field private minY:I

.field private startX:I

.field private startY:I

.field final synthetic this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwm(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetrootView(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    return v0

    :pswitch_1
    iget p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->downX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr p1, v0

    iget v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->downY:F

    sub-float/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v0, p2

    iget-object p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minX:I

    iget v3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->maxX:I

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minY:I

    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->maxY:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwm(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetrootView(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    return v1

    :pswitch_2
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->startX:I

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->downY:F

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetrootView(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwm(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager;

    move-result-object p2

    invoke-static {p1, p2}, La/i;->u(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object p2

    iget-object v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetrootView(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetrootView(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    const/high16 v4, 0x435c0000    # 220.0f

    if-gtz v2, :cond_1

    invoke-static {p1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    :cond_1
    if-gtz v3, :cond_2

    invoke-static {p1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    :cond_2
    if-eqz p2, :cond_3

    iget p1, p2, Ld/h;->a:I

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minX:I

    iget p1, p2, Ld/h;->b:I

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minY:I

    iget p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minX:I

    iget v0, p2, Ld/h;->c:I

    sub-int/2addr v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->maxX:I

    iget p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minY:I

    iget p2, p2, Ld/h;->d:I

    sub-int/2addr p2, v3

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->maxY:I

    goto :goto_1

    :cond_3
    iget-object p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetwm(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager;

    move-result-object p2

    invoke-static {p1, p2}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object p2

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minX:I

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minY:I

    iget v4, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minX:I

    aget v0, p2, v0

    sub-int/2addr v0, v2

    sub-int/2addr v0, p1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->maxX:I

    iget v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->minY:I

    aget p2, p2, v1

    sub-int/2addr p2, v3

    sub-int/2addr p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;->maxY:I

    :goto_1
    return v1

    :cond_4
    :goto_2
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
