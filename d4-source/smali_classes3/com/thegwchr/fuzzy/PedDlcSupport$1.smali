.class Lcom/thegwchr/fuzzy/PedDlcSupport$1;
.super Ljava/lang/Object;
.source "PedDlcSupport.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/PedDlcSupport;->sortArchiveEntriesShallowFirst(Ljava/util/List;)V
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
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->-$$Nest$smcountSlashes(Ljava/lang/String;)I

    move-result p1

    if-eqz p2, :cond_1

    iget-object v0, p2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    :cond_1
    invoke-static {v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->-$$Nest$smcountSlashes(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    check-cast p2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/PedDlcSupport$1;->compare(Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;)I

    move-result p1

    return p1
.end method
