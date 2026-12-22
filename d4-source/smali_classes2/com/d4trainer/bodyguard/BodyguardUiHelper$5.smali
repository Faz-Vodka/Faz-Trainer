.class Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$host:Lc/v;

.field final synthetic val$min:I

.field final synthetic val$safeStep:I

.field final synthetic val$seekBar:Landroid/widget/SeekBar;

.field final synthetic val$suffix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;I[IILandroid/widget/SeekBar;Landroid/widget/TextView;Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$host:Lc/v;

    iput p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$min:I

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$curVal:[I

    iput p4, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$safeStep:I

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$seekBar:Landroid/widget/SeekBar;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$badge:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$suffix:Ljava/lang/String;

    iput-object p8, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 303
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 304
    iget p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$min:I

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$curVal:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$safeStep:I

    sub-int/2addr v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 305
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$curVal:[I

    aput p1, v0, v1

    .line 306
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$seekBar:Landroid/widget/SeekBar;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$min:I

    sub-int v1, p1, v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$safeStep:I

    div-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 307
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$badge:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$suffix:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;->onValueChanged(IZ)V

    .line 309
    :cond_0
    return-void
.end method
