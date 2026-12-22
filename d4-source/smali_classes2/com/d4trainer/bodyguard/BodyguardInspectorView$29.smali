.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardInspectorView;->render(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardEntry;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

.field final synthetic val$effLbl:[Z

.field final synthetic val$host:Lc/v;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$slotId:I

.field final synthetic val$slotLblInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;[ZLcom/d4trainer/bodyguard/BodyguardManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 492
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotLblInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$effLbl:[Z

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p6, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 495
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 497
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotLblInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotLblInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 496
    :goto_0
    const/16 v0, 0x1c

    invoke-static {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeTextInput(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 498
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "Bodyguard"

    .line 499
    :cond_1
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->clearAllInputFocus()V

    .line 500
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$effLbl:[Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 501
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "lbl=1;lblTxt="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->applySlotOverride(ILjava/lang/String;)La/c;

    .line 502
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$host:Lc/v;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Updated #"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " label"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    .line 503
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;->val$slotId:I

    invoke-interface {p1, v0, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 504
    return-void
.end method
