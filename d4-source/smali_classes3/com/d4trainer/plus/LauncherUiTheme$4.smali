.class Lcom/d4trainer/plus/LauncherUiTheme$4;
.super Landroid/widget/LinearLayout;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->addTelegramChannelChip(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$badgeReservePx:I

.field final synthetic val$detail:Landroid/widget/TextView;

.field final synthetic val$header:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;ILandroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    iput p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$4;->val$badgeReservePx:I

    iput-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$4;->val$header:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$4;->val$detail:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$4;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$4;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$4;->val$badgeReservePx:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$4;->val$header:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$4;->val$detail:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method
