.class public final Le/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:I

.field public final g:Le/j;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:D

.field public final m:D

.field public final n:D

.field public final o:I

.field public final p:Ljava/lang/String;

.field public final q:Ljava/util/List;

.field public r:Z

.field public s:D

.field public t:I

.field public u:Ljava/lang/String;

.field public v:I

.field public w:Ljava/lang/String;

.field public x:Ljava/lang/String;

.field public y:Le/a;

.field public z:Le/c;


# direct methods
.method public constructor <init>(Le/b;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Le/b;->a:Ljava/lang/String;

    iput-object v0, p0, Le/d;->a:Ljava/lang/String;

    iget-object v0, p1, Le/b;->b:Ljava/lang/String;

    iput-object v0, p0, Le/d;->b:Ljava/lang/String;

    iget-object v0, p1, Le/b;->e:Ljava/lang/String;

    iput-object v0, p0, Le/d;->c:Ljava/lang/String;

    iget-object v0, p1, Le/b;->c:Ljava/lang/String;

    iput-object v0, p0, Le/d;->d:Ljava/lang/String;

    iget-object v0, p1, Le/b;->f:Ljava/lang/String;

    iput-object v0, p0, Le/d;->e:Ljava/lang/String;

    iget v0, p1, Le/b;->d:I

    iput v0, p0, Le/d;->f:I

    iget-object v0, p1, Le/b;->g:Le/j;

    iput-object v0, p0, Le/d;->g:Le/j;

    iget-object v0, p1, Le/b;->h:Ljava/lang/String;

    iput-object v0, p0, Le/d;->h:Ljava/lang/String;

    iget-object v0, p1, Le/b;->i:Ljava/lang/String;

    iput-object v0, p0, Le/d;->i:Ljava/lang/String;

    iget-object v0, p1, Le/b;->j:Ljava/lang/String;

    iput-object v0, p0, Le/d;->j:Ljava/lang/String;

    iget-object v0, p1, Le/b;->k:Ljava/lang/String;

    iput-object v0, p0, Le/d;->k:Ljava/lang/String;

    iget-wide v0, p1, Le/b;->l:D

    iput-wide v0, p0, Le/d;->l:D

    iget-wide v0, p1, Le/b;->m:D

    iput-wide v0, p0, Le/d;->m:D

    iget-wide v0, p1, Le/b;->n:D

    iput-wide v0, p0, Le/d;->n:D

    iget v0, p1, Le/b;->o:I

    iput v0, p0, Le/d;->o:I

    iget-object v0, p1, Le/b;->p:Ljava/lang/String;

    iput-object v0, p0, Le/d;->p:Ljava/lang/String;

    iget-object v0, p1, Le/b;->q:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_0
    iput-object v0, p0, Le/d;->q:Ljava/util/List;

    iget-boolean v0, p1, Le/b;->r:Z

    iput-boolean v0, p0, Le/d;->r:Z

    iget-wide v0, p1, Le/b;->s:D

    iget-wide v2, p1, Le/b;->l:D

    iget-wide v4, p1, Le/b;->m:D

    cmpg-double v6, v4, v2

    if-gez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    :goto_1
    iput-wide v2, p0, Le/d;->s:D

    iget-object v0, p1, Le/b;->q:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p1, Le/b;->t:I

    iget-object v2, p1, Le/b;->q:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_2
    iput v1, p0, Le/d;->t:I

    iget-object v0, p1, Le/b;->u:Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, v1

    :goto_2
    iput-object v0, p0, Le/d;->u:Ljava/lang/String;

    iget v0, p1, Le/b;->v:I

    iput v0, p0, Le/d;->v:I

    iget-object p1, p1, Le/b;->w:Ljava/lang/String;

    if-eqz p1, :cond_4

    move-object v1, p1

    :cond_4
    iput-object v1, p0, Le/d;->w:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Le/d;->y:Le/a;

    iput-object p1, p0, Le/d;->z:Le/c;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Le/d;->x:Ljava/lang/String;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iget v1, p0, Le/d;->o:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "%."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "f"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v2, p0, Le/d;->s:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Le/d;->p:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    iput-object v0, p0, Le/d;->x:Ljava/lang/String;

    :cond_1
    iget-object p0, p0, Le/d;->x:Ljava/lang/String;

    return-object p0
.end method

.method public final b(ZZ)V
    .locals 1

    iget-boolean v0, p0, Le/d;->r:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Le/d;->r:Z

    if-eqz p2, :cond_1

    iget-object p1, p0, Le/d;->z:Le/c;

    if-eqz p1, :cond_1

    invoke-interface {p1, p0}, Le/c;->b(Le/d;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final c(IZ)V
    .locals 1

    iget v0, p0, Le/d;->v:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    iput p1, p0, Le/d;->v:I

    if-eqz p2, :cond_1

    iget-object p1, p0, Le/d;->z:Le/c;

    if-eqz p1, :cond_1

    invoke-interface {p1, p0}, Le/c;->b(Le/d;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final d(IZ)V
    .locals 2

    iget-object v0, p0, Le/d;->q:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v1, p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    rem-int/2addr v1, p1

    iget p1, p0, Le/d;->t:I

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    iput v1, p0, Le/d;->t:I

    if-eqz p2, :cond_2

    iget-object p1, p0, Le/d;->z:Le/c;

    if-eqz p1, :cond_2

    invoke-interface {p1, p0}, Le/c;->b(Le/d;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final e(DZ)V
    .locals 5

    iget-wide v0, p0, Le/d;->m:D

    iget-wide v2, p0, Le/d;->l:D

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    :goto_0
    iget-wide p1, p0, Le/d;->s:D

    sub-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    const-wide v0, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double p1, p1, v0

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    iput-wide v2, p0, Le/d;->s:D

    const/4 p1, 0x0

    iput-object p1, p0, Le/d;->x:Ljava/lang/String;

    if-eqz p3, :cond_2

    iget-object p1, p0, Le/d;->z:Le/c;

    if-eqz p1, :cond_2

    invoke-interface {p1, p0}, Le/c;->b(Le/d;)V

    :cond_2
    :goto_1
    return-void
.end method
