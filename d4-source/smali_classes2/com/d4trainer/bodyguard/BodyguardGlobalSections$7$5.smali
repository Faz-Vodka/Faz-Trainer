.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

.field final synthetic val$lblInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;Landroid/widget/EditText;)V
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

    .line 583
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->val$lblInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 586
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 587
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->val$lblInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->val$lblInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 588
    :goto_0
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelText(Ljava/lang/String;)V

    .line 589
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelEnabled(Z)V

    .line 590
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 591
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 592
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onGlobalConfigApplied(I)V

    .line 593
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getLabelText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Overhead label set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    .line 594
    return-void
.end method
