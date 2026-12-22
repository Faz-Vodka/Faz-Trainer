.class Lcom/d4trainer/bodyguard/BodyguardPanel$14;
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

    .line 1049
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1052
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 1053
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 1054
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetselectedSlotId()I

    move-result p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

    iget v0, v0, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    if-ne p1, v0, :cond_0

    .line 1055
    const/4 p1, -0x1

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfputselectedSlotId(I)V

    .line 1057
    :cond_0
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$entry:Lcom/d4trainer/bodyguard/BodyguardEntry;

    iget v0, v0, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->dismiss(I)La/c;

    move-result-object p1

    .line 1058
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$14;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 1059
    return-void
.end method
