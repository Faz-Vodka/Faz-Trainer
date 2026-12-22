.class final Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;
.super Ljava/lang/Object;
.source "WeaponCatalog.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WeaponClick"
.end annotation


# instance fields
.field private final displayName:Ljava/lang/String;

.field private final host:Lc/v;

.field private final weaponCode:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;->host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;->weaponCode:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;->displayName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;->host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;->weaponCode:Ljava/lang/String;

    iget-object v2, p0, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;->displayName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/WeaponCatalog;->giveWeaponChecked(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
