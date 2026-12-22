.class final Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;
.super Landroid/view/View;
.source "TouchControlHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TouchControlHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SwipeLookPad"
.end annotation


# instance fields
.field private activePointerId:I

.field private final degPerPxPitch:F

.field private final degPerPxYaw:F

.field private downX:F

.field private downY:F

.field private dragged:Z

.field private lastX:F

.field private lastY:F

.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;

.field private final touchSlopSq:F


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x3ed70a3d    # 0.42f

    div-float/2addr v0, p1

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->degPerPxYaw:F

    const v0, 0x3ea3d70a    # 0.32f

    div-float/2addr v0, p1

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->degPerPxPitch:F

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->touchSlopSq:F

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetattached(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForMenu(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForApp(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    return v1

    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    if-ne p1, v0, :cond_1

    iput v2, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    :cond_1
    return v3

    :pswitch_2
    iput v2, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    return v3

    :pswitch_3
    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_2

    return v1

    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->lastX:F

    sub-float v0, v1, v0

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->lastY:F

    sub-float v2, p1, v2

    iget-boolean v4, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    if-nez v4, :cond_3

    iget v4, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->downX:F

    sub-float v4, v1, v4

    iget v5, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->downY:F

    sub-float v5, p1, v5

    mul-float/2addr v4, v4

    mul-float/2addr v5, v5

    add-float/2addr v4, v5

    iget v5, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->touchSlopSq:F

    cmpl-float v4, v4, v5

    if-lez v4, :cond_3

    iput-boolean v3, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v4}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mhideSwipeHint(Lcom/d4trainer/plus/TouchControlHud;)V

    :cond_3
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3ecccccd    # 0.4f

    cmpl-float v4, v4, v5

    if-gez v4, :cond_4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_5

    :cond_4
    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->lastX:F

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->lastY:F

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmode(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result p1

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->degPerPxYaw:F

    mul-float/2addr v0, v1

    neg-float v1, v2

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->degPerPxPitch:F

    mul-float/2addr v1, v2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLookDelta(IFF)V

    :cond_5
    return v3

    :pswitch_4
    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput v2, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0, v4, p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$misTapOnFloatingOrb(Lcom/d4trainer/plus/TouchControlHud;FF)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mtoggleTrainerMenu(Lcom/d4trainer/plus/TouchControlHud;)V

    :cond_6
    return v3

    :pswitch_5
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->activePointerId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->lastX:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->downX:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->lastY:F

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->downY:F

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;->dragged:Z

    return v3

    :cond_7
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
