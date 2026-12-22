.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

.field final synthetic val$listBox:Landroid/widget/LinearLayout;

.field final synthetic val$nameInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 709
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$nameInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$listBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 712
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 713
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$sfputrenamingProfileId(Ljava/lang/String;)V

    .line 714
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 715
    :goto_0
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->saveNew(Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardConfig;)Lcom/d4trainer/bodyguard/BodyguardProfile;

    move-result-object p1

    .line 716
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 717
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 718
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$host:Lc/v;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Saved profile: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 719
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$host:Lc/v;

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v2, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v3, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v4, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$listBox:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->val$nameInput:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object v7, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$smpopulateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 720
    return-void
.end method
