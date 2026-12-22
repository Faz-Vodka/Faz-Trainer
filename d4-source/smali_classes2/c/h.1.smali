.class public final synthetic Lc/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Landroid/widget/EditText;

.field public final synthetic c:Lc/u;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/EditText;Lc/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/h;->a:Landroid/content/Context;

    iput-object p2, p0, Lc/h;->b:Landroid/widget/EditText;

    iput-object p3, p0, Lc/h;->c:Lc/u;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lc/h;->b:Landroid/widget/EditText;

    iget-object p2, p0, Lc/h;->a:Landroid/content/Context;

    invoke-static {p2, p1}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lc/h;->c:Lc/u;

    invoke-virtual {p0, p1}, Lc/u;->a(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
