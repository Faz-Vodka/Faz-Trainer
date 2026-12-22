.class Lcom/d4trainer/bodyguard/BodyguardPanel$15;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1064
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1067
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 1068
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 1069
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetselectedSlotId()I

    move-result p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

    iget v0, v0, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

    iget p1, p1, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    :goto_0
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfputselectedSlotId(I)V

    .line 1070
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$15;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    .line 1071
    return-void
.end method
