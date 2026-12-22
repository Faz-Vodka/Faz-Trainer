.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;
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


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 141
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput p4, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$slotId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 144
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 145
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    invoke-interface {p1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->clearAllInputFocus()V

    .line 146
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$slotId:I

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->revertSlotToGlobal(I)La/c;

    move-result-object p1

    .line 147
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$host:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 148
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$actions:Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;->val$slotId:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->onSlotMutated(IZ)V

    .line 149
    return-void
.end method
