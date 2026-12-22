.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;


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

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$slotId:I


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 411
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$slotId:I

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChanged(IZ)V
    .locals 3

    .line 414
    if-eqz p2, :cond_0

    .line 415
    iget-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$slotId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fDist="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->applySlotOverride(ILjava/lang/String;)La/c;

    .line 416
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;->val$slotId:I

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 418
    :cond_0
    return-void
.end method
