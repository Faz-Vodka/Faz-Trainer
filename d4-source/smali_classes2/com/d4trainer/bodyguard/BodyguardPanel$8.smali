.class Lcom/d4trainer/bodyguard/BodyguardPanel$8;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->buildSpawnControlCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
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

    .line 481
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$8;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 484
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$8;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 485
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$8;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 486
    const/4 p1, -0x1

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfputselectedSlotId(I)V

    .line 487
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$8;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->dismissAll()La/c;

    move-result-object p1

    .line 488
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$8;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 489
    return-void
.end method
