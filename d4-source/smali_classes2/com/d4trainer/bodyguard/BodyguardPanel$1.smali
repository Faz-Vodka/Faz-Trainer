.class Lcom/d4trainer/bodyguard/BodyguardPanel$1;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->show(Lc/v;)V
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

    .line 149
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clearAllInputFocus()V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 167
    return-void
.end method

.method public onGlobalConfigApplied(I)V
    .locals 1

    .line 152
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetactiveRefs()Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    if-ne p1, v0, :cond_0

    .line 153
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 155
    :cond_0
    return-void
.end method

.method public onRequestFullRebuild()V
    .locals 2

    .line 159
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetactiveRefs()Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    if-ne v0, v1, :cond_0

    .line 160
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->show(Lc/v;)V

    .line 162
    :cond_0
    return-void
.end method

.method public registerInput(Landroid/widget/EditText;)V
    .locals 1

    .line 171
    if-eqz p1, :cond_0

    .line 172
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$1;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->allInputs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    :cond_0
    return-void
.end method
