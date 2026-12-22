.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;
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

.field final synthetic val$host:Lc/v;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$presets:Ljava/util/List;

.field final synthetic val$slotId:I


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Ljava/util/List;Lcom/d4trainer/bodyguard/BodyguardManager;ILc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 180
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$presets:Ljava/util/List;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$slotId:I

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIndexChanged(I)V
    .locals 4

    .line 183
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->clearAllInputFocus()V

    .line 184
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$presets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    .line 185
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$slotId:I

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

    .line 186
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$host:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 187
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;->val$slotId:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 188
    return-void
.end method
