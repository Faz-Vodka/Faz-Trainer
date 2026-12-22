.class Lcom/d4trainer/plus/TouchControlHud$30;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private activeId:I

.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;

.field final synthetic val$bitSupplier:Lcom/d4trainer/plus/TouchControlHud$BitSupplier;

.field final synthetic val$normalBg:Landroid/graphics/drawable/Drawable;

.field final synthetic val$pressedBg:Landroid/graphics/drawable/Drawable;

.field final synthetic val$repeatTask:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;Landroid/graphics/drawable/Drawable;Lcom/d4trainer/plus/TouchControlHud$BitSupplier;Ljava/lang/Runnable;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iput-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$pressedBg:Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$bitSupplier:Lcom/d4trainer/plus/TouchControlHud$BitSupplier;

    iput-object p4, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$repeatTask:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$normalBg:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->activeId:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p2

    iput p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->activeId:I

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$pressedBg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$bitSupplier:Lcom/d4trainer/plus/TouchControlHud$BitSupplier;

    invoke-interface {p2}, Lcom/d4trainer/plus/TouchControlHud$BitSupplier;->getBit()I

    move-result p2

    invoke-static {p1, p2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mfireAction(Lcom/d4trainer/plus/TouchControlHud;I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$repeatTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$repeatTask:Ljava/lang/Runnable;

    const-wide/16 v0, 0x8c

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v2

    :cond_0
    const/4 v3, -0x1

    if-eq v0, v2, :cond_3

    const/4 v4, 0x3

    if-eq v0, v4, :cond_3

    const/4 v4, 0x6

    if-ne v0, v4, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p2

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$30;->activeId:I

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->activeId:I

    if-eq p1, v3, :cond_2

    move v1, v2

    :cond_2
    return v1

    :cond_3
    :goto_0
    iput v3, p0, Lcom/d4trainer/plus/TouchControlHud$30;->activeId:I

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$normalBg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$30;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$30;->val$repeatTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return v2
.end method
