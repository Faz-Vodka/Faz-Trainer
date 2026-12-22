.class Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel$11;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

.field final synthetic val$customInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$11;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 687
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->val$customInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 690
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 691
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->val$customInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->val$customInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 692
    :goto_0
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 693
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    .line 697
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    .line 693
    if-eqz v0, :cond_1

    .line 694
    iget-object p1, v1, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    const-string v0, "Enter ped model name or hex/int hash"

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    .line 695
    return-void

    .line 697
    :cond_1
    iget-object v0, v1, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCustomModel(Ljava/lang/String;Z)V

    .line 698
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->saveConfig()V

    .line 699
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 700
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastPresetSelectionKey:Ljava/lang/String;

    .line 701
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 702
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 703
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Custom model selected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 704
    return-void
.end method
