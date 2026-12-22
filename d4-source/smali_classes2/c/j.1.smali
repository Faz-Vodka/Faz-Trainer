.class public final synthetic Lc/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lc/j;->a:I

    iput-object p1, p0, Lc/j;->b:Ljava/lang/Object;

    iput-object p2, p0, Lc/j;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    iget v0, p0, Lc/j;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lc/j;->b:Ljava/lang/Object;

    check-cast v0, Lc/A;

    iget-object v0, v0, Lc/A;->a:Lc/C;

    iget-object v0, v0, Lc/C;->k:Lc/t;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/j;->c:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Lc/t;->b(Ljava/lang/String;)V

    :cond_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lc/j;->b:Ljava/lang/Object;

    check-cast v0, Lc/v;

    invoke-virtual {v0}, Lc/v;->i()V

    iget-object p0, p0, Lc/j;->c:Ljava/lang/Object;

    move-object v2, p0

    check-cast v2, Le/d;

    iget-object p0, v2, Le/d;->g:Le/j;

    sget-object v1, Le/j;->b:Le/j;

    iget-object v8, v0, Lc/v;->c:Lf/a;

    iget-object v9, v2, Le/d;->a:Ljava/lang/String;

    if-ne p0, v1, :cond_2

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v7

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget-object v1, v0, Lc/v;->d:La/d;

    const/4 v3, 0x0

    const-string v6, ""

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p0

    iget-boolean v1, p0, La/c;->a:Z

    if-eqz v1, :cond_1

    invoke-virtual {v8, v9}, Lf/a;->l(Ljava/lang/String;)V

    :cond_1
    iget-object p0, p0, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v8, v9}, Lf/a;->l(Ljava/lang/String;)V

    iget-object p0, v2, Le/d;->y:Le/a;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Le/a;->a()V

    :cond_3
    :goto_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lc/j;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object p0, p0, Lc/j;->b:Ljava/lang/Object;

    check-cast p0, Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :try_start_0
    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
