.class public final synthetic Lc/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lc/y;->a:I

    iput-object p1, p0, Lc/y;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 0

    iget p1, p0, Lc/y;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p0, p0, Lc/y;->b:Ljava/lang/Object;

    check-cast p0, Lc/u;

    iget-object p0, p0, Lc/u;->c:Lc/v;

    invoke-virtual {p0, p2}, Lc/v;->u(Z)V

    return-void

    :pswitch_0
    iget-object p0, p0, Lc/y;->b:Ljava/lang/Object;

    check-cast p0, Lc/C;

    iget-object p0, p0, Lc/C;->k:Lc/t;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Lc/t;->a(Z)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
