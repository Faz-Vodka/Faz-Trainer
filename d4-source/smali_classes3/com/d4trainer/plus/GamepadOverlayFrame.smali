.class public final Lcom/d4trainer/plus/GamepadOverlayFrame;
.super Landroid/widget/FrameLayout;
.source "GamepadOverlayFrame.java"


# instance fields
.field private final host:Lc/v;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc/v;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/d4trainer/plus/GamepadOverlayFrame;->host:Lc/v;

    return-void
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/GamepadOverlayFrame;->host:Lc/v;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/GamepadManager;->onOverlayMotionEvent(Lc/v;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/GamepadOverlayFrame;->host:Lc/v;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/GamepadManager;->onOverlayKeyEvent(Lc/v;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->onOverlayDetached()V

    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method
