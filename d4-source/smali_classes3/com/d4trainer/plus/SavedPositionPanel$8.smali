.class Lcom/d4trainer/plus/SavedPositionPanel$8;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/SavedPositionPanel;->showNameInputDialog(Lc/v;FFFFLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$nameInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$8;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$8;->val$nameInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$8;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$8;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$8;->val$nameInput:Landroid/widget/EditText;

    invoke-static {p1, v0}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$8;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->i()V

    return-void
.end method
