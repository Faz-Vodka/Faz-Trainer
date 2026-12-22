.class Lcom/d4trainer/plus/SavedPositionPanel$6;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/SavedPositionPanel;->showNameInputDialog(Lc/v;FFFFLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$heading:F

.field final synthetic val$host:Lc/v;

.field final synthetic val$nameInput:Landroid/widget/EditText;

.field final synthetic val$sceneData:Ljava/lang/String;

.field final synthetic val$x:F

.field final synthetic val$y:F

.field final synthetic val$z:F


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lc/v;Ljava/lang/String;FFFF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$nameInput:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iput-object p3, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$sceneData:Ljava/lang/String;

    iput p4, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$x:F

    iput p5, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$y:F

    iput p6, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$z:F

    iput p7, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$heading:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$sceneData:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, "Enter a position name"

    goto :goto_1

    :cond_1
    const-string v1, "Enter a name"

    :goto_1
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$sceneData:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smloadScenes(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v3, 0x32

    if-lt v1, v3, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    const-string v1, "Limit reached"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_3
    new-instance v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v3, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$sceneData:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-object v1, v1, Lc/v;->c:Lf/a;

    invoke-static {v1, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smsaveScenes(Lf/a;Ljava/util/ArrayList;)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    new-instance v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget v3, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$x:F

    iget v4, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$y:F

    iget v5, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$z:F

    iget v6, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$heading:F

    invoke-direct/range {v1 .. v6}, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;-><init>(Ljava/lang/String;FFFF)V

    invoke-static {v0, v1}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smaddSavedPosition(Lf/a;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    :goto_2
    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$nameInput:Landroid/widget/EditText;

    invoke-static {v0, v1}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->i()V

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    const-string v1, "Saved"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$6;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->show(Lc/v;)V

    :cond_5
    return-void
.end method
