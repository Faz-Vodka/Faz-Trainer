.class public final synthetic Lc/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Lb/a;)V
    .locals 0

    .line 1
    const/4 p2, 0x5

    iput p2, p0, Lc/k;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/k;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p2, p0, Lc/k;->a:I

    iput-object p1, p0, Lc/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Lc/k;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p0, p0, Lc/k;->b:Ljava/lang/Object;

    check-cast p0, Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/d4trainer/core/D4TBootstrap;->b:Z

    return-void

    :pswitch_0
    iget-object p0, p0, Lc/k;->b:Ljava/lang/Object;

    check-cast p0, Lc/u;

    iget-object p0, p0, Lc/u;->c:Lc/v;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lc/v;->u(Z)V

    return-void

    :pswitch_1
    iget-object p0, p0, Lc/k;->b:Ljava/lang/Object;

    check-cast p0, Lc/C;

    invoke-virtual {p0}, Lc/C;->c()V

    invoke-virtual {p0}, Lc/C;->b()V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->collapseInlineSearch(Lc/C;)V

    return-void

    :pswitch_2
    iget-object p0, p0, Lc/k;->b:Ljava/lang/Object;

    check-cast p0, Lc/v;

    iget-boolean p1, p0, Lc/v;->v:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lc/v;->n:Lc/C;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lc/C;->b()V

    :cond_1
    iget-object p1, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    const-string p1, "tap_outside_close"

    const/4 v0, 0x0

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v1, p1, v0}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lc/v;->g()V

    :cond_3
    :goto_0
    return-void

    :pswitch_3
    iget-object p0, p0, Lc/k;->b:Ljava/lang/Object;

    check-cast p0, Lc/j;

    invoke-virtual {p0}, Lc/j;->run()V

    return-void

    :pswitch_4
    iget-object p0, p0, Lc/k;->b:Ljava/lang/Object;

    check-cast p0, Lc/q;

    invoke-virtual {p0}, Lc/q;->run()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
