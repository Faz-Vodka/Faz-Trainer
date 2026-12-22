.class public final synthetic Lc/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Landroid/widget/EditText;

.field public final synthetic d:Lc/u;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/EditText;Lc/u;I)V
    .locals 0

    iput p4, p0, Lc/i;->a:I

    iput-object p1, p0, Lc/i;->b:Landroid/content/Context;

    iput-object p2, p0, Lc/i;->c:Landroid/widget/EditText;

    iput-object p3, p0, Lc/i;->d:Lc/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget p1, p0, Lc/i;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, Lc/i;->c:Landroid/widget/EditText;

    iget-object v0, p0, Lc/i;->b:Landroid/content/Context;

    invoke-static {v0, p1}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lc/i;->d:Lc/u;

    invoke-virtual {p0, p1}, Lc/u;->a(Ljava/lang/String;)V

    return-void

    :pswitch_0
    iget-object p1, p0, Lc/i;->c:Landroid/widget/EditText;

    iget-object v0, p0, Lc/i;->b:Landroid/content/Context;

    invoke-static {v0, p1}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    iget-object p0, p0, Lc/i;->d:Lc/u;

    iget p1, p0, Lc/u;->a:I

    packed-switch p1, :pswitch_data_1

    iget-object p0, p0, Lc/u;->c:Lc/v;

    invoke-virtual {p0}, Lc/v;->i()V

    goto :goto_0

    :pswitch_1
    iget-object p0, p0, Lc/u;->c:Lc/v;

    invoke-virtual {p0}, Lc/v;->i()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch
.end method
