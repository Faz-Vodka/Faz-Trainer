.class Lcom/d4trainer/plus/WeaponCatalog$2;
.super Ljava/lang/Object;
.source "WeaponCatalog.java"

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponCatalog;->registerMenus(Lc/v;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponCatalog$2;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 2

    const-string v0, ""

    if-eqz p1, :cond_0

    iget-object v1, p1, Le/d;->u:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Le/d;->u:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_1

    iput-object v0, p1, Le/d;->u:Ljava/lang/String;

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponCatalog$2;->val$host:Lc/v;

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->formatDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/WeaponCatalog;->giveWeaponChecked(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
