.class public final Lc/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field public final synthetic a:Lc/g;


# direct methods
.method public constructor <init>(Lc/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/d;->a:Lc/g;

    return-void
.end method


# virtual methods
.method public final doFrame(J)V
    .locals 9

    iget-object v0, p0, Lc/d;->a:Lc/g;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lc/g;->j:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    iget v1, v0, Lc/g;->s:I

    if-eqz v1, :cond_9

    iget-object v3, v0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v3, :cond_1

    iget-boolean v4, v3, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-nez v4, :cond_9

    :cond_1
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    iget-object v4, v0, Lc/g;->z:Lc/f;

    if-nez v4, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0}, Lc/g;->e()Ljava/nio/MappedByteBuffer;

    move-result-object v5

    if-nez v5, :cond_3

    return-void

    :cond_3
    const/4 v6, -0x1

    move v7, v6

    if-eqz v3, :cond_4

    invoke-static {v3}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object v3

    instance-of v8, v3, Lc/v;

    if-eqz v8, :cond_4

    check-cast v3, Lc/v;

    iget-object v3, v3, Lc/v;->d:La/d;

    iget-boolean v3, v3, La/d;->g:Z

    if-eqz v3, :cond_4

    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    const v8, 0x44345453

    if-ne v3, v8, :cond_4

    const/16 v3, 0x8

    invoke-virtual {v5, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0xc

    invoke-virtual {v5, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    const/16 v3, 0x10

    invoke-virtual {v5, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    :cond_4
    if-gez v6, :cond_5

    const/4 v3, -0x1

    iput v3, v0, Lc/g;->t:I

    iput v3, v0, Lc/g;->u:I

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v5, 0x8

    if-eq v3, v5, :cond_a

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_5
    iget v3, v0, Lc/g;->B:I

    shl-int/lit8 v5, v3, 0x4

    or-int/2addr v5, v1

    iget v8, v0, Lc/g;->t:I

    if-ne v6, v8, :cond_6

    iget v8, v0, Lc/g;->u:I

    if-ne v7, v8, :cond_6

    iget v8, v0, Lc/g;->F:I

    if-ne v5, v8, :cond_6

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_6

    return-void

    :cond_6
    iput v6, v0, Lc/g;->t:I

    iput v7, v0, Lc/g;->u:I

    iput v5, v0, Lc/g;->F:I

    invoke-virtual {v0}, Lc/g;->d()V

    iget-object v5, v4, Lc/f;->r:Lg/a;

    iget-object v8, v0, Lc/g;->i:Lg/a;

    if-eq v5, v8, :cond_7

    invoke-virtual {v4, v8}, Lc/f;->a(Lg/a;)V

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v8, 0x10

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v8, 0x1

    if-ne v3, v8, :cond_8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " MPH"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_8
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " KM/H"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lc/f;->g:Ljava/lang/String;

    iput-boolean v2, v4, Lc/f;->h:Z

    iput v1, v4, Lc/f;->o:I

    iput v6, v4, Lc/f;->p:I

    iput v7, v4, Lc/f;->q:I

    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lc/f;->c()V

    invoke-virtual {v4}, Landroid/view/View;->invalidate()V

    return-void

    :cond_9
    iput-boolean v2, v0, Lc/g;->G:Z

    iget-object v1, v0, Lc/g;->E:Ljava/nio/MappedByteBuffer;

    if-eqz v1, :cond_a

    const/4 v3, 0x4

    invoke-virtual {v1, v3, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :cond_a
    return-void
.end method
