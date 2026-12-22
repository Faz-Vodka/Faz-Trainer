.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->buildRecycledGrid(Landroid/widget/LinearLayout;Lc/v;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

.field final synthetic val$host:Lc/v;

.field final synthetic val$slot:Lcom/d4trainer/plus/WeaponAddOnPanel$CardSlot;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Lcom/d4trainer/plus/WeaponAddOnPanel$CardSlot;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->val$slot:Lcom/d4trainer/plus/WeaponAddOnPanel$CardSlot;

    iput-object p3, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->val$slot:Lcom/d4trainer/plus/WeaponAddOnPanel$CardSlot;

    iget-object p1, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->o()V

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->val$host:Lc/v;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->-$$Nest$mdismissSearchFocus(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$9;->val$host:Lc/v;

    iget-object v1, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->weaponCode:Ljava/lang/String;

    iget-object p1, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->displayName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/WeaponCatalog;->giveWeaponChecked(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
