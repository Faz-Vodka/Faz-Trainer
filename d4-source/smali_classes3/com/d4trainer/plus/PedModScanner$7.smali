.class Lcom/d4trainer/plus/PedModScanner$7;
.super Ljava/lang/Object;
.source "PedModScanner.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/PedModScanner;->scanAllPedDlcPacks(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/d4trainer/plus/PedModScanner$PedModPack;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/d4trainer/plus/PedModScanner$PedModPack;Lcom/d4trainer/plus/PedModScanner$PedModPack;)I
    .locals 0

    iget-object p1, p1, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    iget-object p2, p2, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/d4trainer/plus/PedModScanner$PedModPack;

    check-cast p2, Lcom/d4trainer/plus/PedModScanner$PedModPack;

    invoke-virtual {p0, p1, p2}, Lcom/d4trainer/plus/PedModScanner$7;->compare(Lcom/d4trainer/plus/PedModScanner$PedModPack;Lcom/d4trainer/plus/PedModScanner$PedModPack;)I

    move-result p1

    return p1
.end method
