.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;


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

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$slotId:I


# direct methods
.method constructor <init>([ZLcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 468
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$effLbl:[Z

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$slotId:I

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggled(Z)V
    .locals 4

    .line 471
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$effLbl:[Z

    const/4 v1, 0x0

    aput-boolean p1, v0, v1

    .line 472
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$slotId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lbl="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->applySlotOverride(ILjava/lang/String;)La/c;

    .line 473
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;->val$slotId:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 474
    return-void
.end method
