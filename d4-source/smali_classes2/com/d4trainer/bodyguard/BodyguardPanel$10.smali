.class Lcom/d4trainer/bodyguard/BodyguardPanel$10;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$qcmd:I

.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 563
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$qcmd:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 566
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 567
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 568
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$qcmd:I

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->sendQuickCommand(I)La/c;

    move-result-object p1

    .line 569
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$10;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 570
    return-void
.end method
