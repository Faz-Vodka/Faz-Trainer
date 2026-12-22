.class public final synthetic Lc/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lc/C;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lc/C;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lc/x;->a:I

    iput-object p1, p0, Lc/x;->b:Lc/C;

    iput-object p2, p0, Lc/x;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Lc/x;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, Lc/x;->b:Lc/C;

    iget-object v0, p1, Lc/C;->k:Lc/t;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lc/t;->a(Z)V

    :cond_0
    iget-object p1, p1, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object p0, p0, Lc/x;->c:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void

    :pswitch_0
    iget-object p1, p0, Lc/x;->b:Lc/C;

    iget-object v0, p1, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lc/C;->c()V

    invoke-virtual {p1}, Lc/C;->b()V

    :cond_2
    iget-object p1, p1, Lc/C;->k:Lc/t;

    if-eqz p1, :cond_4

    iget-object p0, p0, Lc/x;->c:Ljava/lang/Object;

    check-cast p0, Lc/B;

    iget-object p0, p0, Lc/B;->a:Ljava/lang/String;

    iget-object p1, p1, Lc/t;->a:Ljava/lang/Object;

    check-cast p1, Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object v0, p1, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lc/v;->q(Z)V

    goto :goto_0

    :cond_3
    invoke-virtual {p1, p0}, Lc/v;->j(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
