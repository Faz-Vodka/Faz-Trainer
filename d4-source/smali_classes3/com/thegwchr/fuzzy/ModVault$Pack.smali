.class final Lcom/thegwchr/fuzzy/ModVault$Pack;
.super Ljava/lang/Object;
.source "ModVault.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/ModVault;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pack"
.end annotation


# instance fields
.field final dir:Ljava/io/File;

.field final disabled:Ljava/io/File;

.field files:Ljava/io/File;

.field final meta:Ljava/util/Properties;

.field final paths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field problem:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/util/Properties;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "files"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "mods"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->files:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "disabled"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->disabled:Ljava/io/File;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    return-void
.end method


# virtual methods
.method enabled()Z
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->disabled:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method name()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
