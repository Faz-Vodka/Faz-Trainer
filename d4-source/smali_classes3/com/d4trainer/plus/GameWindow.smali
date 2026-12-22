.class public final Lcom/d4trainer/plus/GameWindow;
.super Ljava/lang/Object;
.source "GameWindow.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# static fields
.field private static fit:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static frameH:I

.field private static frameW:I

.field private static frameX:F

.field private static frameY:F

.field private static final location:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, Lcom/d4trainer/plus/GameWindow;->location:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static align(Landroid/view/View;Landroid/graphics/Canvas;FF)V
    .locals 4

    const/4 v0, 0x0

    cmpl-float v1, p2, v0

    if-lez v1, :cond_7

    cmpl-float v1, p3, v0

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    sget v1, Lcom/d4trainer/plus/GameWindow;->frameW:I

    if-lez v1, :cond_6

    sget v1, Lcom/d4trainer/plus/GameWindow;->frameH:I

    if-gtz v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/GameWindow;->location:[I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    sget p0, Lcom/d4trainer/plus/GameWindow;->frameX:F

    sget-object v1, Lcom/d4trainer/plus/GameWindow;->location:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GameWindow;->origin(FI)F

    move-result p0

    sget v1, Lcom/d4trainer/plus/GameWindow;->frameY:F

    sget-object v2, Lcom/d4trainer/plus/GameWindow;->location:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-static {v1, v2}, Lcom/d4trainer/plus/GameWindow;->origin(FI)F

    move-result v1

    cmpl-float v2, p0, v0

    if-nez v2, :cond_2

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_3

    :cond_2
    invoke-virtual {p1, p0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_3
    sget p0, Lcom/d4trainer/plus/GameWindow;->frameW:I

    int-to-float p0, p0

    cmpl-float p0, p0, p2

    if-nez p0, :cond_4

    sget p0, Lcom/d4trainer/plus/GameWindow;->frameH:I

    int-to-float p0, p0

    cmpl-float p0, p0, p3

    if-eqz p0, :cond_5

    :cond_4
    sget p0, Lcom/d4trainer/plus/GameWindow;->frameW:I

    int-to-float p0, p0

    div-float/2addr p0, p2

    sget p2, Lcom/d4trainer/plus/GameWindow;->frameH:I

    int-to-float p2, p2

    div-float/2addr p2, p3

    invoke-virtual {p1, p0, p2}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_5
    return-void

    :cond_6
    :goto_0
    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/CustomRatio;->applyTouchOverlayCanvasTransform(Landroid/view/View;Landroid/graphics/Canvas;FF)V

    return-void

    :cond_7
    :goto_1
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    new-instance v0, Lcom/d4trainer/plus/GameWindow;

    invoke-direct {v0}, Lcom/d4trainer/plus/GameWindow;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/GameWindow$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/GameWindow$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-static {p0}, Lcom/d4trainer/plus/GameWindow;->sync(Landroid/view/View;)V

    return-void
.end method

.method public static immersive(Landroid/view/View;)V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/GameWindow;->sync(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$attach$0(Landroid/view/View;)V
    .locals 1

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatio;->isFramedActive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/d4trainer/plus/GameWindow;->syncFit(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method static origin(FI)F
    .locals 0

    int-to-float p1, p1

    sub-float/2addr p0, p1

    return p0
.end method

.method public static sync(Landroid/view/View;)V
    .locals 2

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatio;->isFramedActive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/d4trainer/plus/GameWindow;->syncFit(Landroid/view/View;Z)V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatio;->isFramedActive()Z

    move-result v1

    invoke-static {v1, v0, p0}, Lcom/d4trainer/plus/GameWindow;->useWindow(ZII)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v1, v0, p0}, Lcom/d4trainer/plus/D4ExtBridge;->setTouchViewport(FFII)V

    :cond_1
    return-void
.end method

.method private static syncFit(Landroid/view/View;Z)V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/GameWindow;->fit:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/GameWindow;->fit:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :goto_0
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    if-eq v1, p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, p0, v1}, Lcom/d4trainer/plus/GameWindow;->useWindow(ZII)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    sget-object v3, Lcom/d4trainer/plus/GameWindow;->location:[I

    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v0, 0x1

    if-nez p1, :cond_3

    sget p1, Lcom/d4trainer/plus/GameWindow;->frameX:F

    sget-object v3, Lcom/d4trainer/plus/GameWindow;->location:[I

    aget v3, v3, v2

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-nez p1, :cond_3

    sget p1, Lcom/d4trainer/plus/GameWindow;->frameY:F

    sget-object v3, Lcom/d4trainer/plus/GameWindow;->location:[I

    aget v3, v3, v0

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-nez p1, :cond_3

    sget p1, Lcom/d4trainer/plus/GameWindow;->frameW:I

    if-ne p1, p0, :cond_3

    sget p1, Lcom/d4trainer/plus/GameWindow;->frameH:I

    if-eq p1, v1, :cond_4

    :cond_3
    sget-object p1, Lcom/d4trainer/plus/GameWindow;->location:[I

    aget p1, p1, v2

    int-to-float p1, p1

    sget-object v2, Lcom/d4trainer/plus/GameWindow;->location:[I

    aget v0, v2, v0

    int-to-float v0, v0

    invoke-static {p1, v0, p0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->setTouchViewport(FFII)V

    :cond_4
    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method public static trackFit(Landroid/view/View;)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/GameWindow;->fit:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/GameWindow;->fit:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/d4trainer/plus/GameWindow;->fit:Ljava/lang/ref/WeakReference;

    :cond_1
    return-void
.end method

.method static useWindow(ZII)Z
    .locals 0

    if-nez p0, :cond_0

    if-lt p1, p2, :cond_0

    const/16 p0, 0x140

    if-lt p1, p0, :cond_0

    const/16 p0, 0xb4

    if-lt p2, p0, :cond_0

    const/16 p0, 0x2000

    if-gt p1, p0, :cond_0

    if-gt p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static viewport(FFII)V
    .locals 1

    const/16 v0, 0x140

    if-lt p2, v0, :cond_0

    const/16 v0, 0xb4

    if-lt p3, v0, :cond_0

    const/16 v0, 0x2000

    if-gt p2, v0, :cond_0

    if-gt p3, v0, :cond_0

    sput p0, Lcom/d4trainer/plus/GameWindow;->frameX:F

    sput p1, Lcom/d4trainer/plus/GameWindow;->frameY:F

    sput p2, Lcom/d4trainer/plus/GameWindow;->frameW:I

    sput p3, Lcom/d4trainer/plus/GameWindow;->frameH:I

    :cond_0
    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_1

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/GameWindow;->sync(Landroid/view/View;)V

    :cond_1
    return-void
.end method
