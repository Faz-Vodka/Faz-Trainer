.class Lcom/d4trainer/plus/SavedPositionPanel$9;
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
.field final synthetic val$doConfirm:Ljava/lang/Runnable;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$9;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$9;->val$doConfirm:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$9;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$9;->val$doConfirm:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
