.class public final Lc/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lc/g;

.field public final b:Z


# direct methods
.method public constructor <init>(Lc/g;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lc/e;-><init>(Lc/g;Z)V

    return-void
.end method

.method public constructor <init>(Lc/g;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/e;->a:Lc/g;

    iput-boolean p2, p0, Lc/e;->b:Z

    return-void
.end method

.method private a()V
    .locals 0

    return-void
.end method

.method private c()V
    .locals 15

    iget-boolean v0, p0, Lc/e;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/e;->a:Lc/g;

    iget-boolean v1, v0, Lc/g;->j:Z

    if-eqz v1, :cond_10

    iget-object v1, v0, Lc/g;->e:Lc/f;

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-boolean v2, v0, Lc/g;->g:Z

    if-eqz v2, :cond_b

    iget-object v2, v0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v2}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object v2

    instance-of v3, v2, Lc/v;

    if-eqz v3, :cond_a

    check-cast v2, Lc/v;

    iget-object v2, v2, Lc/v;->d:La/d;

    if-eqz v2, :cond_a

    iget-boolean v3, v2, La/d;->g:Z

    if-eqz v3, :cond_a

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, v0, Lc/g;->w:J

    sub-long v8, v4, v6

    const-wide/16 v10, 0x0

    cmp-long v3, v6, v10

    if-eqz v3, :cond_2

    const-wide/32 v12, 0x1ad27480

    cmp-long v3, v8, v12

    if-gez v3, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-virtual {v0}, Lc/g;->e()Ljava/nio/MappedByteBuffer;

    move-result-object v3

    if-eqz v3, :cond_5

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    const v7, 0x44345453

    if-ne v6, v7, :cond_5

    const/16 v6, 0x18

    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v6

    const/16 v12, 0x28

    invoke-virtual {v3, v12}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v12

    const v13, 0x52414d31

    if-ne v12, v13, :cond_3

    const/16 v12, 0x24

    invoke-virtual {v3, v12}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    if-lez v2, :cond_7

    int-to-float v2, v2

    const/high16 v3, 0x44800000    # 1024.0f

    div-float/2addr v2, v3

    iput v2, v0, Lc/g;->m:F

    iput-wide v4, v0, Lc/g;->H:J

    goto :goto_0

    :cond_3
    iget-wide v12, v0, Lc/g;->H:J

    cmp-long v3, v12, v10

    if-eqz v3, :cond_4

    sub-long v12, v4, v12

    const-wide/32 v10, 0x389fd980

    cmp-long v3, v12, v10

    if-ltz v3, :cond_7

    :cond_4
    invoke-virtual {v2}, La/d;->f()[J

    move-result-object v2

    if-eqz v2, :cond_7

    const/4 v3, 0x1

    aget-wide v10, v2, v3

    long-to-float v2, v10

    const/high16 v3, 0x44800000    # 1024.0f

    div-float/2addr v2, v3

    iput v2, v0, Lc/g;->m:F

    iput-wide v4, v0, Lc/g;->H:J

    goto :goto_0

    :cond_5
    invoke-virtual {v2}, La/d;->f()[J

    move-result-object v2

    if-nez v2, :cond_6

    goto :goto_2

    :cond_6
    const/4 v3, 0x0

    aget-wide v6, v2, v3

    const/4 v3, 0x1

    aget-wide v10, v2, v3

    long-to-float v2, v10

    const/high16 v3, 0x44800000    # 1024.0f

    div-float/2addr v2, v3

    iput v2, v0, Lc/g;->m:F

    iput-wide v4, v0, Lc/g;->H:J

    :cond_7
    :goto_0
    const-wide/16 v10, 0x0

    iget-wide v12, v0, Lc/g;->v:J

    cmp-long v2, v12, v10

    if-ltz v2, :cond_9

    cmp-long v2, v8, v10

    if-lez v2, :cond_9

    sub-long v12, v6, v12

    cmp-long v2, v12, v10

    if-ltz v2, :cond_8

    long-to-double v12, v12

    const-wide v10, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr v12, v10

    long-to-double v8, v8

    div-double/2addr v12, v8

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v2, v8

    iput v2, v0, Lc/g;->l:I

    goto :goto_1

    :cond_8
    const/4 v2, 0x0

    iput v2, v0, Lc/g;->l:I

    :cond_9
    :goto_1
    iput-wide v6, v0, Lc/g;->v:J

    iput-wide v4, v0, Lc/g;->w:J

    goto :goto_3

    :cond_a
    :goto_2
    const/4 v2, 0x0

    iput v2, v0, Lc/g;->l:I

    iput v2, v0, Lc/g;->m:F

    const-wide/16 v4, -0x1

    iput-wide v4, v0, Lc/g;->v:J

    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lc/g;->w:J

    iput-wide v4, v0, Lc/g;->H:J

    :cond_b
    :goto_3
    iget-object v2, v0, Lc/g;->d:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iput v3, v0, Lc/g;->n:I

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iput v3, v0, Lc/g;->o:I

    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iput v2, v0, Lc/g;->p:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DIGITAL"

    iget-object v4, v0, Lc/g;->h:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v3, :cond_c

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    iget v8, v0, Lc/g;->n:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    iget v8, v0, Lc/g;->o:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    iget v8, v0, Lc/g;->p:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v6

    const-string v8, "%02d:%02d:%02d"

    invoke-static {v3, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    iget-boolean v3, v0, Lc/g;->g:Z

    if-eqz v3, :cond_e

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_d

    const-string v3, " | "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v6, v6, [Ljava/lang/Object;

    iget v7, v0, Lc/g;->l:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    iget v7, v0, Lc/g;->m:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v6, v5

    const-string v5, "%d FPS | %.1f MB"

    invoke-static {v3, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lc/f;->g:Ljava/lang/String;

    const-string v2, "ANALOGUE"

    iget-object v3, v0, Lc/g;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lc/f;->h:Z

    iget v2, v0, Lc/g;->n:I

    iput v2, v1, Lc/f;->i:I

    iget v2, v0, Lc/g;->o:I

    iput v2, v1, Lc/f;->j:I

    iget v2, v0, Lc/g;->p:I

    iput v2, v1, Lc/f;->k:I

    iput v4, v1, Lc/f;->o:I

    invoke-virtual {v1}, Lc/f;->c()V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    iget-object v1, v0, Lc/g;->c:Landroid/os/Handler;

    iget-boolean v0, v0, Lc/g;->g:Z

    if-eqz v0, :cond_f

    const-wide/16 v2, 0x1f4

    goto :goto_4

    :cond_f
    const-wide/16 v2, 0x3e8

    :goto_4
    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-boolean v0, p0, Lc/e;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/e;->a:Lc/g;

    invoke-static {v0, p0}, Lcom/d4trainer/perf/PerfHudController;->runHudTick(Lc/g;Ljava/lang/Runnable;)V

    return-void
.end method
