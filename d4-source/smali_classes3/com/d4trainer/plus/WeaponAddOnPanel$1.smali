.class Lcom/d4trainer/plus/WeaponAddOnPanel$1;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel;->show(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$1;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanComplete(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$1;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$1;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "wpn_addons"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$1;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_0
    return-void
.end method
