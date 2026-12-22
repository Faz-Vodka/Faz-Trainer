.class public final synthetic Lc/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le/c;
.implements Le/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lc/G;


# direct methods
.method public synthetic constructor <init>(Lc/G;I)V
    .locals 0

    iput p2, p0, Lc/F;->a:I

    iput-object p1, p0, Lc/F;->b:Lc/G;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    iget v0, p0, Lc/F;->a:I

    sparse-switch v0, :sswitch_data_0

    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v1, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "schema_version"

    const/4 v3, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->cancelPendingRecents()V

    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object v0, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    iget-object v0, p0, Lc/v;->g:Lc/g;

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v0, v1}, Lc/g;->b(Lf/a;)V

    invoke-virtual {p0}, Lc/v;->k()V

    const-string v0, "All settings reset to defaults"

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :sswitch_0
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object v0, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    const-string v0, "Theme reset to Midnight Cyan default"

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :sswitch_1
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->e:Lc/v;

    if-eqz v0, :cond_imp_go

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc/v;->t(Z)V

    :cond_imp_go
    iget-object p0, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/overlay/ThemeTransferActivity;->launchImport(Landroid/content/Context;)V

    return-void

    :sswitch_2
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->e:Lc/v;

    if-eqz v0, :cond_exp_go

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc/v;->t(Z)V

    :cond_exp_go
    iget-object p0, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/overlay/ThemeTransferActivity;->launchExport(Landroid/content/Context;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0xb -> :sswitch_1
        0xc -> :sswitch_0
    .end sparse-switch
.end method

.method public b(Le/d;)V
    .locals 4

    iget v0, p0, Lc/F;->a:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->l:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_1
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->k:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_2
    iget-object p0, p0, Lc/F;->b:Lc/G;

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

    iput p1, v1, Lg/a;->x:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_3
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->i:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_4
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->h:I

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    const v2, 0x40233333    # 2.55f

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v1, Lg/a;->x:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_5
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->d:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_6
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->c:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_7
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v1

    invoke-virtual {v1}, Lg/a;->f()Lg/a;

    move-result-object v1

    const-string v2, "Custom"

    iput-object v2, v1, Lg/a;->a:Ljava/lang/String;

    iget p1, p1, Le/d;->v:I

    iput p1, v1, Lg/a;->b:I

    invoke-virtual {v0, v1}, Lf/a;->m(Lg/a;)V

    iget-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    return-void

    :pswitch_8
    iget-object p0, p0, Lc/F;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_unavailable"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->k()V

    return-void

    :pswitch_9
    iget-object p0, p0, Lc/F;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p1, Le/d;->t:I

    const/4 v0, 0x1

    const-string v1, "OFF"

    const-string v2, "ANALOGUE"

    const-string v3, "DIGITAL"

    if-ne p1, v0, :cond_0

    move-object p1, v3

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    move-object p1, v2

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    move-object v1, p1

    :cond_3
    iget-object p1, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hud_clock_mode"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    iget-object p1, p0, Lc/v;->g:Lc/g;

    iget-object p0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {p1, p0}, Lc/g;->b(Lf/a;)V

    return-void

    :pswitch_a
    iget-object p0, p0, Lc/F;->b:Lc/G;

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-boolean v1, p1, Le/d;->r:Z

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "experimental_features"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lc/G;->d:La/d;

    if-eqz v0, :cond_4

    iget-boolean p1, p1, Le/d;->r:Z

    iput-boolean p1, v0, La/d;->e:Z

    :cond_4
    invoke-virtual {p0}, Lc/G;->e()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    invoke-virtual {p0}, Lc/v;->k()V

    return-void

    :pswitch_b
    iget-object p0, p0, Lc/F;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object v0, p0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hud_fps_ram"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lc/G;->e:Lc/v;

    iget-object p1, p0, Lc/v;->g:Lc/g;

    iget-object p0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {p1, p0}, Lc/g;->b(Lf/a;)V

    return-void

    :pswitch_c
    iget-object p0, p0, Lc/F;->b:Lc/G;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p1, Le/d;->r:Z

    iget-object p0, p0, Lc/G;->b:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "menu_sounds"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
