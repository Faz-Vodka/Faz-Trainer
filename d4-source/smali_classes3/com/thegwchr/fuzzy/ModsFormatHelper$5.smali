.class Lcom/thegwchr/fuzzy/ModsFormatHelper$5;
.super Ljava/lang/Object;
.source "ModsFormatHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsFormatHelper;->selectOivEntriesToInstall(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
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
.method public compare(Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;)I
    .locals 2

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->-$$Nest$smleafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->-$$Nest$smleafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->-$$Nest$smextractPartNumber(Ljava/lang/String;)I

    move-result v0

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->-$$Nest$smextractPartNumber(Ljava/lang/String;)I

    move-result v1

    if-ltz v0, :cond_0

    if-ltz v1, :cond_0

    if-eq v0, v1, :cond_0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    :cond_0
    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->-$$Nest$smnaturalCompareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    check-cast p2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper$5;->compare(Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;)I

    move-result p1

    return p1
.end method
