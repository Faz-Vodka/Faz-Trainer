.class Lcom/d4trainer/plus/SavedPositionPanel$2;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/SavedPositionPanel;->buildContent(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

.field final synthetic val$scene:Z


# direct methods
.method constructor <init>(Lc/v;ZLcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$host:Lc/v;

    iput-boolean p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$scene:Z

    iput-object p3, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-boolean p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$scene:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smrestore(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$2;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smteleportToSaved(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    :goto_0
    return-void
.end method
