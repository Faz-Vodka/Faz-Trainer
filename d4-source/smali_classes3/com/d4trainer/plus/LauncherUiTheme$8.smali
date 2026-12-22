.class Lcom/d4trainer/plus/LauncherUiTheme$8;
.super Ljava/lang/Object;
.source "LauncherUiTheme.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->addTrainerTogglePill(Landroid/app/Activity;Landroid/view/ViewGroup;FFIII)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$badge:Landroid/widget/TextView;

.field final synthetic val$bgOff:Landroid/graphics/drawable/StateListDrawable;

.field final synthetic val$bgOn:Landroid/graphics/drawable/StateListDrawable;

.field final synthetic val$label:Landroid/widget/TextView;

.field final synthetic val$pill:Landroid/widget/LinearLayout;

.field final synthetic val$state:[Z

.field final synthetic val$sw:Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;


# direct methods
.method constructor <init>([ZLandroid/widget/LinearLayout;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/StateListDrawable;Landroid/widget/TextView;Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$state:[Z

    iput-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$pill:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$bgOn:Landroid/graphics/drawable/StateListDrawable;

    iput-object p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$bgOff:Landroid/graphics/drawable/StateListDrawable;

    iput-object p5, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$label:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$sw:Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;

    iput-object p7, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$badge:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$state:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$pill:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->isFocused()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$pill:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$pill:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$bgOn:Landroid/graphics/drawable/StateListDrawable;

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$bgOff:Landroid/graphics/drawable/StateListDrawable;

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$label:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    const/4 v3, -0x1

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    const v3, -0xd0904

    goto :goto_1

    :cond_4
    const v3, -0x594d3c

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$label:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$sw:Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;

    invoke-virtual {v1, v0}, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->setChecked(Z)V

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$badge:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    const-string v2, "ON"

    goto :goto_2

    :cond_5
    const-string v2, "OFF"

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$8;->val$badge:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    const v0, -0xc02974

    goto :goto_3

    :cond_6
    const v0, -0x7b6d58

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
