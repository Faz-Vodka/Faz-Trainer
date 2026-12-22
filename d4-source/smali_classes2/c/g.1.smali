.class public final Lc/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:Landroid/view/WindowManager$LayoutParams;

.field public B:I

.field public C:I

.field public D:I

.field public E:Ljava/nio/MappedByteBuffer;

.field public F:I

.field public G:Z

.field public H:J

.field public final a:Lcom/d4trainer/overlay/TrainerOverlayService;

.field public final b:Landroid/view/WindowManager;

.field public final c:Landroid/os/Handler;

.field public final d:Ljava/util/Calendar;

.field public e:Lc/f;

.field public f:Landroid/view/WindowManager$LayoutParams;

.field public g:Z

.field public h:Ljava/lang/String;

.field public i:Lg/a;

.field public j:Z

.field public k:I

.field public l:I

.field public m:F

.field public n:I

.field public o:I

.field public p:I

.field public final q:Lc/d;

.field public final r:Lc/e;

.field public s:I

.field public t:I

.field public u:I

.field public v:J

.field public w:J

.field public volatile y:Z

.field public z:Lc/f;


# direct methods
.method public constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;Landroid/view/WindowManager;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lc/g;->c:Landroid/os/Handler;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lc/g;->d:Ljava/util/Calendar;

    const-string v0, "OFF"

    iput-object v0, p0, Lc/g;->h:Ljava/lang/String;

    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v0

    iput-object v0, p0, Lc/g;->i:Lg/a;

    const/4 v0, -0x1

    iput v0, p0, Lc/g;->t:I

    iput v0, p0, Lc/g;->u:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc/g;->v:J

    new-instance v0, Lc/d;

    invoke-direct {v0, p0}, Lc/d;-><init>(Lc/g;)V

    iput-object v0, p0, Lc/g;->q:Lc/d;

    new-instance v0, Lc/e;

    invoke-direct {v0, p0}, Lc/e;-><init>(Lc/g;)V

    iput-object v0, p0, Lc/g;->r:Lc/e;

    iput-object p1, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iput-object p2, p0, Lc/g;->b:Landroid/view/WindowManager;

    return-void
.end method

.method private g(Lf/a;)V
    .locals 12

    const-string v0, "hud_fps_ram"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lc/g;->g:Z

    const-string v0, "hud_clock_mode"

    const-string v2, "OFF"

    invoke-virtual {p1, v0, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "DIGITAL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "ANALOGUE"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :cond_1
    :goto_0
    iput-object v0, p0, Lc/g;->h:Ljava/lang/String;

    const-string v0, "speedo_unit"

    const-string v3, "KMH"

    invoke-virtual {p1, v0, v3}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "MPH"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput v0, p0, Lc/g;->B:I

    const-string v0, "hud_fps_pos"

    const-string v3, "TOP_RIGHT"

    invoke-virtual {p1, v0, v3}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "TOP_LEFT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const v11, 0x800033

    goto :goto_1

    :cond_2
    const-string v3, "BOTTOM_LEFT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const v11, 0x800053

    goto :goto_1

    :cond_3
    const-string v3, "BOTTOM_RIGHT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const v11, 0x800055

    goto :goto_1

    :cond_4
    const v11, 0x800035

    :goto_1
    invoke-virtual {p1}, Lf/a;->g()Lg/a;

    move-result-object p1

    iput-object p1, p0, Lc/g;->i:Lg/a;

    iget-boolean v3, p0, Lc/g;->g:Z

    if-nez v3, :cond_5

    iget-object v0, p0, Lc/g;->h:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    :cond_5
    const/4 v3, 0x1

    goto :goto_2

    :cond_6
    const/4 v3, 0x0

    :goto_2
    if-nez v3, :cond_7

    iget v0, p0, Lc/g;->s:I

    if-nez v0, :cond_7

    invoke-virtual {p0}, Lc/g;->a()V

    return-void

    :cond_7
    const/4 v2, 0x1

    if-nez v3, :cond_9

    iget-object v0, p0, Lc/g;->e:Lc/f;

    if-eqz v0, :cond_8

    iget-object v4, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-eqz v4, :cond_8

    :try_start_0
    invoke-interface {v4, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_8
    const/4 v0, 0x0

    iput-object v0, p0, Lc/g;->e:Lc/f;

    iput-object v0, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    goto :goto_4

    :cond_9
    iget-object p1, p0, Lc/g;->e:Lc/f;

    if-nez p1, :cond_b

    iget-object p1, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-nez p1, :cond_a

    goto :goto_3

    :cond_a
    new-instance v0, Lc/f;

    iget-object v3, p0, Lc/g;->i:Lg/a;

    iget-object v4, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, v4, v3}, Lc/f;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;Lg/a;)V

    iput-object v0, p0, Lc/g;->e:Lc/f;

    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x118

    const/4 v10, -0x3

    const/4 v6, -0x2

    const/4 v7, -0x2

    const/16 v8, 0x7f6

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v5, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    iput v11, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v4, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v3, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    invoke-static {v4, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    const-string v3, "D4T_HudPill"

    invoke-virtual {v0, v3}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :try_start_1
    iget-object v3, p0, Lc/g;->e:Lc/f;

    invoke-interface {p1, v3, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    const/4 p1, 0x0

    iput-object p1, p0, Lc/g;->e:Lc/f;

    goto :goto_3

    :cond_b
    iget-object v0, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_c

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-eq v3, v11, :cond_c

    iput v11, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v3, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-eqz v3, :cond_c

    :try_start_2
    invoke-interface {v3, p1, v0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_c
    :goto_3
    iget-object p1, p0, Lc/g;->e:Lc/f;

    if-eqz p1, :cond_d

    iget-object v0, p0, Lc/g;->i:Lg/a;

    invoke-virtual {p1, v0}, Lc/f;->a(Lg/a;)V

    :cond_d
    :goto_4
    iget-object v0, p0, Lc/g;->z:Lc/f;

    if-eqz v0, :cond_e

    iget-object v4, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-eqz v4, :cond_e

    :try_start_3
    invoke-interface {v4, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_e
    const/4 v0, 0x0

    iput-object v0, p0, Lc/g;->z:Lc/f;

    iput-object v0, p0, Lc/g;->A:Landroid/view/WindowManager$LayoutParams;

    iput v1, p0, Lc/g;->C:I

    iput v1, p0, Lc/g;->D:I

    iput-boolean v2, p0, Lc/g;->j:Z

    iput v1, p0, Lc/g;->k:I

    return-void
.end method

.method private h()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/g;->j:Z

    iput v0, p0, Lc/g;->l:I

    iput v0, p0, Lc/g;->m:F

    iput-boolean v0, p0, Lc/g;->y:Z

    iput v0, p0, Lc/g;->C:I

    iput v0, p0, Lc/g;->D:I

    const/4 v0, -0x1

    iput v0, p0, Lc/g;->t:I

    iput v0, p0, Lc/g;->u:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc/g;->v:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lc/g;->w:J

    invoke-static {p0}, Lcom/d4trainer/perf/PerfHudController;->onHudStop(Lc/g;)V

    iget-object v0, p0, Lc/g;->e:Lc/f;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lc/g;->e:Lc/f;

    iput-object v0, p0, Lc/g;->f:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lc/g;->z:Lc/f;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lc/g;->z:Lc/f;

    iput-object v0, p0, Lc/g;->A:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    invoke-direct {p0}, Lc/g;->h()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lc/g;->H:J

    invoke-virtual {p0}, Lc/g;->f()V

    return-void
.end method

.method public final b(Lf/a;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lc/g;->s:I

    const/4 v0, -0x1

    iput v0, p0, Lc/g;->t:I

    iput v0, p0, Lc/g;->u:I

    invoke-direct {p0, p1}, Lc/g;->g(Lf/a;)V

    invoke-virtual {p0}, Lc/g;->f()V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->onFpsHudChanged()V

    return-void
.end method

.method public final c(ILf/a;)V
    .locals 0

    const/4 p1, 0x0

    iput p1, p0, Lc/g;->s:I

    return-void
.end method

.method public final d()V
    .locals 6

    iget-object v0, p0, Lc/g;->z:Lc/f;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lc/g;->A:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lc/g;->b:Landroid/view/WindowManager;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v3}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object v3

    const/4 v4, 0x0

    aget v4, v3, v4

    const/4 v5, 0x1

    aget v3, v3, v5

    iget v5, p0, Lc/g;->C:I

    if-ne v4, v5, :cond_1

    iget v5, p0, Lc/g;->D:I

    if-ne v3, v5, :cond_1

    return-void

    :cond_1
    iput v4, p0, Lc/g;->C:I

    iput v3, p0, Lc/g;->D:I

    int-to-float v4, v4

    const v5, 0x3dfbe76d    # 0.123f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float v3, v3

    const v5, 0x3e4bc6a8    # 0.199f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    invoke-interface {v2, v0, v1}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method public final e()Ljava/nio/MappedByteBuffer;
    .locals 10

    iget-object v0, p0, Lc/g;->E:Ljava/nio/MappedByteBuffer;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    const-string v3, "d4t_speedo.shm"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v1, v2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x40

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->setLength(J)V

    :cond_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x40

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->close()V

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    iput-object v3, p0, Lc/g;->E:Ljava/nio/MappedByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    return-object v0
.end method

.method public final f()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/perf/PerfHudController;->syncScheduling(Lc/g;)V

    return-void
.end method
