.class Lcom/d4trainer/bodyguard/BodyguardPanel$13;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->buildResetCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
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

    .line 754
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 757
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 758
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 759
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->resetToDefaults()La/c;

    move-result-object p1

    .line 760
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-boolean v1, p1, La/c;->a:Z

    if-eqz v1, :cond_0

    const-string p1, "Bodyguard settings reset to defaults"

    goto :goto_0

    :cond_0
    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 761
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->show(Lc/v;)V

    .line 762
    return-void
.end method
