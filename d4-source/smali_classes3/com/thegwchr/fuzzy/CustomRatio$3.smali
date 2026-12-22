.class Lcom/thegwchr/fuzzy/CustomRatio$3;
.super Ljava/lang/Object;
.source "CustomRatio.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/CustomRatio;->installAfterNativeCreate(Landroid/app/NativeActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final loc:[I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatio$3;->loc:[I

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatio$3;->loc:[I

    invoke-static {p1}, Lcom/d4trainer/plus/GameWindow;->trackFit(Landroid/view/View;)V
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    iget-object p3, p0, Lcom/thegwchr/fuzzy/CustomRatio$3;->loc:[I

    const/4 p4, 0x0

    aget p3, p3, p4

    invoke-static {p3}, Lcom/thegwchr/fuzzy/CustomRatio;->-$$Nest$sfputsSessionOffX(I)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/CustomRatio$3;->loc:[I

    const/4 p5, 0x1

    aget p3, p3, p5

    invoke-static {p3}, Lcom/thegwchr/fuzzy/CustomRatio;->-$$Nest$sfputsSessionOffY(I)V

    const/16 p3, 0x140

    if-lt p2, p3, :cond_0

    const/16 p3, 0xb4

    if-lt p1, p3, :cond_0

    invoke-static {p2}, Lcom/thegwchr/fuzzy/CustomRatio;->-$$Nest$sfputsSessionWinW(I)V

    invoke-static {p1}, Lcom/thegwchr/fuzzy/CustomRatio;->-$$Nest$sfputsSessionWinH(I)V

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatio$3;->loc:[I

    aget p1, p1, p4

    int-to-float p1, p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatio$3;->loc:[I

    aget p2, p2, p5

    int-to-float p2, p2

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatio;->-$$Nest$sfgetsSessionWinW()I

    move-result p3

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatio;->-$$Nest$sfgetsSessionWinH()I

    move-result p4

    invoke-static {p1, p2, p3, p4}, Lcom/d4trainer/plus/D4ExtBridge;->setTouchViewport(FFII)V

    return-void
.end method
