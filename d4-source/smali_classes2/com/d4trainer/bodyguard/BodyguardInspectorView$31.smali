.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardInspectorView;->buildAttachmentChips(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[ILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bitIdx:I

.field final synthetic val$chip:Landroid/widget/TextView;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$host:Lc/v;

.field final synthetic val$maskRef:[I

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$theme:Lg/a;


# direct methods
.method constructor <init>(Lc/v;[IILandroid/content/Context;Lg/a;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 541
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$maskRef:[I

    iput p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$bitIdx:I

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$ctx:Landroid/content/Context;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$theme:Lg/a;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$chip:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 544
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 545
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$maskRef:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$bitIdx:I

    const/4 v2, 0x1

    shl-int v1, v2, v1

    and-int/2addr p1, v1

    if-nez p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v0

    .line 546
    :goto_0
    nop

    .line 547
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$maskRef:[I

    .line 546
    if-eqz p1, :cond_1

    aget v3, v1, v0

    iget v4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$bitIdx:I

    shl-int/2addr v2, v4

    or-int/2addr v2, v3

    aput v2, v1, v0

    goto :goto_1

    .line 547
    :cond_1
    aget v3, v1, v0

    iget v4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$bitIdx:I

    shl-int/2addr v2, v4

    not-int v2, v2

    and-int/2addr v2, v3

    aput v2, v1, v0

    .line 548
    :goto_1
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$chip:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, p1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 549
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 550
    :cond_2
    return-void
.end method
