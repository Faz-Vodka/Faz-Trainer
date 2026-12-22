.class public final synthetic Lc/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lc/c;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lc/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/b;->a:Lc/c;

    iput p2, p0, Lc/b;->b:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lc/b;->a:Lc/c;

    iget-object p1, p1, Lc/c;->d:Lc/u;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget p0, p0, Lc/b;->b:I

    iget-object p1, p1, Lc/u;->c:Lc/v;

    if-eqz p0, :cond_7

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-eq p0, v1, :cond_5

    const/4 v2, 0x2

    if-eq p0, v2, :cond_4

    const/4 v2, 0x3

    if-eq p0, v2, :cond_3

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p1, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    if-eqz p0, :cond_6

    iget-object p0, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Lc/v;->c(ILe/h;)V

    return-void

    :cond_2
    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p0, p1, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_6

    invoke-virtual {p0, v1}, Lc/o;->n(I)V

    return-void

    :cond_3
    iget-object p0, p1, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    if-eqz p0, :cond_6

    iget-object p0, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lc/v;->c(ILe/h;)V

    return-void

    :cond_4
    iget-object p0, p1, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    if-eqz p0, :cond_6

    iget-object p0, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    invoke-static {p1, p0}, Lc/v;->a(Lc/v;Le/h;)V

    return-void

    :cond_5
    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p0, p1, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_6

    invoke-virtual {p0, v0}, Lc/o;->n(I)V

    :cond_6
    :goto_0
    return-void

    :cond_7
    invoke-virtual {p1}, Lc/v;->o()V

    invoke-static {p1}, Lc/v;->b(Lc/v;)V

    return-void
.end method
