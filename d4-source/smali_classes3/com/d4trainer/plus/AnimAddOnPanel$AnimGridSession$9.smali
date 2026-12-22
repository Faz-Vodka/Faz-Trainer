.class Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->createCardSlot()Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

.field final synthetic val$slot:Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;->val$slot:Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;->val$slot:Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->mounted:Z

    if-nez v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    const-string v0, "Add-on animation not mounted in game (check dlclist.xml / mods)"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    iget-object v1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->animDict:Ljava/lang/String;

    iget-object v2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->animName:Ljava/lang/String;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->displayName:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->playAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
