.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$1;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$1;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$1;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-boolean v0, v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$1;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->applyFilterAndBind(Z)V

    return-void
.end method
