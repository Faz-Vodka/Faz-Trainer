.class Lcom/d4trainer/plus/VehicleDoorsOverlay$2;
.super Landroid/widget/LinearLayout;
.source "VehicleDoorsOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleDoorsOverlay;->buildRoot()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$2;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    :cond_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
