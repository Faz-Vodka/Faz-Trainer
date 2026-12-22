.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$effAttach:[I

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$slotId:I


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardManager;I[ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 275
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$slotId:I

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$effAttach:[I

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 278
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$slotId:I

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$effAttach:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "attach="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->applySlotOverride(ILjava/lang/String;)La/c;

    .line 279
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;->val$slotId:I

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 280
    return-void
.end method
