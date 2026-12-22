.class public final Lc/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lc/u;

.field public final synthetic c:Lc/L;


# direct methods
.method public constructor <init>(Lc/L;ZLc/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/J;->c:Lc/L;

    iput-boolean p2, p0, Lc/J;->a:Z

    iput-object p3, p0, Lc/J;->b:Lc/u;

    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    iget-object v0, p0, Lc/J;->c:Lc/L;

    iget-boolean v1, v0, Lc/L;->m:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, La/i;->B(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-boolean v1, p0, Lc/J;->a:Z

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/high16 v1, -0x1000000

    or-int/2addr p1, v1

    :goto_0
    iput p1, v0, Lc/L;->l:I

    invoke-virtual {v0}, Lc/L;->c()V

    invoke-virtual {v0}, Lc/L;->d()V

    iget p1, v0, Lc/L;->l:I

    iget-object p0, p0, Lc/J;->b:Lc/u;

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    check-cast p0, Le/d;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Le/d;->c(IZ)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
