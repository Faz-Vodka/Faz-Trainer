.class Lcom/d4trainer/plus/WeaponAddOnPanel$7;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:[Ljava/lang/String;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$7;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$7;->val$entry:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$7;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$7;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$7;->val$entry:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$7;->val$entry:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/WeaponCatalog;->giveWeaponChecked(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
