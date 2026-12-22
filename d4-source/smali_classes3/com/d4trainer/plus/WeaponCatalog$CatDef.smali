.class final Lcom/d4trainer/plus/WeaponCatalog$CatDef;
.super Ljava/lang/Object;
.source "WeaponCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CatDef"
.end annotation


# instance fields
.field final baseEntries:[Ljava/lang/String;

.field final desc:Ljava/lang/String;

.field final extra173Entries:[Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final linkId:Ljava/lang/String;

.field final subId:Ljava/lang/String;

.field final tags:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->key:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wpn_cat_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_wpncat_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->linkId:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->desc:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->tags:Ljava/lang/String;

    iput-object p5, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->baseEntries:[Ljava/lang/String;

    iput-object p6, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->extra173Entries:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method count(Z)I
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->baseEntries:[Ljava/lang/String;

    array-length v0, v0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->extra173Entries:[Ljava/lang/String;

    array-length p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/2addr v0, p1

    return v0
.end method
