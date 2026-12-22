.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$3;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->buildSearchBar(Landroid/widget/LinearLayout;Lc/v;I)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$3;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$3;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$3;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    invoke-static {p1, p2}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->-$$Nest$mapplySearchBoxBg(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Z)V

    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$3;->val$host:Lc/v;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lc/v;->u(Z)V

    :cond_0
    return-void
.end method
