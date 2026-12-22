.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->buildPaginationBar(Landroid/widget/LinearLayout;Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget p1, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->currentPage:I

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget v0, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->currentPage:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->currentPage:I

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$10;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    invoke-static {p1, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->-$$Nest$mbindCurrentPage(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Z)V

    :cond_0
    return-void
.end method
