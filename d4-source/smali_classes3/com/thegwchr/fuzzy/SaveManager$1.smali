.class Lcom/thegwchr/fuzzy/SaveManager$1;
.super Ljava/lang/Object;
.source "SaveManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManager;->scanSavesInDir(Ljava/io/File;Z)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;",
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
.method public compare(Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;)I
    .locals 2

    iget-wide v0, p2, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->lastModified:J

    iget-wide p1, p1, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->lastModified:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    check-cast p2, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/SaveManager$1;->compare(Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;)I

    move-result p1

    return p1
.end method
