.class Lcom/d4trainer/plus/SavedPositionPanel$12;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/SavedPositionPanel;->showDeleteConfirmDialog(Lc/v;ILcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$index:I

.field final synthetic val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iput p3, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->i()V

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object p1, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    iget v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$index:I

    invoke-static {p1, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smdeleteSavedPosition(Lc/v;I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->c:Lf/a;

    invoke-static {p1}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smloadScenes(Lf/a;)Ljava/util/ArrayList;

    move-result-object p1

    iget v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$index:I

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$index:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v0, v0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v1, v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$index:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v0, v0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v1, v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$index:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smsaveScenes(Lf/a;Ljava/util/ArrayList;)V

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "ext_spn_scenes"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$12;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/SavedPositionPanel;->show(Lc/v;)V

    :cond_1
    :goto_0
    return-void
.end method
