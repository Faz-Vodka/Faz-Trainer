.class Lcom/d4trainer/bodyguard/BodyguardPanel$16;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->renderInspector(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1091
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clearAllInputFocus()V
    .locals 1

    .line 1111
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 1112
    return-void
.end method

.method public onSlotDismissed(I)V
    .locals 1

    .line 1101
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetselectedSlotId()I

    move-result v0

    if-ne v0, p1, :cond_0

    .line 1102
    const/4 p1, -0x1

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfputselectedSlotId(I)V

    .line 1104
    :cond_0
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetactiveRefs()Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    if-ne p1, v0, :cond_1

    .line 1105
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    .line 1107
    :cond_1
    return-void
.end method

.method public onSlotMutated(IZ)V
    .locals 1

    .line 1094
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetactiveRefs()Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    if-ne p1, v0, :cond_0

    .line 1095
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1, p2}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    .line 1097
    :cond_0
    return-void
.end method

.method public registerInput(Landroid/widget/EditText;)V
    .locals 1

    .line 1116
    if-eqz p1, :cond_0

    .line 1117
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$16;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorInputs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1119
    :cond_0
    return-void
.end method
