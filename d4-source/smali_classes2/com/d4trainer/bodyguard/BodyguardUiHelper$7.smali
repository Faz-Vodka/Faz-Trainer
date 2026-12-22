.class Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$badge:Landroid/widget/TextView;

.field final synthetic val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

.field final synthetic val$curVal:[I

.field final synthetic val$max:I

.field final synthetic val$min:I

.field final synthetic val$safeStep:I

.field final synthetic val$suffix:Ljava/lang/String;


# direct methods
.method constructor <init>(III[ILandroid/widget/TextView;Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 325
    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$max:I

    iput p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$min:I

    iput p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$safeStep:I

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$curVal:[I

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$badge:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$suffix:Ljava/lang/String;

    iput-object p7, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 328
    if-eqz p3, :cond_0

    .line 329
    iget p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$max:I

    iget p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$min:I

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$safeStep:I

    mul-int/2addr p2, v0

    add-int/2addr p3, p2

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 330
    iget-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$curVal:[I

    const/4 p3, 0x0

    aput p1, p2, p3

    .line 331
    iget-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$badge:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$suffix:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    iget-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    invoke-interface {p2, p1, p3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;->onValueChanged(IZ)V

    .line 334
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 338
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 342
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;->val$curVal:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;->onValueChanged(IZ)V

    .line 343
    :cond_0
    return-void
.end method
