.class public final Le/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:I

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Le/j;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:D

.field public m:D

.field public n:D

.field public o:I

.field public p:Ljava/lang/String;

.field public q:Ljava/util/List;

.field public r:Z

.field public s:D

.field public t:I

.field public u:Ljava/lang/String;

.field public v:I

.field public w:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Le/b;->e:Ljava/lang/String;

    iput-object v0, p0, Le/b;->f:Ljava/lang/String;

    sget-object v1, Le/j;->a:Le/j;

    iput-object v1, p0, Le/b;->g:Le/j;

    iput-object v0, p0, Le/b;->h:Ljava/lang/String;

    iput-object v0, p0, Le/b;->i:Ljava/lang/String;

    const-string v1, "Requires offline Story mode native bridge (Class B)"

    iput-object v1, p0, Le/b;->j:Ljava/lang/String;

    const-string v1, "Are you sure you want to proceed?"

    iput-object v1, p0, Le/b;->k:Ljava/lang/String;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Le/b;->l:D

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    iput-wide v1, p0, Le/b;->m:D

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    iput-wide v1, p0, Le/b;->n:D

    const/4 v1, 0x0

    iput v1, p0, Le/b;->o:I

    iput-object v0, p0, Le/b;->p:Ljava/lang/String;

    const v0, -0xa4eb38

    iput v0, p0, Le/b;->v:I

    iput-object p1, p0, Le/b;->a:Ljava/lang/String;

    iput-object p2, p0, Le/b;->c:Ljava/lang/String;

    iput-object p3, p0, Le/b;->b:Ljava/lang/String;

    iput p4, p0, Le/b;->d:I

    return-void
.end method


# virtual methods
.method public final a(Le/j;)V
    .locals 1

    iput-object p1, p0, Le/b;->g:Le/j;

    sget-object v0, Le/j;->b:Le/j;

    if-ne p1, v0, :cond_0

    const-string p1, "Requires arm64 native bridge verified on offline Story mode"

    iput-object p1, p0, Le/b;->j:Ljava/lang/String;

    return-void

    :cond_0
    sget-object v0, Le/j;->c:Le/j;

    if-ne p1, v0, :cond_1

    const-string p1, "Unavailable by policy (single-player offline only)"

    iput-object p1, p0, Le/b;->j:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public final varargs b(I[Ljava/lang/String;)V
    .locals 0

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Le/b;->q:Ljava/util/List;

    iput p1, p0, Le/b;->t:I

    return-void
.end method

.method public final c(DDDID)V
    .locals 0

    iput-wide p1, p0, Le/b;->l:D

    iput-wide p3, p0, Le/b;->m:D

    iput-wide p5, p0, Le/b;->n:D

    iput p7, p0, Le/b;->o:I

    iput-wide p8, p0, Le/b;->s:D

    return-void
.end method
