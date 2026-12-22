.class Lcom/d4trainer/plus/TouchControlHud$28;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->makeHoldZBtn(Ljava/lang/String;F)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private activeId:I

.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;

.field final synthetic val$normalBg:Landroid/graphics/drawable/Drawable;

.field final synthetic val$pressedBg:Landroid/graphics/drawable/Drawable;

.field final synthetic val$zDir:F


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;FLandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iput p2, p0, Lcom/d4trainer/plus/TouchControlHud$28;->val$zDir:F

    iput-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$28;->val$pressedBg:Landroid/graphics/drawable/Drawable;

    iput-object p4, p0, Lcom/d4trainer/plus/TouchControlHud$28;->val$normalBg:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->activeId:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p2

    iput p2, p0, Lcom/d4trainer/plus/TouchControlHud$28;->activeId:I

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$28;->val$zDir:F

    invoke-static {p2, v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputmz(Lcom/d4trainer/plus/TouchControlHud;F)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$28;->val$pressedBg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mnudgeStream(Lcom/d4trainer/plus/TouchControlHud;)V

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

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$28;->activeId:I

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->activeId:I

    if-eq p1, v3, :cond_2

    move v1, v2

    :cond_2
    return v1

    :cond_3
    :goto_0
    iput v3, p0, Lcom/d4trainer/plus/TouchControlHud$28;->activeId:I

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputmz(Lcom/d4trainer/plus/TouchControlHud;F)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$28;->val$normalBg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmode(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v3

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v4

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmy(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v5

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetlx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v7

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetly(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v8

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$28;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeed(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v9

    const/4 v10, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    return v2
.end method
