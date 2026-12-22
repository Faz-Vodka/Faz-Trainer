.class public final Le/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/LinkedHashMap;

.field public final b:Ljava/util/LinkedHashMap;

.field public c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/util/HashSet;La/d;ZILjava/util/ArrayList;Ljava/util/HashSet;)V
    .locals 10

    move-object/from16 v7, p7

    const/4 v0, 0x3

    if-gt p5, v0, :cond_3

    invoke-virtual {v7, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, p1, p3, p4}, Le/i;->g(Ljava/lang/String;La/d;Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Le/h;

    new-instance v0, Le/h;

    iget-object v1, v9, Le/h;->a:Le/d;

    iget-object v4, v9, Le/h;->d:Ljava/lang/String;

    iget-boolean v2, v9, Le/h;->b:Z

    iget-boolean v3, v9, Le/h;->c:Z

    move v5, p5

    invoke-direct/range {v0 .. v5}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    move-object/from16 v6, p6

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v9, Le/h;->a:Le/d;

    iget v1, v0, Le/d;->f:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-boolean v1, v9, Le/h;->b:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Le/d;->e:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 v5, p5, 0x1

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v7}, Le/i;->a(Ljava/lang/String;Ljava/util/HashSet;La/d;ZILjava/util/ArrayList;Ljava/util/HashSet;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v7, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public final b(Le/d;La/d;Ljava/util/HashSet;)La/e;
    .locals 8

    iget v0, p1, Le/d;->f:I

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xb

    if-ne v0, v4, :cond_0

    new-instance p0, La/e;

    invoke-direct {p0, v3, v2, v1}, La/e;-><init>(ZZLjava/lang/String;)V

    return-object p0

    :cond_0
    if-ne v0, v3, :cond_8

    iget-object v0, p1, Le/d;->e:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    sget-object v5, Le/j;->c:Le/j;

    iget-object v6, p1, Le/d;->g:Le/j;

    if-ne v6, v5, :cond_1

    invoke-virtual {p2, p1}, La/d;->b(Le/d;)La/e;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object v5, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/l;

    if-eqz v0, :cond_7

    iget-object v5, v0, Le/l;->a:Ljava/lang/String;

    invoke-virtual {p3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-object v0, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v5, v2

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le/d;

    iget v7, v6, Le/d;->f:I

    if-ne v7, v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v6, p2, p3}, Le/i;->b(Le/d;La/d;Ljava/util/HashSet;)La/e;

    move-result-object v6

    iget-boolean v7, v6, La/e;->a:Z

    if-eqz v7, :cond_2

    iget-boolean v5, v6, La/e;->b:Z

    if-nez v5, :cond_4

    move p0, v2

    move v5, v3

    goto :goto_1

    :cond_4
    move v5, v3

    goto :goto_0

    :cond_5
    move p0, v3

    :goto_1
    if-eqz v5, :cond_7

    if-eqz p0, :cond_6

    new-instance p0, La/e;

    const-string p1, "Contains experimental features"

    invoke-direct {p0, v3, v3, p1}, La/e;-><init>(ZZLjava/lang/String;)V

    return-object p0

    :cond_6
    new-instance p0, La/e;

    invoke-direct {p0, v3, v2, v1}, La/e;-><init>(ZZLjava/lang/String;)V

    return-object p0

    :cond_7
    invoke-virtual {p2, p1}, La/d;->b(Le/d;)La/e;

    move-result-object p0

    return-object p0

    :cond_8
    invoke-virtual {p2, p1}, La/d;->b(Le/d;)La/e;

    move-result-object p0

    return-object p0
.end method

.method public final c(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "__favourites__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Main > Favourites [Android]"

    return-object p0

    :cond_0
    const-string v0, "__recents__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Main > Recents [Android]"

    return-object p0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x10

    if-ge v2, v4, :cond_4

    iget-object v2, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le/l;

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    iget-object v2, p1, Le/l;->a:Ljava/lang/String;

    const-string v4, "main"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "Main"

    goto :goto_1

    :cond_3
    iget-object v2, p1, Le/l;->b:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Le/l;->c:Ljava/lang/String;

    move v2, v3

    goto :goto_0

    :cond_4
    :goto_2
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v1, p1, :cond_6

    if-lez v1, :cond_5

    const-string p1, " > "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final d(Ljava/util/List;La/d;Z)Ljava/util/List;
    .locals 9

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Le/d;

    if-eqz v4, :cond_1

    const/16 v2, 0xb

    iget v3, v4, Le/d;->f:I

    if-ne v3, v2, :cond_3

    goto :goto_0

    :cond_3
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0, v4, p2, v2}, Le/i;->b(Le/d;La/d;Ljava/util/HashSet;)La/e;

    move-result-object v2

    iget-boolean v5, v2, La/e;->a:Z

    if-nez v5, :cond_4

    if-eqz p3, :cond_1

    :cond_4
    new-instance v3, Le/h;

    iget-object v7, v2, La/e;->c:Ljava/lang/String;

    const/4 v8, 0x0

    iget-boolean v6, v2, La/e;->b:Z

    invoke-direct/range {v3 .. v8}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    return-object v0

    :cond_6
    :goto_1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public final e(Ljava/lang/String;)Le/d;
    .locals 0

    iget-object p0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/d;

    return-object p0
.end method

.method public final f(Ljava/lang/String;)Le/l;
    .locals 0

    iget-object p0, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/l;

    return-object p0
.end method

.method public final g(Ljava/lang/String;La/d;Z)Ljava/util/List;
    .locals 9

    iget-object v0, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le/l;

    if-nez p1, :cond_0

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p1, p1, Le/l;->d:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Le/d;

    iget v2, v4, Le/d;->f:I

    const/16 v3, 0xb

    if-ne v2, v3, :cond_5

    if-nez p3, :cond_4

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    :cond_2
    add-int/lit8 v5, v5, 0x1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_1

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le/d;

    iget v7, v6, Le/d;->f:I

    if-ne v7, v3, :cond_3

    goto :goto_0

    :cond_3
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0, v6, p2, v7}, Le/i;->b(Le/d;La/d;Ljava/util/HashSet;)La/e;

    move-result-object v6

    iget-boolean v6, v6, La/e;->a:Z

    if-eqz v6, :cond_2

    :cond_4
    new-instance v3, Le/h;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, ""

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0, v4, p2, v2}, Le/i;->b(Le/d;La/d;Ljava/util/HashSet;)La/e;

    move-result-object v2

    iget-boolean v5, v2, La/e;->a:Z

    if-nez v5, :cond_6

    if-eqz p3, :cond_1

    :cond_6
    new-instance v3, Le/h;

    iget-object v7, v2, La/e;->c:Ljava/lang/String;

    const/4 v8, 0x0

    iget-boolean v6, v2, La/e;->b:Z

    invoke-direct/range {v3 .. v8}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    return-object v0
.end method

.method public final h(Le/d;)V
    .locals 4

    iget-object v0, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    iget-object v1, p1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/l;

    iget-object v2, p1, Le/d;->a:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v1, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    iput-object p1, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Duplicate feature id: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unknown submenuId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
