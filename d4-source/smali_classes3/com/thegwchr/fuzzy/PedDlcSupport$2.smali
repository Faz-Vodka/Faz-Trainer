.class Lcom/thegwchr/fuzzy/PedDlcSupport$2;
.super Ljava/lang/Object;
.source "PedDlcSupport.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/PedDlcSupport;->sortTreeRecursive(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;",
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
.method public compare(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;)I
    .locals 0

    iget-object p1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/PedDlcSupport;->-$$Nest$smasciiCaseInsensitiveCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    check-cast p2, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/PedDlcSupport$2;->compare(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;)I

    move-result p1

    return p1
.end method
