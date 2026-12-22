.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;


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

.field final synthetic val$effBlip:[Z

.field final synthetic val$effBlipCol:[I

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$slotId:I


# direct methods
.method constructor <init>([ILcom/d4trainer/bodyguard/BodyguardManager;I[ZLcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 457
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$effBlipCol:[I

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$slotId:I

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$effBlip:[Z

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIndexChanged(I)V
    .locals 5

    .line 460
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$effBlipCol:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 461
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$slotId:I

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$effBlip:[Z

    aget-boolean v1, v3, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "blip="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ";blipCol="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->applySlotOverride(ILjava/lang/String;)La/c;

    .line 462
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;->val$slotId:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 463
    return-void
.end method
