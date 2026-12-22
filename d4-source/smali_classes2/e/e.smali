.class public final synthetic Le/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    check-cast p1, Le/g;

    check-cast p2, Le/g;

    iget p0, p2, Le/g;->e:I

    iget v0, p1, Le/g;->e:I

    if-eq p0, v0, :cond_0

    invoke-static {p0, v0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget-object p0, p1, Le/g;->a:Le/d;

    iget-object p0, p0, Le/d;->b:Ljava/lang/String;

    iget-object p1, p2, Le/g;->a:Le/d;

    iget-object p1, p1, Le/d;->b:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
