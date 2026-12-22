.class final Lcom/d4trainer/plus/PedCatalog$CatDef;
.super Ljava/lang/Object;
.source "PedCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/PedCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CatDef"
.end annotation


# instance fields
.field final baseCount:I

.field final baseCsv:Ljava/lang/String;

.field final desc:Ljava/lang/String;

.field final extra173Count:I

.field final extra173Csv:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final linkId:Ljava/lang/String;

.field final mixedGender:Z

.field final subId:Ljava/lang/String;

.field final tags:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->key:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ped_cat_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_pedcat_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->desc:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->tags:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->mixedGender:Z

    iput p6, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->baseCount:I

    iput p7, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->extra173Count:I

    iput-object p8, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->baseCsv:Ljava/lang/String;

    iput-object p9, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->extra173Csv:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method count(Z)I
    .locals 1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->baseCount:I

    iget v0, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->extra173Count:I

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/d4trainer/plus/PedCatalog$CatDef;->baseCount:I

    :goto_0
    return p1
.end method
