.class public final synthetic Lc/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lc/L;

.field public final synthetic c:Lc/u;


# direct methods
.method public synthetic constructor <init>(Lc/L;Lc/u;I)V
    .locals 0

    iput p3, p0, Lc/I;->a:I

    iput-object p1, p0, Lc/I;->b:Lc/L;

    iput-object p2, p0, Lc/I;->c:Lc/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Lc/I;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, Lc/I;->b:Lc/L;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lc/I;->c:Lc/u;

    iget-object v0, p0, Lc/u;->c:Lc/v;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc/v;->u(Z)V

    iget p1, p1, Lc/L;->l:I

    invoke-virtual {v0}, Lc/v;->i()V

    const/4 v1, 0x1

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    check-cast p0, Le/d;

    invoke-virtual {p0, p1, v1}, Le/d;->c(IZ)V

    iget-object p0, p0, Le/d;->a:Ljava/lang/String;

    iget-object p1, v0, Lc/v;->c:Lf/a;

    invoke-virtual {p1, p0}, Lf/a;->l(Ljava/lang/String;)V

    iget-object p0, v0, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void

    :pswitch_0
    iget-object p1, p0, Lc/I;->b:Lc/L;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lc/I;->c:Lc/u;

    iget-object v0, p0, Lc/u;->c:Lc/v;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc/v;->u(Z)V

    invoke-virtual {v0}, Lc/v;->i()V

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    check-cast p0, Le/d;

    const/4 v1, 0x1

    iget p1, p1, Lc/L;->b:I

    invoke-virtual {p0, p1, v1}, Le/d;->c(IZ)V

    iget-object p0, v0, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
