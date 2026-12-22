.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;->this$1:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanComplete(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;->this$1:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;->this$1:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->h:Ljava/lang/String;

    const-string v1, "wpn_addons"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;->this$1:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;->this$1:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;

    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    const-string v1, "Add-on weapons found"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method
