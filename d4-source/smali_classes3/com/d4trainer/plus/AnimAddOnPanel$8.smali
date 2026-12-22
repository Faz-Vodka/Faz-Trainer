.class Lcom/d4trainer/plus/AnimAddOnPanel$8;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lc/v;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$host:Lc/v;

    iput p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->c:Lf/a;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object p1

    iget v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$idx:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$idx:I

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$idx:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->save(Lf/a;Ljava/util/List;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$8;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V

    :cond_0
    return-void
.end method
