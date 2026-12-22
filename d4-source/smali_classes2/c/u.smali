.class public final Lc/u;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lc/v;


# direct methods
.method public synthetic constructor <init>(Lc/v;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lc/u;->a:I

    iput-object p1, p0, Lc/u;->c:Lc/v;

    iput-object p2, p0, Lc/u;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 10

    iget v0, p0, Lc/u;->a:I

    const/4 v1, 0x4
    if-ne v0, v1, :regular_input
    iget-object v0, p0, Lc/u;->c:Lc/v;
    iget-object v1, p0, Lc/u;->b:Ljava/lang/Object;
    check-cast v1, Le/d;
    invoke-virtual {v0}, Lc/v;->i()V
    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/WardrobeInput;->applyWardrobeNumber(Lc/v;Le/d;Ljava/lang/String;)V
    return-void

    :regular_input
    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lc/u;->c:Lc/v;

    invoke-virtual {v0}, Lc/v;->i()V

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    move-object v2, p0

    check-cast v2, Le/d;

    iget-object p0, v2, Le/d;->g:Le/j;

    sget-object v1, Le/j;->b:Le/j;

    const-string v8, ""

    iget-object v9, v0, Lc/v;->c:Lf/a;

    if-ne p0, v1, :cond_3

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v7

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v1, v0, Lc/v;->d:La/d;

    const/4 v3, 0x4

    move-object v6, p1

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p0

    iget-boolean p1, p0, La/c;->a:Z

    if-eqz p1, :cond_2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v6, :cond_0

    move-object p1, v6

    goto :goto_0

    :cond_0
    move-object p1, v8

    :goto_0
    iget-object v1, v2, Le/d;->u:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iput-object p1, v2, Le/d;->u:Ljava/lang/String;

    :goto_1
    iget-object p1, v2, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v9, p1}, Lf/a;->l(Ljava/lang/String;)V

    :cond_2
    iget-object p0, p0, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_4

    :cond_3
    move-object v6, p1

    if-eqz v6, :cond_4

    move-object p1, v6

    goto :goto_2

    :cond_4
    move-object p1, v8

    :goto_2
    iget-object p0, v2, Le/d;->u:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_3

    :cond_5
    iput-object p1, v2, Le/d;->u:Ljava/lang/String;

    iget-object p0, v2, Le/d;->z:Le/c;

    if-eqz p0, :cond_6

    invoke-interface {p0, v2}, Le/c;->b(Le/d;)V

    :cond_6
    :goto_3
    iget-object p0, v2, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v9, p0}, Lf/a;->l(Ljava/lang/String;)V

    :goto_4
    iget-object p0, v0, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_7
    return-void

    :pswitch_0
    move-object v6, p1

    iget-object p1, p0, Lc/u;->b:Ljava/lang/Object;

    check-cast p1, Le/d;

    iget-object v0, p0, Lc/u;->c:Lc/v;

    invoke-virtual {v0}, Lc/v;->i()V

    :try_start_0
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    iget-wide v3, p1, Le/d;->l:D

    iget-wide v5, p1, Le/d;->m:D

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    move-object v4, p0

    check-cast v4, Le/d;

    iget-object p0, v4, Le/d;->g:Le/j;

    sget-object v3, Le/j;->b:Le/j;

    if-ne p0, v3, :cond_9

    iget-object v3, v0, Lc/v;->d:La/d;

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v6, v5

    double-to-float v7, v1

    const-string v8, ""

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v9

    const/4 v5, 0x2

    invoke-virtual/range {v3 .. v9}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p0

    iget-boolean v3, p0, La/c;->a:Z

    if-eqz v3, :cond_8

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3}, Le/d;->e(DZ)V

    iget-object v1, v0, Lc/v;->c:Lf/a;

    iget-object p1, p1, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lf/a;->l(Ljava/lang/String;)V

    :cond_8
    iget-object p0, p0, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_5

    :cond_9
    const/4 p0, 0x1

    invoke-virtual {v4, v1, v2, p0}, Le/d;->e(DZ)V

    iget-object p0, v0, Lc/v;->c:Lf/a;

    iget-object p1, p1, Le/d;->a:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lf/a;->l(Ljava/lang/String;)V

    :goto_5
    iget-object p0, v0, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    const-string p0, "Invalid number"

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_a
    :goto_6
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
