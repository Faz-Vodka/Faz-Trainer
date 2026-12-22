.class Lcom/d4trainer/plus/LauncherUiTheme$9;
.super Ljava/lang/Object;
.source "LauncherUiTheme.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->addTrainerTogglePill(Landroid/app/Activity;Landroid/view/ViewGroup;FFIII)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$applyVisual:Ljava/lang/Runnable;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$pill:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$9;->val$applyVisual:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$9;->val$pill:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$9;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-nez p2, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    move v1, v0

    :cond_2
    if-nez v1, :cond_3

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    :cond_3
    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$9;->val$applyVisual:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$9;->val$pill:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_4

    iget-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$9;->val$ctx:Landroid/content/Context;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p2

    goto :goto_2

    :cond_4
    const/4 p2, 0x0

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setElevation(F)V

    return-void
.end method
