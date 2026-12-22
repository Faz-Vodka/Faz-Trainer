.class public final synthetic Lc/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le/a;
.implements Le/c;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lc/G;


# direct methods
.method public synthetic constructor <init>(Lc/G;I)V
    .locals 0

    iput p2, p0, Lc/D;->a:I

    iput-object p1, p0, Lc/D;->b:Lc/G;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    iget v0, p0, Lc/D;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    iget v2, v1, Lg/a;->d:I

    iget v3, v1, Lg/a;->b:I

    const-wide/high16 v4, 0x4012000000000000L    # 4.5

    invoke-static {v2, v3, v4, v5}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->d:I

    iget v2, v1, Lg/a;->i:I

    iget v3, v1, Lg/a;->h:I

    invoke-static {v2, v3, v4, v5}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->i:I

    iget v2, v1, Lg/a;->m:I

    iget v3, v1, Lg/a;->l:I

    invoke-static {v2, v3, v4, v5}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->m:I

    iget v2, v1, Lg/a;->t:I

    iget v3, v1, Lg/a;->r:I

    invoke-static {v2, v3, v4, v5}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->t:I

    iget v2, v1, Lg/a;->v:I

    iget v3, v1, Lg/a;->u:I

    invoke-static {v2, v3, v4, v5}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->v:I

    iget v2, v1, Lg/a;->n:I

    iget v3, v1, Lg/a;->h:I

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    invoke-static {v2, v3, v6, v7}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->n:I

    iget v2, v1, Lg/a;->C:I

    iget v3, v1, Lg/a;->B:I

    invoke-static {v2, v3, v4, v5}, La/i;->L(IID)I

    move-result v2

    iput v2, v1, Lg/a;->C:I

    invoke-virtual {v1}, Lg/a;->m()V

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object v0, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    const-string v0, "WCAG AA contrast verified & fixed"

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :pswitch_0
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->openInlineSearch(Lc/v;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public b(Le/d;)V
    .locals 4

    iget v0, p0, Lc/D;->a:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object p0, p0, Lc/G;->b:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "reduce_animations"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :pswitch_1
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "centre_title"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->l()V

    return-void

    :pswitch_2
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tap_outside_close"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    if-eqz p0, :cond_tap_out_done

    iget-boolean p1, p0, Lc/v;->u:Z

    if-eqz p1, :cond_tap_out_done

    invoke-virtual {p0}, Lc/v;->G()V

    :cond_tap_out_done
    return-void

    :pswitch_3
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p1, Le/d;->t:I

    const/4 v0, 0x1

    const-string v1, "DRILLDOWN"

    const-string v2, "ACCORDION"

    if-ne p1, v0, :cond_0

    move-object p1, v2

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object v1, v2

    :cond_1
    const-string p1, "menu_layout"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->k()V

    return-void

    :pswitch_4
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "classic_nav"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->l()V

    return-void

    :pswitch_5
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "idle_fade"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_6
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object p0, p0, Lc/G;->b:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "edge_snap_v2"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :pswitch_7
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->D:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_8
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object p0, p0, Lc/G;->b:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "haptics_enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :pswitch_9
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->C:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_a
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->B:I

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    const v2, 0x40233333    # 2.55f

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v1, Lg/a;->E:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_b
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget-wide v2, p1, Le/d;->s:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, v1, Lg/a;->F:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_c
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget-wide v2, p1, Le/d;->s:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, v1, Lg/a;->E:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_d
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    const/4 v2, 0x4

    invoke-static {v2}, Le/k;->b(I)[I

    move-result-object v2

    iget p1, p1, Le/d;->t:I

    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v3, 0x0

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget p1, v2, p1

    iput p1, v1, Lg/a;->H:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_e
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget-wide v2, p1, Le/d;->s:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, v1, Lg/a;->A:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_f
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p1, Le/d;->s:D

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0x50

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v1, "menu_offset_y"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_skip_offy

    invoke-virtual {p0}, Lc/v;->G()V

    :cond_skip_offy
    return-void

    :pswitch_10
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p1, Le/d;->s:D

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0x50

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v1, "menu_offset_x"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_skip_offx

    invoke-virtual {p0}, Lc/v;->G()V

    :cond_skip_offx
    return-void

    :pswitch_11
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p1, Le/d;->t:I

    const/4 v0, 0x1

    const-string v1, "BOTTOM_SHEET"

    const-string v2, "FULL_PANEL"

    if-ne p1, v0, :cond_2

    move-object p1, v2

    goto :goto_1

    :cond_2
    move-object p1, v1

    :goto_1
    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move-object v1, v2

    :cond_3
    const-string p1, "portrait_mode"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->l()V

    return-void

    :pswitch_12
    iget-object p0, p0, Lc/D;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p1, Le/d;->t:I

    const/4 v0, 0x1

    const-string v1, "LEFT"

    const-string v2, "RIGHT"

    if-ne p1, v0, :cond_4

    move-object p1, v2

    goto :goto_2

    :cond_4
    move-object p1, v1

    :goto_2
    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    move-object v1, v2

    :cond_5
    const-string p1, "landscape_anchor"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->l()V

    return-void

    :pswitch_13
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget-wide v2, p1, Le/d;->s:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, v1, Lg/a;->y:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_14
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget-boolean p1, p1, Le/d;->r:Z

    iput-boolean p1, v1, Lg/a;->z:Z

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_15
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    const/4 v2, 0x3

    invoke-static {v2}, Le/k;->b(I)[I

    move-result-object v2

    iget p1, p1, Le/d;->t:I

    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v3, 0x0

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget p1, v2, p1

    iput p1, v1, Lg/a;->G:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_16
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget-wide v2, p1, Le/d;->s:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, v1, Lg/a;->w:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_17
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->r:I

    iput p1, v1, Lg/a;->s:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_18
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->p:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_19
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->o:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_1a
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->n:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_1b
    iget-object p0, p0, Lc/D;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->m:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
