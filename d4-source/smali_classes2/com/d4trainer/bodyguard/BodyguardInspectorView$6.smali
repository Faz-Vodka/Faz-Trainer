.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;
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

.field final synthetic val$host:Lc/v;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$slotId:I

.field final synthetic val$slotModelInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 206
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$slotModelInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p5, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$slotId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 209
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 211
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$slotModelInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$slotModelInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 210
    :goto_0
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 212
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 213
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$host:Lc/v;

    const-string v0, "Enter a valid ped model or hash"

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    .line 214
    return-void

    .line 216
    :cond_1
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->clearAllInputFocus()V

    .line 217
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$slotId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "model="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->applySlotOverride(ILjava/lang/String;)La/c;

    move-result-object p1

    .line 218
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$host:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 219
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;->val$slotId:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 220
    return-void
.end method
