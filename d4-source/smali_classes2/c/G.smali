.class public final Lc/G;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/d4trainer/overlay/TrainerOverlayService;

.field public final b:Lf/a;

.field public final c:Le/i;

.field public final d:La/d;

.field public final e:Lc/v;


# direct methods
.method public constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;Lf/a;Le/i;La/d;Lc/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iput-object p2, p0, Lc/G;->b:Lf/a;

    iput-object p3, p0, Lc/G;->c:Le/i;

    iput-object p4, p0, Lc/G;->d:La/d;

    iput-object p5, p0, Lc/G;->e:Lc/v;

    return-void
.end method

.method public static n(Le/d;Z)I
    .locals 3

    iget-object v0, p0, Le/d;->g:Le/j;

    sget-object v1, Le/j;->c:Le/j;

    if-ne v0, v1, :cond_0

    const/16 v0, 0x9

    return v0

    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    iget v0, p0, Le/d;->f:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    const/4 v0, 0x2

    return v0

    :cond_4
    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    const/4 v0, 0x3

    return v0

    :cond_5
    const/4 v1, 0x4

    if-eq v0, v1, :cond_6

    const/4 v1, 0x6

    if-eq v0, v1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v0, 0x4

    return v0

    :goto_0
    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    const/4 v0, 0x5

    return v0

    :cond_7
    const/16 v1, 0x8

    if-ne v0, v1, :cond_8

    const/4 v0, 0x6

    return v0

    :cond_8
    const/16 v1, 0x9

    if-ne v0, v1, :cond_9

    const/4 v0, 0x7

    return v0

    :cond_9
    const/16 v0, 0x8

    return v0
.end method


# virtual methods
.method public final a()V
    .locals 5

    invoke-virtual {p0}, Lc/G;->k()V

    new-instance v0, Lc/D;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "set_global_search"

    invoke-virtual {p0, v1, v0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    invoke-static {}, Lg/a;->d()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg/a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "theme_preset_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lc/E;

    invoke-direct {v4, p0, v2}, Lc/E;-><init>(Lc/G;Ljava/lang/Object;)V

    invoke-virtual {p0, v3, v4}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Lc/D;

    const/16 v1, 0x15

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "col_autofix_contrast"

    invoke-virtual {p0, v1, v0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "io_export_theme"

    invoke-virtual {p0, v1, v0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    new-instance v0, Lc/F;

    const/16 v1, 0xb

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "io_import_theme"

    invoke-virtual {p0, v1, v0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    new-instance v0, Lc/F;

    const/16 v1, 0xc

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "set_reset_theme"

    invoke-virtual {p0, v1, v0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    new-instance v0, Lc/F;

    const/16 v1, 0xd

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "set_reset_all"

    invoke-virtual {p0, v1, v0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    new-instance v0, Lc/F;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "set_bg_opacity"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "set_ui_scale"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x14

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "set_haptics"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "set_experimental"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "set_show_unavail"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_header_start"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_header_end"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_header_text"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_panel_bg"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_option_text"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_sel_start"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "col_sel_end"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "col_sel_text"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "col_accent"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "col_toggle_on"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "col_toggle_off"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "col_footer_start"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "btn_radius"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "btn_style"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "btn_gradients"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "pos_land_anchor"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0xb

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "pos_port_mode"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0xc

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "pos_offset_x"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0xd

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "pos_offset_y"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_size"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_shape"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_opacity"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x11

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_border_w"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x12

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_bg_col"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x13

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_txt_col"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x16

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_bdr_col"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x17

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_edge_snap"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x18

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "tog_idle_fade"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x19

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "nav_classic_pad"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x1a

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "nav_layout_mode"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x1b

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "nav_tap_outside"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x1c

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "nav_centre_title"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/D;

    const/16 v1, 0x1d

    invoke-direct {v0, p0, v1}, Lc/D;-><init>(Lc/G;I)V

    const-string v1, "nav_reduce_anim"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "nav_sounds"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "misc_hud_fps"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    new-instance v0, Lc/F;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lc/F;-><init>(Lc/G;I)V

    const-string v1, "time_clock_mode"

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    const-string v0, "sp_set_del_old"

    const-string v1, "spawn_delete_old"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sp_set_auto_sit"

    const-string v1, "spawn_auto_sit"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sp_set_pre_up"

    const-string v1, "spawn_pre_upgraded"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sp_set_invinc"

    const-string v1, "spawn_invincible"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sp_set_persist"

    const-string v1, "spawn_persistent"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "spn_set_dyn"

    const-string v1, "spooner_dynamic"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "spn_set_freeze"

    const-string v1, "spooner_freeze_on_move"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "spn_set_invinc"

    const-string v1, "spooner_invincible"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "spn_set_still"

    const-string v1, "spooner_still_peds"

    invoke-virtual {p0, v0, v1}, Lc/G;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lc/E;

    invoke-direct {v0, p0, p2}, Lc/E;-><init>(Lc/G;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    return-void
.end method

.method public final c(Ljava/lang/String;Le/a;)V
    .locals 0

    iget-object p0, p0, Lc/G;->c:Le/i;

    invoke-virtual {p0, p1}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_0

    iput-object p2, p0, Le/d;->y:Le/a;

    :cond_0
    return-void
.end method

.method public final d(Ljava/lang/String;Le/c;)V
    .locals 0

    iget-object p0, p0, Lc/G;->c:Le/i;

    invoke-virtual {p0, p1}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_0

    iput-object p2, p0, Le/d;->z:Le/c;

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 9

    iget-object v0, p0, Lc/G;->d:La/d;

    iget-boolean v1, v0, La/d;->b:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, La/d;->d:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "Fingerprinting..."

    :goto_0
    iget-object v1, p0, Lc/G;->c:Le/i;

    const-string v2, "about_build"

    invoke-virtual {v1, v2}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object v1

    const-string v2, ""

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v2

    :goto_1
    iput-object v0, v1, Le/d;->w:Ljava/lang/String;

    :cond_2
    iget-object v0, p0, Lc/G;->d:La/d;

    invoke-virtual {v0}, La/d;->d()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    const-string v0, "ONLINE BLOCKED (SP-only policy)"

    goto/16 :goto_6

    :cond_3
    iget-boolean v1, v0, La/d;->g:Z

    if-eqz v1, :cond_8

    iget-object v1, v0, La/d;->i:Ljava/lang/String;

    iget-object v0, v0, La/d;->f:Landroid/os/IBinder;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_4

    :cond_4
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    :try_start_0
    const-string v6, "com.d4trainer.IGameSession"

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v6, 0x4

    invoke-interface {v0, v6, v4, v5, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v5}, Landroid/os/Parcel;->readInt()I

    invoke-virtual {v5}, Landroid/os/Parcel;->readLong()J

    invoke-virtual {v5}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    const-string v0, "Connected"
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_5

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_6
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    const-string v0, "Bridge idle"

    goto :goto_5

    :catch_0
    :try_start_1
    const-string v0, "Bridge query failed"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_3
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_7
    :goto_4
    const-string v0, "Standby (launch Story to load libd4trainer.so in :game)"

    :goto_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " | "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_8
    const-string v0, "Launcher / Offline Standby"

    :goto_6
    iget-object v1, p0, Lc/G;->c:Le/i;

    const-string v4, "about_session"

    invoke-virtual {v1, v4}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_a

    if-eqz v0, :cond_9

    goto :goto_7

    :cond_9
    move-object v0, v2

    :goto_7
    iput-object v0, v1, Le/d;->w:Ljava/lang/String;

    :cond_a
    iget-object v0, p0, Lc/G;->c:Le/i;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {}, Le/j;->values()[Le/j;

    move-result-object v4

    array-length v5, v4

    move v6, v3

    :goto_8
    if-ge v6, v5, :cond_b

    aget-object v7, v4, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_b
    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    iget v4, v3, Le/d;->f:I

    const/16 v5, 0xb

    if-ne v4, v5, :cond_c

    goto :goto_9

    :cond_c
    iget-object v3, v3, Le/d;->g:Le/j;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_d
    sget-object v0, Le/j;->a:Le/j;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Le/j;->b:Le/j;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Le/j;->c:Le/j;

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "A:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " active | B:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " active | D:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " blocked"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lc/G;->c:Le/i;

    const-string v1, "about_caps"

    invoke-virtual {p0, v1}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_f

    if-eqz v0, :cond_e

    move-object v2, v0

    :cond_e
    iput-object v2, p0, Le/d;->w:Ljava/lang/String;

    :cond_f
    return-void
.end method

.method public final f(Ljava/lang/String;Z)V
    .locals 0

    iget-object p0, p0, Lc/G;->c:Le/i;

    invoke-virtual {p0, p1}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Le/d;->b(ZZ)V

    :cond_0
    return-void
.end method

.method public final g(ILjava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lc/G;->c:Le/i;

    invoke-virtual {p0, p2}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Le/d;->c(IZ)V

    :cond_0
    return-void
.end method

.method public final h(ILjava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lc/G;->c:Le/i;

    invoke-virtual {p0, p2}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Le/d;->d(IZ)V

    :cond_0
    return-void
.end method

.method public final i(Ljava/lang/String;D)V
    .locals 0

    iget-object p0, p0, Lc/G;->c:Le/i;

    invoke-virtual {p0, p1}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p3, p1}, Le/d;->e(DZ)V

    :cond_0
    return-void
.end method

.method public final j()V
    .locals 7

    iget-object v0, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v0

    iget v1, v0, Lg/a;->x:I

    int-to-double v1, v1

    const-string v3, "set_bg_opacity"

    invoke-virtual {p0, v3, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget v1, v0, Lg/a;->y:I

    int-to-double v1, v1

    const-string v3, "set_ui_scale"

    invoke-virtual {p0, v3, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget-object v1, p0, Lc/G;->b:Lf/a;

    const-string v2, "haptics_enabled"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "set_haptics"

    invoke-virtual {p0, v2, v1}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v1, p0, Lc/G;->b:Lf/a;

    const-string v2, "experimental_features"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v1, 0x1

    nop

    nop

    nop

    nop

    iget-object v2, p0, Lc/G;->d:La/d;

    iput-boolean v1, v2, La/d;->e:Z

    iget-object v1, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v1}, Lf/a;->i()Z

    move-result v1

    const-string v2, "set_show_unavail"

    invoke-virtual {p0, v2, v1}, Lc/G;->f(Ljava/lang/String;Z)V

    const-string v1, "col_header_start"

    iget v2, v0, Lg/a;->b:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_header_end"

    iget v2, v0, Lg/a;->c:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_header_text"

    iget v2, v0, Lg/a;->d:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_panel_bg"

    iget v2, v0, Lg/a;->h:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_option_text"

    iget v2, v0, Lg/a;->i:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_sel_start"

    iget v2, v0, Lg/a;->k:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_sel_end"

    iget v2, v0, Lg/a;->l:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_sel_text"

    iget v2, v0, Lg/a;->m:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_accent"

    iget v2, v0, Lg/a;->n:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_toggle_on"

    iget v2, v0, Lg/a;->o:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_toggle_off"

    iget v2, v0, Lg/a;->p:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "col_footer_start"

    iget v2, v0, Lg/a;->r:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    iget v1, v0, Lg/a;->w:I

    int-to-double v1, v1

    const-string v5, "btn_radius"

    invoke-virtual {p0, v5, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget v1, v0, Lg/a;->G:I

    invoke-static {v1}, Le/k;->a(I)I

    move-result v1

    const-string v2, "btn_style"

    invoke-virtual {p0, v1, v2}, Lc/G;->h(ILjava/lang/String;)V

    const-string v1, "btn_gradients"

    iget-boolean v2, v0, Lg/a;->z:Z

    invoke-virtual {p0, v1, v2}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v1, p0, Lc/G;->b:Lf/a;

    const-string v2, "landscape_anchor"

    const-string v5, "LEFT"

    invoke-virtual {v1, v2, v5}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "RIGHT"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v5, v2

    :cond_0
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "pos_land_anchor"

    invoke-virtual {p0, v1, v2}, Lc/G;->h(ILjava/lang/String;)V

    iget-object v1, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v1}, Lf/a;->e()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FULL_PANEL"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "pos_port_mode"

    invoke-virtual {p0, v1, v2}, Lc/G;->h(ILjava/lang/String;)V

    iget-object v1, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v1}, Lf/a;->c()I

    move-result v1

    int-to-double v1, v1

    const-string v5, "pos_offset_x"

    invoke-virtual {p0, v5, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget-object v1, p0, Lc/G;->b:Lf/a;

    invoke-virtual {v1}, Lf/a;->d()I

    move-result v1

    int-to-double v1, v1

    const-string v5, "pos_offset_y"

    invoke-virtual {p0, v5, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget v1, v0, Lg/a;->A:I

    int-to-double v1, v1

    const-string v5, "tog_size"

    invoke-virtual {p0, v5, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget v1, v0, Lg/a;->H:I

    invoke-static {v1}, Le/k;->a(I)I

    move-result v1

    const-string v2, "tog_shape"

    invoke-virtual {p0, v1, v2}, Lc/G;->h(ILjava/lang/String;)V

    iget v1, v0, Lg/a;->E:I

    int-to-double v1, v1

    const-string v5, "tog_opacity"

    invoke-virtual {p0, v5, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    iget v1, v0, Lg/a;->F:I

    int-to-double v1, v1

    const-string v5, "tog_border_w"

    invoke-virtual {p0, v5, v1, v2}, Lc/G;->i(Ljava/lang/String;D)V

    const-string v1, "tog_bg_col"

    iget v2, v0, Lg/a;->B:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "tog_txt_col"

    iget v2, v0, Lg/a;->C:I

    invoke-virtual {p0, v2, v1}, Lc/G;->g(ILjava/lang/String;)V

    const-string v1, "tog_bdr_col"

    iget v0, v0, Lg/a;->D:I

    invoke-virtual {p0, v0, v1}, Lc/G;->g(ILjava/lang/String;)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "edge_snap_v2"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "tog_edge_snap"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "idle_fade"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "tog_idle_fade"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "classic_nav"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "nav_classic_pad"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "menu_layout"

    const-string v2, "DRILLDOWN"

    invoke-virtual {v0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACCORDION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v2, v1

    :cond_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "nav_layout_mode"

    invoke-virtual {p0, v0, v1}, Lc/G;->h(ILjava/lang/String;)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "tap_outside_close"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "nav_tap_outside"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "centre_title"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "nav_centre_title"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "reduce_animations"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "nav_reduce_anim"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "menu_sounds"

    invoke-virtual {v0, v1, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "nav_sounds"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "hud_fps_ram"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "misc_hud_fps"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "hud_clock_mode"

    const-string v2, "OFF"

    invoke-virtual {v0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DIGITAL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "ANALOGUE"

    if-nez v5, :cond_2

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    :cond_2
    move-object v2, v0

    :cond_3
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v3

    goto :goto_0

    :cond_4
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    goto :goto_0

    :cond_5
    move v0, v4

    :goto_0
    const-string v1, "time_clock_mode"

    invoke-virtual {p0, v0, v1}, Lc/G;->h(ILjava/lang/String;)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spawn_delete_old"

    invoke-virtual {v0, v1, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "sp_set_del_old"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spawn_auto_sit"

    invoke-virtual {v0, v1, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "sp_set_auto_sit"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spawn_pre_upgraded"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "sp_set_pre_up"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spawn_invincible"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "sp_set_invinc"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spawn_persistent"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "sp_set_persist"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spooner_dynamic"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "spn_set_dyn"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spooner_freeze_on_move"

    invoke-virtual {v0, v1, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "spn_set_freeze"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spooner_invincible"

    invoke-virtual {v0, v1, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "spn_set_invinc"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "spooner_still_peds"

    invoke-virtual {v0, v1, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "spn_set_still"

    invoke-virtual {p0, v1, v0}, Lc/G;->f(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lc/G;->l()V

    return-void
.end method

.method public final k()V
    .locals 7

    new-instance v0, Le/b;

    const-string v1, "misc_hud_pos"

    const-string v2, "misc_hud"

    const-string v3, "FPS/RAM Position"

    const/4 v4, 0x5

    invoke-direct {v0, v1, v2, v3, v4}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v2, Le/j;->a:Le/j;

    invoke-virtual {v0, v2}, Le/b;->a(Le/j;)V

    const-string v2, "Main > Misc Options > HUD Options > FPS/RAM Position"

    iput-object v2, v0, Le/b;->e:Ljava/lang/String;

    const-string v2, "Select screen corner for the FPS & RAM bar (Top Right, Top Left, Bottom Left, Bottom Right)."

    iput-object v2, v0, Le/b;->h:Ljava/lang/String;

    const-string v2, "hud fps ram position corner top bottom left right"

    iput-object v2, v0, Le/b;->i:Ljava/lang/String;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "Top Right"

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-string v5, "Top Left"

    aput-object v5, v2, v4

    const/4 v4, 0x2

    const-string v5, "Bottom Left"

    aput-object v5, v2, v4

    const/4 v4, 0x3

    const-string v5, "Bottom Right"

    aput-object v5, v2, v4

    invoke-virtual {v0, v3, v2}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v2, Le/d;

    invoke-direct {v2, v0}, Le/d;-><init>(Le/b;)V

    iget-object v0, p0, Lc/G;->c:Le/i;

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    new-instance v0, Lc/E;

    const-string v2, "hud_fps_pos"

    invoke-direct {v0, p0, v2}, Lc/E;-><init>(Lc/G;Ljava/lang/Object;)V

    invoke-virtual {p0, v1, v0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    invoke-virtual {p0}, Lc/G;->o()V

    invoke-virtual {p0}, Lc/G;->m()V

    invoke-virtual {p0}, Lc/G;->p()V

    invoke-virtual {p0}, Lc/G;->j()V

    return-void
.end method

.method public final l()V
    .locals 4

    iget-object v0, p0, Lc/G;->b:Lf/a;

    const-string v1, "hud_fps_pos"

    const-string v2, "TOP_RIGHT"

    invoke-virtual {v0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOP_LEFT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "BOTTOM_LEFT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x2

    goto :goto_0

    :cond_3
    const-string v1, "BOTTOM_RIGHT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v0, 0x3

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    const-string v1, "misc_hud_pos"

    invoke-virtual {p0, v0, v1}, Lc/G;->h(ILjava/lang/String;)V

    return-void
.end method

.method public final m()V
    .locals 12

    iget-object v0, p0, Lc/G;->c:Le/i;

    iget-object v1, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/l;

    iget-object v3, v2, Le/l;->a:Ljava/lang/String;

    const-string v4, "veh_spawner"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "tp_custom"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "settings_themes"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "settings_colours"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "settings_about"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "settings_gp_guide"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "veh_speedos"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "main"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    :goto_0
    if-ge v5, v4, :cond_0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le/d;

    invoke-static {v6, v3}, Lc/G;->n(Le/d;Z)I

    move-result v7

    add-int/lit8 v8, v5, -0x1

    :goto_1
    if-ltz v8, :cond_1

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Le/d;

    invoke-static {v9, v3}, Lc/G;->n(Le/d;Z)I

    move-result v10

    if-le v10, v7, :cond_1

    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v2, v11, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, -0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v2, v8, v6}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    iput-object v1, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public final o()V
    .locals 12

    iget-object v0, p0, Lc/G;->c:Le/i;

    const-string v1, "veh_spawner"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget-object v4, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v3, "veh_spawn_set"

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "veh_spawn_rand"

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "veh_spawn_input"

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    const-string v4, "veh_spawn_settings"

    invoke-virtual {v0, v4}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v3

    if-eqz v3, :cond_1

    new-instance v5, Le/l;

    const-string v6, "Build Settings"

    invoke-direct {v5, v4, v6, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v5, Le/l;->d:Ljava/util/ArrayList;

    iget-object v3, v3, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    new-instance v3, Le/l;

    const-string v4, "veh_addons"

    const-string v5, "My Add On Cars"

    invoke-direct {v3, v4, v5, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Le/l;

    const-string v5, "veh_manage_cars"

    const-string v6, "Manage Car List"

    invoke-direct {v3, v5, v6, v4}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Le/l;

    const-string v4, "veh_categories"

    const-string v5, "Vehicle Categories"

    invoke-direct {v3, v4, v5, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryCount()I

    move-result v6

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "veh_cat_"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryName(I)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Le/l;

    invoke-direct {v8, v3, v5, v4}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    const-string v3, "veh_spawn_set"

    move-object v4, v1

    const-string v5, "Build Settings"

    const-string v6, "veh_spawn_settings"

    sget-object v7, Le/j;->a:Le/j;

    const-string v8, "Main > Vehicle Options > Vehicle Spawner > Build Settings"

    const-string v9, "Configure persistent default options for spawned vehicles (Class A)."

    const-string v10, "build spawn settings defaults"

    invoke-static/range {v3 .. v10}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v3

    invoke-virtual {v0, v3}, Le/i;->h(Le/d;)V

    const-string v3, "veh_spawn_input"

    const-string v5, "Spawn by Model Name"

    const/4 v6, 0x7

    sget-object v7, Le/j;->b:Le/j;

    invoke-static {v3, v1, v5, v6, v7}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v3

    const-string v4, "Main > Vehicle Options > Vehicle Spawner > Spawn by Model Name"

    iput-object v4, v3, Le/b;->e:Ljava/lang/String;

    const-string v4, "Enter vehicle model name (e.g. adder, zentorno, hydra)."

    iput-object v4, v3, Le/b;->h:Ljava/lang/String;

    const-string v4, "spawn model name"

    iput-object v4, v3, Le/b;->i:Ljava/lang/String;

    const-string v4, ""

    iput-object v4, v3, Le/b;->u:Ljava/lang/String;

    new-instance v4, Le/d;

    invoke-direct {v4, v3}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v4}, Le/i;->h(Le/d;)V

    const-string v3, "veh_spawn_rand"

    move-object v4, v1

    const-string v5, "Spawn Random Vehicle"

    const-string v6, "Main > Vehicle Options > Vehicle Spawner > Spawn Random Vehicle"

    const-string v7, "Spawns a random single-player vehicle."

    const-string v8, "random car vehicle"

    invoke-static/range {v3 .. v8}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v3

    invoke-virtual {v0, v3}, Le/i;->h(Le/d;)V

    const-string v3, "veh_spawn_addons"

    move-object v4, v1

    const-string v5, "My Add On Cars"

    const-string v6, "veh_addons"

    sget-object v7, Le/j;->a:Le/j;

    const-string v8, "Main > Vehicle Options > Vehicle Spawner > My Add On Cars"

    const-string v9, "Saved add-on vehicles."

    const-string v10, "my add on cars"

    invoke-static/range {v3 .. v10}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v3

    invoke-virtual {v0, v3}, Le/i;->h(Le/d;)V

    const-string v3, "veh_spawn_cats"

    move-object v4, v1

    const-string v5, "Vehicle Categories"

    const-string v6, "veh_categories"

    sget-object v7, Le/j;->a:Le/j;

    const-string v8, "Main > Vehicle Options > Vehicle Spawner > Vehicle Categories"

    const-string v9, "Browse vehicles by category."

    const-string v10, "vehicle categories"

    invoke-static/range {v3 .. v10}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v3

    invoke-virtual {v0, v3}, Le/i;->h(Le/d;)V

    return-void
.end method

.method public final p()V
    .locals 9

    iget-object v0, p0, Lc/G;->c:Le/i;

    const-string v1, "player_ops"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "pl_inject_money"

    const-string v4, "Inject Money"

    const/4 v5, 0x7

    sget-object v6, Le/j;->b:Le/j;

    invoke-static {v3, v1, v4, v5, v6}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v1

    const-string v4, "Main > Player Options > Inject Money"

    iput-object v4, v1, Le/b;->e:Ljava/lang/String;

    const-string v4, "Enter money amount to add to active character (e.g. 500000)."

    iput-object v4, v1, Le/b;->h:Ljava/lang/String;

    const-string v4, "inject money cash add"

    iput-object v4, v1, Le/b;->i:Ljava/lang/String;

    const-string v4, ""

    iput-object v4, v1, Le/b;->u:Ljava/lang/String;

    new-instance v4, Le/d;

    invoke-direct {v4, v1}, Le/d;-><init>(Le/b;)V

    iget-object v1, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Le/l;->d:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_0
    const-string v2, "time_ops"

    invoke-virtual {v0, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v8

    if-eqz v8, :cond_1

    const/4 v1, 0x4

    new-array v7, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "Morning"

    aput-object v3, v7, v1

    const/4 v1, 0x1

    const-string v3, "Noon"

    aput-object v3, v7, v1

    const/4 v1, 0x2

    const-string v3, "Afternoon"

    aput-object v3, v7, v1

    const/4 v1, 0x3

    const-string v3, "Night"

    aput-object v3, v7, v1

    const-string v1, "time_preset"

    const-string v3, "Time Settings"

    const-string v4, "Main > Time Options > Time Settings"

    const-string v5, "Set in-game time preset (Morning 06:00, Noon 12:00, Afternoon 15:00, Night 20:00)."

    const-string v6, "time settings morning noon afternoon night"

    invoke-static/range {v1 .. v7}, La/i;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;

    move-result-object v2

    iget-object v3, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v8, Le/l;->d:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_1
    const-string v1, "weather_ops"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "wth_preset"

    invoke-virtual {v0, v2}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v1, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_2
    invoke-static {v0}, Lcom/d4trainer/ext/MenuExtender;->registerExtraItems(Le/i;)V

    const/4 v1, 0x0

    iput-object v1, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void
.end method
