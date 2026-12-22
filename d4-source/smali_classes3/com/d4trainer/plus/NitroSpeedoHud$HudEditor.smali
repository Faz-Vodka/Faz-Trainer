.class final Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;
.super Landroid/widget/FrameLayout;
.source "NitroSpeedoHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HudEditor"
.end annotation


# instance fields
.field active:I

.field downX:F

.field downY:F

.field dx:F

.field dy:F

.field final heightPx:I

.field left:I

.field maxX:I

.field maxY:I

.field menu:Landroid/view/View;

.field final nos:Z

.field final origin:[I

.field final preview:Landroid/view/View;

.field final synthetic this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

.field final toolbar:Landroid/widget/LinearLayout;

.field top:I

.field final widthPx:I


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V
    .locals 11

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    const/4 v1, -0x1

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->active:I

    iput-boolean p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->nos:Z

    const v1, 0x66050b14

    invoke-virtual {p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->setBackgroundColor(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->setClickable(Z)V

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetnitroColorIdx(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    aget v9, v2, v3

    if-eqz p2, :cond_0

    new-instance v2, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v9}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;-><init>(Landroid/content/Context;I)V

    const v3, 0x3f51eb85    # 0.82f

    const v4, 0x3eb33333    # 0.35f

    invoke-virtual {v2, v3, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->updateTelemetry(FFZ)V

    iput-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedWidth()I

    move-result v3

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    invoke-virtual {v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedHeight()I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object v5

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetunitMph(Lcom/d4trainer/plus/NitroSpeedoHud;)Z

    move-result v6

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetspeedoNumColorIdx(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    aget v7, v2, v3

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetspeedoUnitColorIdx(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v3

    aget v8, v2, v3

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;-><init>(Landroid/content/Context;ZIIIZ)V

    const/16 v2, 0x80

    invoke-virtual {v4, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setSpeed(I)V

    const/16 v2, 0xb9

    invoke-virtual {v4, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setMaxSpeed(I)V

    iput-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v4}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedWidth()I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    invoke-virtual {v4}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    :goto_0
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0x6fefdfd0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, -0xb81925

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    const/16 v7, 0x33

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v2, v4}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p0, v5}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v3

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v6

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0xfeadccb

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    new-instance v2, Landroid/widget/TextView;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const v3, -0x170901

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    if-eqz p2, :cond_1

    const-string p2, "NOS"

    goto :goto_1

    :cond_1
    const-string p2, "Speedometer"

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    const-string v0, "Drag to position. Tap Save to apply."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "  \u00b7  "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor$$ExternalSyntheticLambda0;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;)V

    const-string v0, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {p0, p2, v0, p1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    new-instance p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor$$ExternalSyntheticLambda1;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;)V

    const-string v0, "Reset"

    invoke-virtual {p0, p2, v0, p1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    new-instance p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor$$ExternalSyntheticLambda2;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;)V

    const-string v0, "Save"

    invoke-virtual {p0, p2, v0, p1, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v0, v0, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method action(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p4, :cond_0

    const v1, -0xf7ddcf

    goto :goto_0

    :cond_0
    const v1, -0xe0701

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-virtual {p0, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result p2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz p4, :cond_1

    const p4, -0xb81925

    goto :goto_1

    :cond_1
    const p4, -0xd5bfa7

    :goto_1
    invoke-virtual {p2, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p4, 0x41200000    # 10.0f

    invoke-virtual {p0, p4}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p2, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42400000    # 48.0f

    invoke-virtual {p0, p3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result p3

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-direct {p2, v2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 p3, 0x40400000    # 3.0f

    invoke-virtual {p0, p3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result p4

    invoke-virtual {p0, p3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v1

    invoke-virtual {p0, p3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result p3

    invoke-virtual {p2, p4, v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method commit(I)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgeteditor(Lcom/d4trainer/plus/NitroSpeedoHud;)Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    move-result-object v0

    if-eq v0, p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    iget-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->nos:Z

    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$msaveCustom(Lcom/d4trainer/plus/NitroSpeedoHud;ZI)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mcloseEditor(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V

    return-void
.end method

.method controls()V
    .locals 5

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->left:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setX(F)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v0

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v2

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    cmpg-float v2, v2, v4

    if-gez v2, :cond_0

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxY:I

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v4

    sub-int/2addr v3, v4

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    add-int/2addr v2, v0

    int-to-float v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setY(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method dp(F)I
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetdensity(Lcom/d4trainer/plus/NitroSpeedoHud;)F

    move-result v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method synthetic lambda$new$0$com-d4trainer-plus-NitroSpeedoHud$HudEditor(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mcloseEditor(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V

    return-void
.end method

.method synthetic lambda$new$1$com-d4trainer-plus-NitroSpeedoHud$HudEditor(Landroid/view/View;)V
    .locals 0

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->commit(I)V

    return-void
.end method

.method synthetic lambda$new$2$com-d4trainer-plus-NitroSpeedoHud$HudEditor(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->left:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxX:I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->left:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxY:I

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->packPosition(FF)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->commit(I)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 10

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    move v0, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, p1

    move-object p1, p0

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    invoke-virtual {p0, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->getLocationOnScreen([I)V

    iget-object p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetvpSafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p2

    iget-object v1, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    sub-int/2addr p2, v1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->left:I

    iget-object p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetvpSafeTop(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p2

    iget-object v1, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    const/4 v3, 0x1

    aget v1, v1, v3

    sub-int/2addr p2, v1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    iget p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->left:I

    sub-int p3, p5, p3

    iget-object p5, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p5}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetscreenW(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p5

    iget-object v1, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetvpSafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v1

    sub-int/2addr p5, v1

    iget-object v1, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    aget v1, v1, v2

    sub-int/2addr p5, v1

    invoke-static {p3, p5}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget p5, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    sub-int/2addr p3, p5

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxX:I

    iget p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    sub-int p5, v0, p4

    iget-object p3, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetscreenH(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p3

    iget-object p4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p4}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetvpSafeBottom(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p4

    sub-int/2addr p3, p4

    iget-object p4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    aget p4, p4, v3

    sub-int/2addr p3, p4

    invoke-static {p5, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget p4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    sub-int/2addr p3, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxY:I

    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v5}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iget-object v4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    iget-boolean p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->nos:Z

    if-eqz p2, :cond_1

    iget-object p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetnitroPos(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p2

    goto :goto_0

    :cond_1
    iget-object p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetspeedoPos(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p2

    :goto_0
    move v6, p2

    iget v7, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    iget v8, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    iget-boolean v9, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->nos:Z

    invoke-static/range {v4 .. v9}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$mcomputeCornerLayout(Lcom/d4trainer/plus/NitroSpeedoHud;Landroid/view/WindowManager$LayoutParams;IIIZ)V

    iget p2, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    and-int/lit8 p2, p2, 0x7

    const/4 p3, 0x5

    if-ne p2, p3, :cond_2

    iget-object p2, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetscreenW(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p2

    iget p3, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr p2, p3

    iget p3, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    sub-int/2addr p2, p3

    goto :goto_1

    :cond_2
    iget p2, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    :goto_1
    iget p3, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    and-int/lit8 p3, p3, 0x70

    const/16 p4, 0x50

    if-ne p3, p4, :cond_3

    iget-object p3, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {p3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetscreenH(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result p3

    iget p4, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr p3, p4

    iget p4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    sub-int/2addr p3, p4

    goto :goto_2

    :cond_3
    iget p3, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    :goto_2
    iget-object p4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    aget p4, p4, v2

    sub-int/2addr p2, p4

    int-to-float p2, p2

    iget-object p4, p1, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->origin:[I

    aget p4, p4, v3

    sub-int/2addr p3, p4

    int-to-float p3, p3

    invoke-virtual {p0, p2, p3}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->place(FF)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->controls()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    const/high16 p1, 0x43c60000    # 396.0f

    invoke-virtual {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result p1

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->getMeasuredWidth()I

    move-result p2

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetvpSafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v0

    sub-int/2addr p2, v0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$fgetvpSafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;)I

    move-result v0

    sub-int/2addr p2, v0

    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p0, v0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v0

    sub-int/2addr p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->getMeasuredHeight()I

    move-result v0

    const/high16 v1, -0x80000000

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->measure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->active:I

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->downX:F

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->downY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->downX:F

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dx:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->downY:F

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dy:F

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dx:F

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dx:F

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    invoke-virtual {p0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v2

    add-int/2addr v3, v2

    int-to-float v2, v3

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dy:F

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dy:F

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    invoke-virtual {p0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dp(F)I

    move-result v2

    add-int/2addr v3, v2

    int-to-float v2, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    :cond_0
    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->widthPx:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dx:F

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->heightPx:I

    int-to-float v1, v1

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dy:F

    :cond_1
    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->toolbar:Landroid/widget/LinearLayout;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->active:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v0, v2, :cond_4

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->active:I

    if-ltz p1, :cond_3

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->downX:F

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->downY:F

    invoke-virtual {p0, p1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->place(FF)V

    :cond_3
    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->active:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->controls()V

    goto :goto_0

    :cond_4
    if-ltz v1, :cond_7

    const/4 v2, 0x2

    const/4 v5, 0x6

    if-eq v0, v2, :cond_5

    if-eqz v0, :cond_5

    if-eq v0, v4, :cond_5

    if-ne v0, v5, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    if-ne v2, v1, :cond_7

    :cond_5
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dx:F

    sub-float/2addr v2, v6

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->dy:F

    sub-float/2addr p1, v1

    invoke-virtual {p0, v2, p1}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->place(FF)V

    if-eq v0, v4, :cond_6

    if-ne v0, v5, :cond_7

    :cond_6
    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->active:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->controls()V

    :cond_7
    :goto_0
    return v4
.end method

.method place(FF)V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->left:I

    int-to-float v1, v1

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxX:I

    int-to-float v2, v2

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setX(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->preview:Landroid/view/View;

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->maxY:I

    int-to-float v1, v1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    return-void
.end method
