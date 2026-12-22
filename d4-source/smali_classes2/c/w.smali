.class public final Lc/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lg/a;

.field public final b:F

.field public final c:Z

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:F

.field public final p:F

.field public final q:F

.field public final r:F

.field public final s:F

.field public final t:F

.field public final u:F

.field public final v:Landroid/graphics/Typeface;

.field public final w:Landroid/graphics/Typeface;

.field public final x:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lg/a;Ld/h;ZLjava/lang/String;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual/range {p2 .. p2}, Lg/a;->f()Lg/a;

    move-result-object v3

    invoke-virtual {v3}, Lg/a;->m()V

    iput-object v3, v0, Lc/w;->a:Lg/a;

    iget v4, v3, Lg/a;->y:I

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    iput v4, v0, Lc/w;->b:F

    const/4 v6, 0x1

    iget-boolean v5, v3, Lg/a;->z:Z

    if-eqz v5, :cond_0

    iget v5, v3, Lg/a;->w:I

    if-nez v5, :cond_0

    iget v5, v3, Lg/a;->G:I

    if-ne v5, v6, :cond_0

    move v5, v6

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    iput-boolean v5, v0, Lc/w;->c:Z

    const/high16 v8, 0x42400000    # 48.0f

    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    iput v9, v0, Lc/w;->n:I

    const/high16 v10, 0x43e60000    # 460.0f

    if-eqz p4, :cond_2

    invoke-virtual/range {p3 .. p3}, Ld/h;->a()I

    move-result v11

    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    if-ge v11, v12, :cond_2

    move v11, v6

    goto :goto_2

    :cond_2
    const/4 v11, 0x0

    :goto_2
    if-eqz v11, :cond_3

    const/high16 v12, 0x42580000    # 54.0f

    goto :goto_3

    :cond_3
    const/high16 v12, 0x42680000    # 58.0f

    :goto_3
    const/high16 v13, 0x42100000    # 36.0f

    invoke-static {v1, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    mul-float/2addr v12, v4

    invoke-static {v1, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    iput v12, v0, Lc/w;->h:I

    if-eqz v11, :cond_4

    const/high16 v13, 0x42580000    # 54.0f

    goto :goto_4

    :cond_4
    const/high16 v13, 0x42600000    # 56.0f

    :goto_4
    mul-float/2addr v13, v4

    invoke-static {v1, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    const/high16 v9, 0x42180000    # 38.0f

    invoke-static {v1, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v9, v13}, Ljava/lang/Math;->max(II)I

    move-result v9

    iput v9, v0, Lc/w;->e:I

    const/high16 v14, 0x42080000    # 34.0f

    invoke-static {v1, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    const/high16 v13, 0x42200000    # 40.0f

    if-eqz v11, :cond_5

    goto :goto_5

    :cond_5
    const/high16 v13, 0x42280000    # 42.0f

    :goto_5
    mul-float/2addr v13, v4

    invoke-static {v1, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    iput v13, v0, Lc/w;->f:I

    const/high16 v15, 0x42000000    # 32.0f

    invoke-static {v1, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    const/high16 v14, 0x42180000    # 38.0f

    if-eqz v11, :cond_6

    move v8, v14

    goto :goto_5b

    :cond_6
    const/high16 v8, 0x42200000    # 40.0f

    :goto_5b
    mul-float/2addr v8, v4

    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v15, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    iput v8, v0, Lc/w;->g:I

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v1, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    const/high16 v15, 0x42100000    # 36.0f

    if-eqz v11, :cond_7

    goto :goto_6

    :cond_7
    const/high16 v15, 0x42180000    # 38.0f

    :goto_6
    mul-float/2addr v15, v4

    invoke-static {v1, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    iput v14, v0, Lc/w;->i:I

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v1, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v6, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    iput v15, v0, Lc/w;->j:I

    const/high16 v10, 0x41800000    # 16.0f

    mul-float v6, v4, v10

    invoke-static {v1, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v0, Lc/w;->k:I

    iget v3, v3, Lg/a;->w:I

    int-to-float v3, v3

    mul-float/2addr v3, v4

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Lc/w;->l:I

    if-eqz v11, :cond_8

    const/high16 v3, 0x41880000    # 17.0f

    goto :goto_7

    :cond_8
    const/high16 v3, 0x41940000    # 18.5f

    :goto_7
    mul-float/2addr v3, v4

    invoke-static {v1, v3}, La/i;->J(Landroid/content/Context;F)F

    move-result v3

    iput v3, v0, Lc/w;->o:F

    const/high16 v3, 0x41480000    # 12.5f

    mul-float v6, v4, v3

    const/high16 v7, 0x41100000    # 9.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v1, v6}, La/i;->J(Landroid/content/Context;F)F

    move-result v6

    iput v6, v0, Lc/w;->p:F

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v1, v6}, La/i;->J(Landroid/content/Context;F)F

    move-result v6

    const/high16 v18, 0x41800000    # 16.0f

    mul-float v7, v4, v18

    invoke-static {v1, v7}, La/i;->J(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Lc/w;->q:F

    const/high16 v6, 0x41280000    # 10.5f

    invoke-static {v1, v6}, La/i;->J(Landroid/content/Context;F)F

    move-result v6

    const/high16 v7, 0x41680000    # 14.5f

    mul-float/2addr v7, v4

    invoke-static {v1, v7}, La/i;->J(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Lc/w;->r:F

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v6, 0x41500000    # 13.0f

    mul-float/2addr v6, v4

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v1, v6}, La/i;->J(Landroid/content/Context;F)F

    move-result v6

    iput v6, v0, Lc/w;->s:F

    const/high16 v6, 0x41580000    # 13.5f

    mul-float/2addr v6, v4

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v1, v3}, La/i;->J(Landroid/content/Context;F)F

    move-result v3

    iput v3, v0, Lc/w;->t:F

    const/high16 v3, 0x41380000    # 11.5f

    mul-float/2addr v3, v4

    const/high16 v6, 0x41080000    # 8.5f

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v1, v3}, La/i;->J(Landroid/content/Context;F)F

    move-result v3

    iput v3, v0, Lc/w;->u:F

    if-eqz v5, :cond_9

    const-string v3, "sans-serif-condensed"

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    iput-object v5, v0, Lc/w;->v:Landroid/graphics/Typeface;

    const/4 v6, 0x1

    invoke-static {v3, v6}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    iput-object v5, v0, Lc/w;->w:Landroid/graphics/Typeface;

    invoke-static {v3, v6}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    iput-object v3, v0, Lc/w;->x:Landroid/graphics/Typeface;

    goto :goto_8

    :cond_9
    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v3, "sans-serif"

    invoke-static {v3, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    iput-object v7, v0, Lc/w;->v:Landroid/graphics/Typeface;

    const-string v7, "sans-serif-medium"

    invoke-static {v7, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    iput-object v5, v0, Lc/w;->w:Landroid/graphics/Typeface;

    invoke-static {v3, v6}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    iput-object v3, v0, Lc/w;->x:Landroid/graphics/Typeface;

    :goto_8
    const/high16 v3, 0x43820000    # 260.0f

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual/range {p3 .. p3}, Ld/h;->b()I

    move-result v5

    move/from16 v6, v18

    invoke-static {v1, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v6, 0x3f75c28f    # 0.96f

    if-eqz p4, :cond_a

    invoke-virtual/range {p3 .. p3}, Ld/h;->b()I

    move-result v7

    int-to-float v7, v7

    const v17, 0x3ecccccd    # 0.4f

    mul-float v7, v7, v17

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v17, 0x43ba0000    # 372.0f

    mul-float v4, v4, v17

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/high16 v5, 0x43960000    # 300.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/high16 v5, 0x43d70000    # 430.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_a

    :cond_a
    const-string v4, "FULL_PANEL"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    move v4, v6

    goto :goto_9

    :cond_b
    const v4, 0x3f70a3d7    # 0.94f

    :goto_9
    invoke-virtual/range {p3 .. p3}, Ld/h;->b()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x43e60000    # 460.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    :goto_a
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual/range {p3 .. p3}, Ld/h;->b()I

    move-result v5

    iget v7, v0, Lc/w;->b:F

    move/from16 v3, p4

    invoke-static {v1, v4, v5, v7, v3}, Lcom/d4trainer/plus/TrainerUiStyle;->resolveMenuWidthPx(Landroid/content/Context;IIFZ)I

    move-result v3

    iput v3, v0, Lc/w;->d:I

    if-eqz v11, :cond_c

    const/high16 v10, 0x40800000    # 4.0f

    :cond_c
    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v9, v13

    add-int/2addr v9, v8

    add-int/2addr v9, v14

    const/4 v4, 0x3

    mul-int/2addr v15, v4

    add-int/2addr v15, v9

    add-int/2addr v15, v3

    if-eqz p4, :cond_d

    invoke-virtual/range {p3 .. p3}, Ld/h;->a()I

    move-result v3

    const-string v5, "window"

    invoke-virtual {v1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    invoke-static {v1, v5}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object v5

    const/16 v16, 0x1

    aget v5, v5, v16

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v5, v1

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_b

    :cond_d
    invoke-virtual/range {p3 .. p3}, Ld/h;->a()I

    move-result v1

    :goto_b
    if-eqz p4, :cond_e

    move v5, v6

    goto :goto_c

    :cond_e
    const-string v3, "BOTTOM_SHEET"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const v5, 0x3f47ae14    # 0.78f

    goto :goto_c

    :cond_f
    const v5, 0x3f70a3d7    # 0.94f

    :goto_c
    mul-int/lit8 v2, v12, 0x3

    int-to-float v1, v1

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v1, v15

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0xa

    div-int/2addr v1, v12

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lc/w;->m:I

    return-void
.end method
