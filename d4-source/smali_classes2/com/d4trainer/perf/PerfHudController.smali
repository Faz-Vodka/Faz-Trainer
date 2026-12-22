.class public final Lcom/d4trainer/perf/PerfHudController;
.super Ljava/lang/Object;
.source "PerfHudController.java"


# static fields
.field private static final FPS_SAMPLE_MIN_NS:J = 0x1ad27480L

.field private static final INTERFACE_GAME_SESSION:Ljava/lang/String; = "com.d4trainer.IGameSession"

.field private static final RAM_FALLBACK_MIN_NS:J = 0x389fd980L

.field private static final RAM_MAGIC:I = 0x52414d31

.field private static final SHM_MAGIC:I = 0x44345453

.field private static final SPEEDO_IN_VEHICLE_MS:J = 0x42L

.field private static final SPEEDO_ON_FOOT_MS:J = 0x12cL

.field private static final TRANSACTION_WAKE_RAM_MONITOR:I = 0x7

.field private static sActiveSpeedoHud:Lc/g;

.field private static final sHudSb:Ljava/lang/StringBuilder;

.field private static sLastHudAnalogue:Z

.field private static sLastHudH:I

.field private static sLastHudM:I

.field private static sLastHudS:I

.field private static sLastHudText:Ljava/lang/String;

.field private static final sSpeedoSb:Ljava/lang/StringBuilder;

.field private static final sSpeedoTickRunnable:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$smrunSpeedoTick()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/perf/PerfHudController;->runSpeedoTick()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x30

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    sput-object v0, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    sput-object v0, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    .line 40
    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/perf/PerfHudController;->sLastHudH:I

    .line 41
    sput v0, Lcom/d4trainer/perf/PerfHudController;->sLastHudM:I

    .line 42
    sput v0, Lcom/d4trainer/perf/PerfHudController;->sLastHudS:I

    .line 44
    new-instance v0, Lcom/d4trainer/perf/PerfHudController$1;

    invoke-direct {v0}, Lcom/d4trainer/perf/PerfHudController$1;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfHudController;->sSpeedoTickRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    return-void
.end method

.method private static append1Decimal(Ljava/lang/StringBuilder;F)V
    .locals 6

    .line 428
    float-to-double v0, p1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    .line 429
    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    .line 430
    const/16 p1, 0x2d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 431
    neg-long v0, v0

    .line 433
    :cond_0
    const-wide/16 v2, 0xa

    div-long v4, v0, v2

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 434
    const/16 p1, 0x2e

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 435
    rem-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 436
    return-void
.end method

.method private static append2Digits(Ljava/lang/StringBuilder;I)V
    .locals 1

    .line 417
    if-gez p1, :cond_0

    .line 418
    const-string p1, "00"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    return-void

    .line 421
    :cond_0
    const/16 v0, 0xa

    if-ge p1, v0, :cond_1

    .line 422
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 424
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 425
    return-void
.end method

.method public static notifyRamMonitorIfNeeded(Lc/g;)V
    .locals 3

    .line 131
    if-eqz p0, :cond_3

    iget-boolean v0, p0, Lc/g;->j:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lc/g;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    iget-object v0, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    .line 135
    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-eqz v0, :cond_1

    .line 136
    return-void

    .line 138
    :cond_1
    invoke-virtual {p0}, Lc/g;->e()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    .line 139
    if-eqz v0, :cond_2

    .line 140
    const/16 v1, 0x20

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 142
    :cond_2
    invoke-static {p0}, Lcom/d4trainer/perf/PerfHudController;->sendRamWakeup(Lc/g;)V

    .line 143
    return-void

    .line 132
    :cond_3
    :goto_0
    return-void
.end method

.method public static onHudStop(Lc/g;)V
    .locals 2

    .line 107
    if-nez p0, :cond_0

    .line 108
    return-void

    .line 110
    :cond_0
    iget-object v0, p0, Lc/g;->c:Landroid/os/Handler;

    .line 111
    if-eqz v0, :cond_2

    .line 112
    iget-object v1, p0, Lc/g;->r:Lc/e;

    if-eqz v1, :cond_1

    .line 113
    iget-object v1, p0, Lc/g;->r:Lc/e;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 115
    :cond_1
    sget-object v1, Lcom/d4trainer/perf/PerfHudController;->sSpeedoTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 117
    :cond_2
    iget-object v0, p0, Lc/g;->q:Lc/d;

    if-eqz v0, :cond_3

    .line 119
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lc/g;->q:Lc/d;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    goto :goto_0

    .line 120
    :catch_0
    move-exception v0

    .line 123
    :cond_3
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/g;->G:Z

    .line 124
    sget-object v0, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_4

    .line 125
    sput-object v1, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    .line 127
    :cond_4
    sput-object v1, Lcom/d4trainer/perf/PerfHudController;->sLastHudText:Ljava/lang/String;

    .line 128
    return-void
.end method

.method private static resetFpsRam(Lc/g;)V
    .locals 2

    .line 320
    const/4 v0, 0x0

    iput v0, p0, Lc/g;->l:I

    .line 321
    const/4 v0, 0x0

    iput v0, p0, Lc/g;->m:F

    .line 322
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc/g;->v:J

    .line 323
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lc/g;->w:J

    .line 324
    iput-wide v0, p0, Lc/g;->H:J

    .line 325
    return-void
.end method

.method public static runHudTick(Lc/g;Ljava/lang/Runnable;)V
    .locals 6

    .line 172
    if-eqz p0, :cond_11

    iget-boolean v0, p0, Lc/g;->j:Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 175
    :cond_0
    iget-object v0, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    .line 176
    if-eqz v0, :cond_3

    iget-boolean v0, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-eqz v0, :cond_3

    .line 177
    iget-object p1, p0, Lc/g;->e:Lc/f;

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    .line 178
    iget-object p1, p0, Lc/g;->e:Lc/f;

    invoke-virtual {p1, v0}, Lc/f;->setVisibility(I)V

    .line 180
    :cond_1
    iget-object p1, p0, Lc/g;->z:Lc/f;

    if-eqz p1, :cond_2

    .line 181
    iget-object p0, p0, Lc/g;->z:Lc/f;

    invoke-virtual {p0, v0}, Lc/f;->setVisibility(I)V

    .line 184
    :cond_2
    return-void

    .line 186
    :cond_3
    iget-object v0, p0, Lc/g;->e:Lc/f;

    .line 187
    if-nez v0, :cond_4

    .line 188
    return-void

    .line 191
    :cond_4
    iget-boolean v1, p0, Lc/g;->g:Z

    if-eqz v1, :cond_5

    .line 192
    invoke-static {p0}, Lcom/d4trainer/perf/PerfHudController;->updateFpsAndRam(Lc/g;)V

    .line 195
    :cond_5
    iget-object v1, p0, Lc/g;->h:Ljava/lang/String;

    .line 196
    const-string v2, "DIGITAL"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 197
    const-string v3, "ANALOGUE"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 198
    if-nez v2, :cond_6

    if-eqz v1, :cond_7

    .line 199
    :cond_6
    iget-object v3, p0, Lc/g;->d:Ljava/util/Calendar;

    .line 200
    if-eqz v3, :cond_7

    .line 201
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 202
    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    iput v4, p0, Lc/g;->n:I

    .line 203
    const/16 v4, 0xc

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    iput v4, p0, Lc/g;->o:I

    .line 204
    const/16 v4, 0xd

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iput v3, p0, Lc/g;->p:I

    .line 208
    :cond_7
    sget-object v3, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 209
    if-eqz v2, :cond_8

    .line 210
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    iget v3, p0, Lc/g;->n:I

    invoke-static {v2, v3}, Lcom/d4trainer/perf/PerfHudController;->append2Digits(Ljava/lang/StringBuilder;I)V

    .line 211
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 212
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    iget v5, p0, Lc/g;->o:I

    invoke-static {v2, v5}, Lcom/d4trainer/perf/PerfHudController;->append2Digits(Ljava/lang/StringBuilder;I)V

    .line 213
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 214
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    iget v3, p0, Lc/g;->p:I

    invoke-static {v2, v3}, Lcom/d4trainer/perf/PerfHudController;->append2Digits(Ljava/lang/StringBuilder;I)V

    .line 216
    :cond_8
    iget-boolean v2, p0, Lc/g;->g:Z

    if-eqz v2, :cond_a

    .line 217
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_9

    .line 218
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    const-string v3, " | "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_9
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    iget v3, p0, Lc/g;->l:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 221
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    const-string v3, " FPS | "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    iget v3, p0, Lc/g;->m:F

    invoke-static {v2, v3}, Lcom/d4trainer/perf/PerfHudController;->append1Decimal(Ljava/lang/StringBuilder;F)V

    .line 223
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    const-string v3, " MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    :cond_a
    sget-object v2, Lcom/d4trainer/perf/PerfHudController;->sHudSb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 227
    sget-object v3, Lcom/d4trainer/perf/PerfHudController;->sLastHudText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    sget-boolean v3, Lcom/d4trainer/perf/PerfHudController;->sLastHudAnalogue:Z

    if-ne v1, v3, :cond_c

    if-eqz v1, :cond_b

    iget v3, p0, Lc/g;->n:I

    sget v5, Lcom/d4trainer/perf/PerfHudController;->sLastHudH:I

    if-ne v3, v5, :cond_c

    iget v3, p0, Lc/g;->o:I

    sget v5, Lcom/d4trainer/perf/PerfHudController;->sLastHudM:I

    if-ne v3, v5, :cond_c

    iget v3, p0, Lc/g;->p:I

    sget v5, Lcom/d4trainer/perf/PerfHudController;->sLastHudS:I

    if-ne v3, v5, :cond_c

    .line 230
    :cond_b
    invoke-virtual {v0}, Lc/f;->getVisibility()I

    move-result v3

    if-nez v3, :cond_c

    const/4 v3, 0x1

    goto :goto_0

    :cond_c
    move v3, v4

    .line 232
    :goto_0
    if-nez v3, :cond_e

    .line 233
    sput-object v2, Lcom/d4trainer/perf/PerfHudController;->sLastHudText:Ljava/lang/String;

    .line 234
    sput-boolean v1, Lcom/d4trainer/perf/PerfHudController;->sLastHudAnalogue:Z

    .line 235
    iget v3, p0, Lc/g;->n:I

    sput v3, Lcom/d4trainer/perf/PerfHudController;->sLastHudH:I

    .line 236
    iget v3, p0, Lc/g;->o:I

    sput v3, Lcom/d4trainer/perf/PerfHudController;->sLastHudM:I

    .line 237
    iget v3, p0, Lc/g;->p:I

    sput v3, Lcom/d4trainer/perf/PerfHudController;->sLastHudS:I

    .line 239
    iget-object v3, v0, Lc/f;->r:Lg/a;

    iget-object v5, p0, Lc/g;->i:Lg/a;

    if-eq v3, v5, :cond_d

    .line 240
    iget-object v3, p0, Lc/g;->i:Lg/a;

    invoke-virtual {v0, v3}, Lc/f;->a(Lg/a;)V

    .line 242
    :cond_d
    iput-object v2, v0, Lc/f;->g:Ljava/lang/String;

    .line 243
    iput-boolean v1, v0, Lc/f;->h:Z

    .line 244
    iget v1, p0, Lc/g;->n:I

    iput v1, v0, Lc/f;->i:I

    .line 245
    iget v1, p0, Lc/g;->o:I

    iput v1, v0, Lc/f;->j:I

    .line 246
    iget v1, p0, Lc/g;->p:I

    iput v1, v0, Lc/f;->k:I

    .line 247
    iput v4, v0, Lc/f;->o:I

    .line 248
    invoke-virtual {v0}, Lc/f;->c()V

    .line 249
    invoke-virtual {v0}, Lc/f;->invalidate()V

    .line 252
    :cond_e
    iget-object v0, p0, Lc/g;->c:Landroid/os/Handler;

    .line 253
    if-eqz v0, :cond_10

    if-eqz p1, :cond_10

    .line 254
    iget-boolean p0, p0, Lc/g;->g:Z

    if-eqz p0, :cond_f

    const-wide/16 v1, 0x1f4

    goto :goto_1

    :cond_f
    const-wide/16 v1, 0x3e8

    :goto_1
    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 256
    :cond_10
    return-void

    .line 173
    :cond_11
    :goto_2
    return-void
.end method

.method private static runSpeedoTick()V
    .locals 11

    .line 328
    sget-object v0, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    .line 329
    if-nez v0, :cond_0

    .line 330
    return-void

    .line 332
    :cond_0
    iget-object v1, v0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    .line 333
    iget-boolean v2, v0, Lc/g;->j:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_d

    iget v2, v0, Lc/g;->s:I

    if-eqz v2, :cond_d

    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-eqz v2, :cond_1

    goto/16 :goto_4

    .line 342
    :cond_1
    iget-object v2, v0, Lc/g;->z:Lc/f;

    .line 343
    invoke-virtual {v0}, Lc/g;->e()Ljava/nio/MappedByteBuffer;

    move-result-object v4

    .line 344
    const-wide/16 v5, 0x12c

    if-eqz v2, :cond_c

    if-nez v4, :cond_2

    goto/16 :goto_3

    .line 349
    :cond_2
    nop

    .line 350
    nop

    .line 351
    const/16 v7, 0x8

    const/4 v8, -0x1

    if-eqz v1, :cond_3

    .line 352
    invoke-static {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object v1

    .line 353
    instance-of v9, v1, Lc/v;

    if-eqz v9, :cond_3

    .line 354
    check-cast v1, Lc/v;

    iget-object v1, v1, Lc/v;->d:La/d;

    .line 355
    if-eqz v1, :cond_3

    iget-boolean v1, v1, La/d;->g:Z

    if-eqz v1, :cond_3

    .line 356
    invoke-virtual {v4, v3}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1

    const v9, 0x44345453

    if-ne v1, v9, :cond_3

    .line 357
    invoke-virtual {v4, v7}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_3

    .line 358
    const/16 v1, 0xc

    invoke-virtual {v4, v1}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1

    .line 359
    const/16 v9, 0x10

    invoke-virtual {v4, v9}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v4

    goto :goto_0

    .line 364
    :cond_3
    move v1, v8

    move v4, v1

    :goto_0
    if-gez v1, :cond_5

    .line 365
    iput v8, v0, Lc/g;->t:I

    .line 366
    iput v8, v0, Lc/g;->u:I

    .line 367
    invoke-virtual {v2}, Lc/f;->getVisibility()I

    move-result v1

    if-eq v1, v7, :cond_4

    .line 368
    invoke-virtual {v2, v7}, Lc/f;->setVisibility(I)V

    .line 370
    :cond_4
    invoke-static {v0, v5, v6}, Lcom/d4trainer/perf/PerfHudController;->scheduleNextSpeedo(Lc/g;J)V

    .line 371
    return-void

    .line 374
    :cond_5
    iget v5, v0, Lc/g;->B:I

    .line 375
    iget v6, v0, Lc/g;->s:I

    .line 376
    shl-int/lit8 v7, v5, 0x4

    or-int/2addr v7, v6

    .line 377
    invoke-virtual {v2}, Lc/f;->getVisibility()I

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_6

    move v8, v9

    goto :goto_1

    :cond_6
    move v8, v3

    .line 378
    :goto_1
    iget v10, v0, Lc/g;->t:I

    if-ne v1, v10, :cond_7

    iget v10, v0, Lc/g;->u:I

    if-ne v4, v10, :cond_7

    iget v10, v0, Lc/g;->F:I

    if-ne v7, v10, :cond_7

    if-eqz v8, :cond_b

    .line 379
    :cond_7
    iput v1, v0, Lc/g;->t:I

    .line 380
    iput v4, v0, Lc/g;->u:I

    .line 381
    iput v7, v0, Lc/g;->F:I

    .line 382
    if-eqz v8, :cond_8

    .line 383
    invoke-virtual {v0}, Lc/g;->d()V

    .line 385
    :cond_8
    iget-object v7, v2, Lc/f;->r:Lg/a;

    iget-object v8, v0, Lc/g;->i:Lg/a;

    if-eq v7, v8, :cond_9

    .line 386
    iget-object v7, v0, Lc/g;->i:Lg/a;

    invoke-virtual {v2, v7}, Lc/f;->a(Lg/a;)V

    .line 388
    :cond_9
    sget-object v7, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 389
    if-ne v5, v9, :cond_a

    .line 390
    sget-object v5, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 391
    sget-object v5, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    const-string v7, " MPH"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 393
    :cond_a
    sget-object v5, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 394
    sget-object v5, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    const-string v7, " KM/H"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 396
    :goto_2
    sget-object v5, Lcom/d4trainer/perf/PerfHudController;->sSpeedoSb:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lc/f;->g:Ljava/lang/String;

    .line 397
    iput-boolean v3, v2, Lc/f;->h:Z

    .line 398
    iput v6, v2, Lc/f;->o:I

    .line 399
    iput v1, v2, Lc/f;->p:I

    .line 400
    iput v4, v2, Lc/f;->q:I

    .line 401
    invoke-virtual {v2, v3}, Lc/f;->setVisibility(I)V

    .line 402
    invoke-virtual {v2}, Lc/f;->c()V

    .line 403
    invoke-virtual {v2}, Lc/f;->invalidate()V

    .line 406
    :cond_b
    const-wide/16 v1, 0x42

    invoke-static {v0, v1, v2}, Lcom/d4trainer/perf/PerfHudController;->scheduleNextSpeedo(Lc/g;J)V

    .line 407
    return-void

    .line 345
    :cond_c
    :goto_3
    invoke-static {v0, v5, v6}, Lcom/d4trainer/perf/PerfHudController;->scheduleNextSpeedo(Lc/g;J)V

    .line 346
    return-void

    .line 334
    :cond_d
    :goto_4
    iput-boolean v3, v0, Lc/g;->G:Z

    .line 335
    iget-object v1, v0, Lc/g;->E:Ljava/nio/MappedByteBuffer;

    if-eqz v1, :cond_e

    .line 336
    iget-object v0, v0, Lc/g;->E:Ljava/nio/MappedByteBuffer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v3}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 338
    :cond_e
    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    .line 339
    return-void
.end method

.method private static scheduleNextSpeedo(Lc/g;J)V
    .locals 1

    .line 410
    iget-object v0, p0, Lc/g;->c:Landroid/os/Handler;

    .line 411
    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lc/g;->G:Z

    if-eqz p0, :cond_0

    .line 412
    sget-object p0, Lcom/d4trainer/perf/PerfHudController;->sSpeedoTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 414
    :cond_0
    return-void
.end method

.method public static sendRamWakeup(Lc/g;)V
    .locals 4

    .line 146
    if-eqz p0, :cond_5

    iget-object v0, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v0, :cond_0

    goto :goto_2

    .line 149
    :cond_0
    iget-object p0, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object p0

    .line 150
    instance-of v0, p0, Lc/v;

    if-nez v0, :cond_1

    .line 151
    return-void

    .line 153
    :cond_1
    check-cast p0, Lc/v;

    iget-object p0, p0, Lc/v;->d:La/d;

    .line 154
    if-nez p0, :cond_2

    .line 155
    return-void

    .line 157
    :cond_2
    iget-object p0, p0, La/d;->f:Landroid/os/IBinder;

    .line 158
    if-eqz p0, :cond_4

    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    .line 161
    :cond_3
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 163
    :try_start_0
    const-string v1, "com.d4trainer.IGameSession"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 164
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x7

    invoke-interface {p0, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 165
    :catchall_0
    move-exception p0

    .line 167
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 168
    nop

    .line 169
    return-void

    .line 159
    :cond_4
    :goto_1
    return-void

    .line 147
    :cond_5
    :goto_2
    return-void
.end method

.method public static syncScheduling(Lc/g;)V
    .locals 9

    .line 55
    if-nez p0, :cond_0

    .line 56
    return-void

    .line 58
    :cond_0
    iget-object v0, p0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    .line 59
    iget-boolean v1, p0, Lc/g;->j:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-nez v0, :cond_2

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v3

    .line 60
    :goto_0
    if-eqz v0, :cond_3

    iget v1, p0, Lc/g;->s:I

    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_1

    :cond_3
    move v1, v3

    .line 61
    :goto_1
    if-eqz v0, :cond_4

    iget-boolean v4, p0, Lc/g;->g:Z

    if-eqz v4, :cond_4

    move v4, v2

    goto :goto_2

    :cond_4
    move v4, v3

    .line 63
    :goto_2
    if-nez v1, :cond_6

    if-eqz v4, :cond_5

    goto :goto_3

    :cond_5
    iget-object v5, p0, Lc/g;->E:Ljava/nio/MappedByteBuffer;

    goto :goto_4

    :cond_6
    :goto_3
    invoke-virtual {p0}, Lc/g;->e()Ljava/nio/MappedByteBuffer;

    move-result-object v5

    .line 64
    :goto_4
    if-eqz v5, :cond_7

    .line 65
    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v7

    .line 66
    const/4 v8, 0x4

    invoke-virtual {v5, v8, v1}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 67
    invoke-virtual {v5, v6, v4}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 68
    if-eqz v4, :cond_7

    if-nez v7, :cond_7

    .line 69
    invoke-static {p0}, Lcom/d4trainer/perf/PerfHudController;->sendRamWakeup(Lc/g;)V

    .line 74
    :cond_7
    iget-object v4, p0, Lc/g;->q:Lc/d;

    if-eqz v4, :cond_8

    .line 76
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v4

    iget-object v5, p0, Lc/g;->q:Lc/d;

    invoke-virtual {v4, v5}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    goto :goto_5

    .line 77
    :catch_0
    move-exception v4

    .line 81
    :cond_8
    :goto_5
    iget-object v4, p0, Lc/g;->c:Landroid/os/Handler;

    .line 82
    const/4 v5, 0x0

    if-eqz v4, :cond_b

    iget-object v6, p0, Lc/g;->r:Lc/e;

    if-eqz v6, :cond_b

    .line 83
    iget-object v6, p0, Lc/g;->r:Lc/e;

    invoke-virtual {v4, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 84
    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/g;->e:Lc/f;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lc/g;->g:Z

    if-nez v0, :cond_9

    const-string v0, "OFF"

    iget-object v6, p0, Lc/g;->h:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    :cond_9
    move v0, v2

    goto :goto_6

    :cond_a
    move v0, v3

    .line 85
    :goto_6
    if-eqz v0, :cond_b

    .line 86
    sput-object v5, Lcom/d4trainer/perf/PerfHudController;->sLastHudText:Ljava/lang/String;

    .line 87
    iget-object v0, p0, Lc/g;->r:Lc/e;

    invoke-virtual {v4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 91
    :cond_b
    if-eqz v4, :cond_c

    .line 92
    sget-object v0, Lcom/d4trainer/perf/PerfHudController;->sSpeedoTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v4, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 94
    :cond_c
    if-eqz v1, :cond_d

    if-eqz v4, :cond_d

    .line 95
    sput-object p0, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    .line 96
    iput-boolean v2, p0, Lc/g;->G:Z

    .line 97
    sget-object p0, Lcom/d4trainer/perf/PerfHudController;->sSpeedoTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v4, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_7

    .line 99
    :cond_d
    iput-boolean v3, p0, Lc/g;->G:Z

    .line 100
    sget-object v0, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    if-ne v0, p0, :cond_e

    .line 101
    sput-object v5, Lcom/d4trainer/perf/PerfHudController;->sActiveSpeedoHud:Lc/g;

    .line 104
    :cond_e
    :goto_7
    return-void
.end method

.method private static updateFpsAndRam(Lc/g;)V
    .locals 19

    .line 259
    move-object/from16 v0, p0

    iget-object v1, v0, Lc/g;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    .line 260
    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 261
    :goto_0
    instance-of v2, v1, Lc/v;

    if-nez v2, :cond_1

    .line 262
    invoke-static {v0}, Lcom/d4trainer/perf/PerfHudController;->resetFpsRam(Lc/g;)V

    .line 263
    return-void

    .line 265
    :cond_1
    check-cast v1, Lc/v;

    iget-object v1, v1, Lc/v;->d:La/d;

    .line 266
    if-eqz v1, :cond_d

    iget-boolean v2, v1, La/d;->g:Z

    if-nez v2, :cond_2

    goto/16 :goto_6

    .line 271
    :cond_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 272
    iget-wide v4, v0, Lc/g;->w:J

    .line 273
    sub-long v6, v2, v4

    .line 274
    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-eqz v4, :cond_3

    const-wide/32 v4, 0x1ad27480

    cmp-long v4, v6, v4

    if-gez v4, :cond_3

    .line 275
    return-void

    .line 279
    :cond_3
    invoke-virtual {v0}, Lc/g;->e()Ljava/nio/MappedByteBuffer;

    move-result-object v4

    .line 280
    const/4 v10, 0x2

    const/high16 v11, 0x44800000    # 1024.0f

    const/4 v12, 0x0

    if-eqz v4, :cond_8

    invoke-virtual {v4, v12}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v13

    const v14, 0x44345453

    if-ne v13, v14, :cond_8

    .line 281
    const/16 v13, 0x18

    invoke-virtual {v4, v13}, Ljava/nio/MappedByteBuffer;->getLong(I)J

    move-result-wide v13

    .line 282
    const/16 v15, 0x28

    invoke-virtual {v4, v15}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v15

    const/16 v16, 0x1

    const v5, 0x52414d31

    if-ne v15, v5, :cond_4

    .line 283
    const/16 v1, 0x24

    invoke-virtual {v4, v1}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1

    .line 284
    if-lez v1, :cond_5

    .line 285
    int-to-float v1, v1

    div-float/2addr v1, v11

    iput v1, v0, Lc/g;->m:F

    .line 286
    iput-wide v2, v0, Lc/g;->H:J

    goto :goto_1

    .line 288
    :cond_4
    iget-wide v4, v0, Lc/g;->H:J

    cmp-long v4, v4, v8

    if-eqz v4, :cond_6

    iget-wide v4, v0, Lc/g;->H:J

    sub-long v4, v2, v4

    const-wide/32 v17, 0x389fd980

    cmp-long v4, v4, v17

    if-ltz v4, :cond_5

    goto :goto_2

    :cond_5
    :goto_1
    goto :goto_3

    .line 289
    :cond_6
    :goto_2
    invoke-virtual {v1}, La/d;->f()[J

    move-result-object v1

    .line 290
    if-eqz v1, :cond_7

    array-length v4, v1

    if-lt v4, v10, :cond_7

    .line 291
    aget-wide v4, v1, v16

    long-to-float v1, v4

    div-float/2addr v1, v11

    iput v1, v0, Lc/g;->m:F

    .line 292
    iput-wide v2, v0, Lc/g;->H:J

    .line 294
    :cond_7
    goto :goto_3

    .line 280
    :cond_8
    const/16 v16, 0x1

    .line 296
    invoke-virtual {v1}, La/d;->f()[J

    move-result-object v1

    .line 297
    if-eqz v1, :cond_c

    array-length v4, v1

    if-ge v4, v10, :cond_9

    goto :goto_5

    .line 301
    :cond_9
    aget-wide v13, v1, v12

    .line 302
    aget-wide v4, v1, v16

    long-to-float v1, v4

    div-float/2addr v1, v11

    iput v1, v0, Lc/g;->m:F

    .line 303
    iput-wide v2, v0, Lc/g;->H:J

    .line 306
    :goto_3
    iget-wide v4, v0, Lc/g;->v:J

    .line 307
    cmp-long v1, v4, v8

    if-ltz v1, :cond_b

    cmp-long v1, v6, v8

    if-lez v1, :cond_b

    .line 308
    sub-long v4, v13, v4

    .line 309
    cmp-long v1, v4, v8

    if-ltz v1, :cond_a

    .line 310
    long-to-double v4, v4

    const-wide v8, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr v4, v8

    long-to-double v6, v6

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, v0, Lc/g;->l:I

    goto :goto_4

    .line 312
    :cond_a
    iput v12, v0, Lc/g;->l:I

    .line 315
    :cond_b
    :goto_4
    iput-wide v13, v0, Lc/g;->v:J

    .line 316
    iput-wide v2, v0, Lc/g;->w:J

    .line 317
    return-void

    .line 298
    :cond_c
    :goto_5
    invoke-static {v0}, Lcom/d4trainer/perf/PerfHudController;->resetFpsRam(Lc/g;)V

    .line 299
    return-void

    .line 267
    :cond_d
    :goto_6
    invoke-static {v0}, Lcom/d4trainer/perf/PerfHudController;->resetFpsRam(Lc/g;)V

    .line 268
    return-void
.end method
