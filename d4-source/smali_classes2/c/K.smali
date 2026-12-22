.class public final Lc/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:I

.field public final synthetic c:Lc/u;

.field public final synthetic d:Lc/L;


# direct methods
.method public constructor <init>(Lc/L;ZILc/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/K;->d:Lc/L;

    iput-boolean p2, p0, Lc/K;->a:Z

    iput p3, p0, Lc/K;->b:I

    iput-object p4, p0, Lc/K;->c:Lc/u;

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 6

    if-eqz p3, :cond_4

    iget-object p1, p0, Lc/K;->d:Lc/L;

    iget-boolean p3, p1, Lc/L;->m:Z

    if-eqz p3, :cond_0

    goto :goto_1

    :cond_0
    iget-object p3, p1, Lc/L;->j:[Landroid/widget/SeekBar;

    iget-boolean v0, p0, Lc/K;->a:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_1

    aget-object v0, p3, v1

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    goto :goto_0

    :cond_1
    const/16 v0, 0xff

    :goto_0
    const/4 v2, 0x0

    aget-object v2, p3, v2

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v2

    const/4 v3, 0x1

    aget-object v4, p3, v3

    invoke-virtual {v4}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v4

    const/4 v5, 0x2

    aget-object p3, p3, v5

    invoke-virtual {p3}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p3

    iget v5, p0, Lc/K;->b:I

    if-ne v5, v1, :cond_2

    const/16 v0, 0x8c

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_2
    invoke-static {v0, v2, v4, p3}, La/i;->c(IIII)I

    move-result p3

    iput p3, p1, Lc/L;->l:I

    iget-object p3, p1, Lc/L;->k:[Landroid/widget/TextView;

    aget-object p3, p3, v5

    if-ne v5, v1, :cond_3

    move p2, v0

    :cond_3
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Lc/L;->b()V

    invoke-virtual {p1}, Lc/L;->d()V

    iget p1, p1, Lc/L;->l:I

    iget-object p0, p0, Lc/K;->c:Lc/u;

    iget-object p0, p0, Lc/u;->b:Ljava/lang/Object;

    check-cast p0, Le/d;

    invoke-virtual {p0, p1, v3}, Le/d;->c(IZ)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public final onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
