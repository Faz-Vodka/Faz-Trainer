.class public final synthetic Lc/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lc/L;

.field public final synthetic b:I

.field public final synthetic c:D

.field public final synthetic d:Lc/u;


# direct methods
.method public synthetic constructor <init>(Lc/L;IDLc/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/H;->a:Lc/L;

    iput p2, p0, Lc/H;->b:I

    iput-wide p3, p0, Lc/H;->c:D

    iput-object p5, p0, Lc/H;->d:Lc/u;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lc/H;->a:Lc/L;

    iget v0, p1, Lc/L;->l:I

    iget v1, p0, Lc/H;->b:I

    iget-wide v2, p0, Lc/H;->c:D

    invoke-static {v0, v1, v2, v3}, La/i;->L(IID)I

    move-result v0

    iput v0, p1, Lc/L;->l:I

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/L;->m:Z

    invoke-virtual {p1}, Lc/L;->c()V

    invoke-virtual {p1}, Lc/L;->b()V

    invoke-virtual {p1}, Lc/L;->d()V

    const/4 v1, 0x0

    iput-boolean v1, p1, Lc/L;->m:Z

    iget p1, p1, Lc/L;->l:I

    iget-object p0, p0, Lc/H;->d:Lc/u;

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    check-cast p0, Le/d;

    invoke-virtual {p0, p1, v0}, Le/d;->c(IZ)V

    return-void
.end method
