.class Lcom/d4trainer/plus/NitroSpeedoHud$3;
.super Ljava/lang/Object;
.source "NitroSpeedoHud.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;->attachCutoutListener(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/NitroSpeedoHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p1

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetsafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    if-ne v0, v3, :cond_0

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetsafeTop(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    if-ne v1, v3, :cond_0

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetsafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    if-ne v2, v3, :cond_0

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetsafeBottom(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    if-eq p1, v3, :cond_2

    :cond_0
    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v3, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fputsafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fputsafeTop(Lcom/d4trainer/plus/NitroSpeedoHud;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fputsafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fputsafeBottom(Lcom/d4trainer/plus/NitroSpeedoHud;I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mupdateCustomRatioViewport(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetnitroBtnView(Lcom/d4trainer/plus/NitroSpeedoHud;)Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetnitroBtnView(Lcom/d4trainer/plus/NitroSpeedoHud;)Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetgameDp(Lcom/d4trainer/plus/NitroSpeedoHud;)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->updateScale(F)V

    :cond_1
    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mrelayoutCorners(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$3;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mrelayoutNitroButton(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    :cond_2
    return-object p2
.end method
