.class public final Lc/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ld/l;


# instance fields
.field public A:I

.field public B:Landroid/widget/ScrollView;

.field public final a:Lcom/d4trainer/overlay/TrainerOverlayService;

.field public final b:Landroid/view/WindowManager;

.field public final c:Lf/a;

.field public final d:La/d;

.field public final e:Le/i;

.field public final f:Lc/G;

.field public final g:Lc/g;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public final j:Ljava/util/HashSet;

.field public k:Landroid/widget/FrameLayout;

.field public l:Landroid/widget/LinearLayout;

.field public m:Lc/m;

.field public n:Lc/C;

.field public o:Lc/o;

.field public p:Lc/l;

.field public q:Lc/c;

.field public r:Landroid/widget/FrameLayout;

.field public s:Landroid/view/WindowManager$LayoutParams;

.field public t:Lc/w;

.field public u:Z

.field public v:Z

.field public w:Z

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;Landroid/view/WindowManager;Lf/a;)V
    .locals 40

    move-object/from16 v5, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    move-object/from16 v2, p3

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    const-string v0, "main"

    iput-object v0, v5, Lc/v;->h:Ljava/lang/String;

    const-string v3, ""

    iput-object v3, v5, Lc/v;->i:Ljava/lang/String;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iput-object v4, v5, Lc/v;->j:Ljava/util/HashSet;

    const/4 v4, 0x0

    iput v4, v5, Lc/v;->z:I

    iput v4, v5, Lc/v;->A:I

    iput-object v1, v5, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iput-object v6, v5, Lc/v;->b:Landroid/view/WindowManager;

    iput-object v2, v5, Lc/v;->c:Lf/a;

    new-instance v4, La/d;

    invoke-direct {v4, v1}, La/d;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    iput-object v4, v5, Lc/v;->d:La/d;

    new-instance v7, Le/i;

    invoke-direct {v7}, Le/i;-><init>()V

    new-instance v8, Le/l;

    const-string v9, "D4 TRAINER"

    const/4 v10, 0x0

    invoke-direct {v8, v0, v9, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v7, Le/i;->a:Ljava/util/LinkedHashMap;

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "Players"

    const-string v11, "players"

    invoke-direct {v8, v11, v10, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "player_ops"

    const-string v12, "Player Options"

    invoke-direct {v8, v10, v12, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v12, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v12, "Model Changer"

    const-string v13, "player_model"

    invoke-direct {v8, v13, v12, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v12, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v12, "player_bodyguard"

    const-string v14, "Bodyguard"

    invoke-direct {v8, v12, v14, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v12, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v12, "player_wardrobe"

    const-string v14, "Wardrobe"

    invoke-direct {v8, v12, v14, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v12, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v12, "player_anims"

    const-string v14, "Animations"

    invoke-direct {v8, v12, v14, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "Vehicle Options"

    const-string v12, "vehicle_ops"

    invoke-direct {v8, v12, v10, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "Vehicle Spawner"

    const-string v14, "veh_spawner"

    invoke-direct {v8, v14, v10, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_spawn_settings"

    const-string v15, "Spawn Settings"

    invoke-direct {v8, v10, v15, v14}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_customs"

    const-string v15, "D4 Customs"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_weapons"

    const-string v15, "Vehicle Weapons"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_multipliers"

    const-string v15, "Vehicle Multipliers"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_speedos"

    const-string v15, "Speedometers"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_neons"

    const-string v15, "Multi-Platform Neons"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_pv"

    const-string v15, "PV Options"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_autodrive"

    const-string v15, "Auto Drive"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_slam"

    const-string v15, "Slam It"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "veh_opacity"

    const-string v15, "Opacity (Local)"

    invoke-direct {v8, v10, v15, v12}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v10, "teleport_ops"

    const-string v15, "Teleport Options"

    invoke-direct {v8, v10, v15, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v15, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v15, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Le/l;

    const-string v15, "tp_landmarks"

    const-string v1, "Landmarks & Interiors"

    invoke-direct {v8, v15, v1, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v8, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v8, "tp_custom"

    const-string v15, "Custom Coordinates"

    invoke-direct {v1, v8, v15, v10}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v8, "Weapon Options"

    const-string v10, "weapon_ops"

    invoke-direct {v1, v10, v8, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v8, "weather_ops"

    const-string v15, "Weather Options"

    invoke-direct {v1, v8, v15, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v8, "time_ops"

    const-string v15, "Time Options"

    invoke-direct {v1, v8, v15, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v15, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v15, "time_clock"

    const-string v2, "Clock (System Time)"

    invoke-direct {v1, v15, v2, v8}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v2, "spooner_ops"

    const-string v8, "Object Spooner"

    invoke-direct {v1, v2, v8, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v8, "spooner_settings"

    const-string v15, "Spooner Settings"

    invoke-direct {v1, v8, v15, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v2, "misc_ops"

    const-string v8, "Misc Options"

    invoke-direct {v1, v2, v8, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v8, "misc_hud"

    const-string v15, "HUD Options"

    invoke-direct {v1, v8, v15, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Le/l;

    const-string v2, "settings"

    const-string v8, "Settings"

    invoke-direct {v1, v2, v8, v0}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_themes"

    const-string v8, "Themes"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_colours"

    const-string v8, "Menu Colours"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_button"

    const-string v8, "Button Appearance"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_position"

    const-string v8, "Menu Position"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_toggle"

    const-string v8, "D4T Toggle Appearance"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_nav"

    const-string v8, "Navigation & Layout"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_io"

    const-string v8, "Theme Import / Export"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Le/l;

    const-string v1, "settings_about"

    const-string v8, "About D4 TRAINER"

    invoke-direct {v0, v1, v8, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Le/l;->a:Ljava/lang/String;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v19, Le/j;->c:Le/j;

    const-string v18, "players"

    const-string v20, "Main > Players"

    const-string v15, "main_players"

    const-string v16, "main"

    const-string v17, "Players"

    const-string v21, "Multiplayer session player list (disabled: single-player offline only)."

    const-string v22, "online multiplayer players"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    move-object/from16 v1, v19

    nop

    nop

    nop

    sget-object v19, Le/j;->b:Le/j;

    const-string v18, "player_ops"

    const-string v20, "Main > Player Options"

    const-string v15, "main_player"

    const-string v16, "main"

    const-string v17, "Player Options"

    const-string v21, "Health, invincibility, wanted level, movement, wardrobe, models & animations."

    const-string v22, "self player god mode health wanted"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "vehicle_ops"

    const-string v20, "Main > Vehicle Options"

    const-string v15, "main_vehicle"

    const-string v16, "main"

    const-string v17, "Vehicle Options"

    const-string v21, "Vehicle spawner, customs, repair, invincibility, handling & spawn settings."

    const-string v22, "car vehicle spawn repair customs"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "teleport_ops"

    const-string v20, "Main > Teleport Options"

    const-string v15, "main_teleport"

    const-string v16, "main"

    const-string v17, "Teleport Options"

    const-string v21, "Warp to waypoint, mission objective, landmarks, or custom XYZ coordinates."

    const-string v22, "teleport warp waypoint coords"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "weapon_ops"

    const-string v20, "Main > Weapon Options"

    const-string v15, "main_weapon"

    const-string v16, "main"

    const-string v17, "Weapon Options"

    const-string v21, "Give/remove weapons, infinite ammo, explosive rounds & special guns."

    const-string v22, "guns ammo weapons combat"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "weather_ops"

    const-string v20, "Main > Weather Options"

    const-string v15, "main_weather"

    const-string v16, "main"

    const-string v17, "Weather Options"

    const-string v21, "Weather presets, snow, wind speed, waves, rain puddles & world gravity."

    const-string v22, "weather rain snow gravity wind"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "time_ops"

    const-string v20, "Main > Time Options"

    const-string v15, "main_time"

    const-string v16, "main"

    const-string v17, "Time Options"

    const-string v21, "System clock overlay (Class A) plus in-game time, pause & world speed."

    const-string v22, "time clock hour slowmo"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "spooner_ops"

    const-string v20, "Main > Object Spooner"

    const-string v15, "main_spooner"

    const-string v16, "main"

    const-string v17, "Object Spooner"

    const-string v21, "Spawn, move, attach and manage props/peds/vehicles plus Spooner settings."

    const-string v22, "spooner objects props map editor"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "misc_ops"

    const-string v20, "Main > Misc Options"

    const-string v15, "main_misc"

    const-string v16, "main"

    const-string v17, "Misc Options"

    const-string v21, "HUD FPS/RAM overlay (Class A), FreeCam, blackout, traffic density & camera tools."

    const-string v22, "misc hud fps ram freecam blackout"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    sget-object v24, Le/j;->a:Le/j;

    const-string v23, "settings"

    const-string v25, "Main > Settings"

    const-string v20, "main_settings"

    const-string v21, "main"

    const-string v22, "Settings"

    const-string v26, "Themes, colors, transparency, UI scale, D4T toggle, navigation, search & About."

    const-string v27, "settings theme color scale position search"

    invoke-static/range {v20 .. v27}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    const-string v18, "player_model"

    const-string v20, "Main > Player Options > Model Changer"

    const-string v15, "pl_model"

    const-string v16, "player_ops"

    const-string v17, "Model Changer"

    const-string v21, "Change player ped model (Story, Animals, Ambient, Custom)."

    const-string v22, "skin model ped"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "player_bodyguard"

    const-string v20, "Main > Player Options > Bodyguard"

    const-string v15, "pl_bodyguard"

    const-string v16, "player_ops"

    const-string v17, "Bodyguard"

    const-string v21, "Spawn and manage loyal bodyguards that follow and protect you."

    const-string v22, "bodyguard guard squad ped spawn"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "player_wardrobe"

    const-string v20, "Main > Player Options > Wardrobe"

    const-string v15, "pl_wardrobe"

    const-string v16, "player_ops"

    const-string v17, "Wardrobe"

    const-string v21, "Customize ped clothing, accessories, decals and outfits."

    const-string v22, "clothes outfit wardrobe"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "player_anims"

    const-string v20, "Main > Player Options > Animations"

    const-string v15, "pl_anims"

    const-string v16, "player_ops"

    const-string v17, "Animations"

    const-string v21, "Play or stop ped animations and scenarios."

    const-string v22, "animation dance scenario"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    move-object/from16 v1, v19

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Replenish Player"

    const-string v18, "Main > Player Options > Replenish Player"

    const-string v15, "pl_replenish"

    const-string v16, "player_ops"

    const-string v19, "Restore health, armour, stamina and clean ped decals."

    const-string v20, "heal health armour full"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Gradually regenerates health while taking cover."

    const-string v20, "cover heal regen"

    const/16 v21, 0x3

    const-string v15, "pl_refill_cover"

    const-string v16, "player_ops"

    const-string v17, "Refill Health When In Cover"

    const-string v18, "Main > Player Options > Refill Health When In Cover"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Prevents all health damage and death (God Mode)."

    const-string v20, "god mode invincible immortal"

    const/16 v21, 0x2

    const-string v15, "pl_god"

    const-string v16, "player_ops"

    const-string v17, "Invincibility"

    const-string v18, "Main > Player Options > Invincibility"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Invisibility"

    const-string v19, "Makes the player character locally invisible."

    const-string v15, "pl_invis"

    const-string v16, "player_ops"

    const-string v17, "Invisibility"

    const-string v20, "invisible ghost hide"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > No Ragdoll"

    const-string v19, "Prevents player ped from falling into ragdoll physics."

    const-string v15, "pl_noragdoll"

    const-string v16, "player_ops"

    const-string v17, "No Ragdoll"

    const-string v20, "ragdoll stumble fall"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Seatbelt"

    const-string v19, "Prevents ejection through windshields or off motorcycles."

    const-string v15, "pl_seatbelt"

    const-string v16, "player_ops"

    const-string v17, "Seatbelt"

    const-string v20, "seatbelt crash bike"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Unlimited Special Ability (SP)"

    const-string v19, "Keeps Michael/Franklin/Trevor special bar full."

    const/16 v21, 0x3

    const-string v15, "pl_special"

    const-string v16, "player_ops"

    const-string v17, "Unlimited Special Ability (SP)"

    const-string v20, "special ability meter"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Auto-Clean"

    const-string v19, "Automatically cleans blood, dirt and wetness."

    const-string v15, "pl_autoclean"

    const-string v16, "player_ops"

    const-string v17, "Auto-Clean"

    const-string v20, "clean blood dirt"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Super Run"

    const-string v19, "Significantly increases running sprint speed."

    const-string v15, "pl_superrun"

    const-string v16, "player_ops"

    const-string v17, "Super Run"

    const-string v20, "fast run speed sprint"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Super Jump"

    const-string v19, "Enables super-height jumping every frame."

    const-string v15, "pl_superjump"

    const-string v16, "player_ops"

    const-string v17, "Super Jump"

    const-string v20, "super jump high leap"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Walk underwater"

    const-string v19, "Walk normally on the seabed with infinite oxygen."

    const/16 v21, 0x2

    const-string v15, "pl_underwater"

    const-string v16, "player_ops"

    const-string v17, "Walk underwater"

    const-string v20, "underwater swim breath"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v0, "Push Out"

    const-string v2, "Destroy"

    const-string v8, "Off"

    filled-new-array {v8, v0, v2}, [Ljava/lang/String;

    move-result-object v21

    const-string v17, "Forcefield"

    const-string v20, "forcefield push repel"

    const-string v15, "pl_forcefield"

    const-string v16, "player_ops"

    const-string v18, "Main > Player Options > Forcefield"

    const-string v19, "Pushes or destroys nearby entities around the player."

    invoke-static/range {v15 .. v21}, La/i;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Ignored By Everyone"

    const-string v19, "Police, hostile NPCs and pedestrians ignore the player."

    const/16 v21, 0x2

    const-string v15, "pl_ignored"

    const-string v16, "player_ops"

    const-string v17, "Ignored By Everyone"

    const-string v20, "ignored stealth police"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v27, "Wanted Level"

    const-string v28, "Main > Player Options > Wanted Level"

    const-wide/high16 v33, 0x4014000000000000L    # 5.0

    const-wide/high16 v35, 0x3ff0000000000000L    # 1.0

    const/16 v37, 0x0

    const-wide/16 v38, 0x0

    const-wide/16 v31, 0x0

    const-string v25, "pl_wanted"

    const-string v26, "player_ops"

    const-string v29, "Set active police wanted star level (0-5)."

    const-string v30, "wanted stars police cops"

    invoke-static/range {v25 .. v39}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Freeze Wanted Level"

    const-string v19, "Locks wanted stars at their current level."

    const/16 v21, 0x3

    const-string v15, "pl_freeze_wanted"

    const-string v16, "player_ops"

    const-string v17, "Freeze Wanted Level"

    const-string v20, "freeze wanted stars"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Never Wanted"

    const-string v19, "Prevents gaining any wanted stars."

    const/16 v21, 0x2

    const-string v15, "pl_never_wanted"

    const-string v16, "player_ops"

    const-string v17, "Never Wanted"

    const-string v20, "never wanted no cops"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Burn Mode"

    const-string v19, "Sets player ped visually on fire."

    const-string v15, "pl_burn"

    const-string v16, "player_ops"

    const-string v17, "Burn Mode"

    const-string v20, "fire burn flames"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v27, "Movement Speed (Alt)"

    const-string v28, "Main > Player Options > Movement Speed (Alt)"

    const-wide v33, 0x3ff7d70a3d70a3d7L    # 1.49

    const-wide v35, 0x3fa999999999999aL    # 0.05

    const/16 v37, 0x2

    const-wide/high16 v38, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v31, 0x3ff0000000000000L    # 1.0

    const-string v25, "pl_movespeed"

    const-string v26, "player_ops"

    const-string v29, "Run and swim speed multiplier."

    const-string v30, "run speed multiplier"

    invoke-static/range {v25 .. v39}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v27, "Sweat Level"

    const-string v28, "Main > Player Options > Sweat Level"

    const-wide/high16 v33, 0x4059000000000000L    # 100.0

    const-wide/high16 v35, 0x4014000000000000L    # 5.0

    const/16 v37, 0x0

    const-wide/16 v38, 0x0

    const-wide/16 v31, 0x0

    const-string v25, "pl_sweat"

    const-string v26, "player_ops"

    const-string v29, "Adjust ped sweat level (0-100)."

    const-string v30, "sweat wet"

    invoke-static/range {v25 .. v39}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v27, "Noise Level"

    const-string v28, "Main > Player Options > Noise Level"

    const-wide/high16 v33, 0x4014000000000000L    # 5.0

    const-wide v35, 0x3fb999999999999aL    # 0.1

    const/16 v37, 0x2

    const-wide/high16 v38, 0x3ff0000000000000L    # 1.0

    const-string v25, "pl_noise"

    const-string v26, "player_ops"

    const-string v29, "Player stealth noise multiplier."

    const-string v30, "noise stealth"

    invoke-static/range {v25 .. v39}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Player Options > Collision"

    const-string v19, "Toggles player ped physical world collision."

    const-string v15, "pl_collision"

    const-string v16, "player_ops"

    const-string v17, "Collision"

    const-string v20, "collision noclip"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Randomize Ped Variation"

    const-string v18, "Main > Player Options > Model Changer > Randomize Ped Variation"

    const-string v15, "pl_model_rand"

    const-string v16, "player_model"

    const-string v19, "Randomizes current ped appearance."

    const-string v20, "random skin"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    new-instance v0, Le/b;

    const-string v2, "pl_model_input"

    const-string v9, "Input Model"

    const/4 v11, 0x7

    invoke-direct {v0, v2, v13, v9, v11}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Le/b;->a(Le/j;)V

    const-string v2, "Main > Player Options > Model Changer > Input Model"

    iput-object v2, v0, Le/b;->e:Ljava/lang/String;

    const-string v2, "Enter ped model name (e.g. player_zero, a_c_chop)."

    iput-object v2, v0, Le/b;->h:Ljava/lang/String;

    const-string v2, "model hash input"

    iput-object v2, v0, Le/b;->i:Ljava/lang/String;

    iput-object v3, v0, Le/b;->u:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v7, v2}, Le/i;->h(Le/d;)V

    const-string v17, "Random Components"

    const-string v18, "Main > Player Options > Wardrobe > Random Components"

    const-string v15, "pl_ward_rand"

    const-string v16, "player_wardrobe"

    const-string v19, "Randomizes all wearable clothing components."

    const-string v20, "random outfit"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Default Components"

    const-string v18, "Main > Player Options > Wardrobe > Default Components"

    const-string v15, "pl_ward_def"

    const-string v16, "player_wardrobe"

    const-string v19, "Resets ped clothing to default."

    const-string v20, "reset outfit"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Stop Animation"

    const-string v18, "Main > Player Options > Animations > Stop Animation"

    const-string v15, "pl_anim_stop"

    const-string v16, "player_anims"

    const-string v19, "Immediately clears current animation tasks."

    const-string v20, "stop anim clear"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Teleport Into Closest Vehicle"

    const-string v18, "Main > Vehicle Options > Teleport Into Closest Vehicle"

    const-string v15, "veh_tp_closest"

    const-string v16, "vehicle_ops"

    const-string v19, "Warps player into the driver seat of the nearest vehicle."

    const-string v20, "closest car enter warp"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_spawner"

    const-string v20, "Main > Vehicle Options > Vehicle Spawner"

    const-string v15, "veh_spawner"

    const-string v16, "vehicle_ops"

    const-string v17, "Vehicle Spawner"

    const-string v21, "Spawn vehicles by class or configure Spawn Settings (Class A)."

    const-string v22, "spawn car plane helicopter"

    move-object/from16 v19, v1

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_customs"

    const-string v20, "Main > Vehicle Options > D4 Customs"

    const-string v15, "veh_customs"

    const-string v16, "vehicle_ops"

    const-string v17, "D4 Customs"

    const-string v21, "Auto-upgrade, performance mods, paints, wheels, windows & doors."

    const-string v22, "lsc customs upgrade tune paint"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_weapons"

    const-string v20, "Main > Vehicle Options > Vehicle Weapons"

    const-string v15, "veh_weapons"

    const-string v16, "vehicle_ops"

    const-string v17, "Vehicle Weapons"

    const-string v21, "Fire rockets, bullets or flares from your current vehicle."

    const-string v22, "vehicle rockets guns"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_multipliers"

    const-string v20, "Main > Vehicle Options > Vehicle Multipliers"

    const-string v15, "veh_multipliers"

    const-string v16, "vehicle_ops"

    const-string v17, "Vehicle Multipliers"

    const-string v21, "Boost acceleration, braking/reverse and traction."

    const-string v22, "acceleration torque speed multiplier"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_speedos"

    const-string v20, "Main > Vehicle Options > Speedometers"

    const-string v15, "veh_speedos"

    const-string v16, "vehicle_ops"

    const-string v17, "Speedometers"

    const-string v21, "Configure minimalist speedometer overlay, unit and screen position."

    const-string v22, "speedometer mph kmh"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_neons"

    const-string v20, "Main > Vehicle Options > Multi-Platform Neons"

    const-string v15, "veh_neons"

    const-string v16, "vehicle_ops"

    const-string v17, "Multi-Platform Neons"

    const-string v21, "Underglow neon lighting, intensity and RGB colors."

    const-string v22, "neon underglow lights"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_pv"

    const-string v20, "Main > Vehicle Options > PV Options"

    const-string v15, "veh_pv"

    const-string v16, "vehicle_ops"

    const-string v17, "PV Options"

    const-string v21, "Remember a personal vehicle and teleport to/from it."

    const-string v22, "personal vehicle summon"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_autodrive"

    const-string v20, "Main > Vehicle Options > Auto Drive"

    const-string v15, "veh_autodrive"

    const-string v16, "vehicle_ops"

    const-string v17, "Auto Drive"

    const-string v21, "AI chauffeur driving to active map waypoint."

    const-string v22, "auto drive autopilot waypoint"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_slam"

    const-string v20, "Main > Vehicle Options > Slam It (Increase downforce.)"

    const-string v15, "veh_slam"

    const-string v16, "vehicle_ops"

    const-string v17, "Slam It (Increase downforce.)"

    const-string v21, "Increase downforce and lower suspension stance."

    const-string v22, "slam stance downforce"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "veh_opacity"

    const-string v20, "Main > Vehicle Options > Opacity (Local)"

    const-string v15, "veh_opacity"

    const-string v16, "vehicle_ops"

    const-string v17, "Opacity (Local)"

    const-string v21, "Set local vehicle alpha transparency (0-255)."

    const-string v22, "vehicle alpha opacity"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v27, "Damage & Defense"

    const-string v28, "Main > Vehicle Options > Damage & Defense"

    const-wide/high16 v33, 0x4024000000000000L    # 10.0

    const-wide/high16 v35, 0x3fd0000000000000L    # 0.25

    const/16 v37, 0x2

    const-wide/high16 v38, 0x3ff0000000000000L    # 1.0

    const-wide/16 v31, 0x0

    const-string v25, "veh_damage"

    const-string v26, "vehicle_ops"

    const-string v29, "Vehicle damage resistance multiplier."

    const-string v30, "damage defense armor"

    invoke-static/range {v25 .. v39}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Keeps current vehicle indestructible with bulletproof tyres."

    const-string v20, "vehicle god mode invincible"

    const/16 v21, 0x3

    const-string v15, "veh_god"

    const-string v16, "vehicle_ops"

    const-string v17, "Invincibility (Looped)"

    const-string v18, "Main > Vehicle Options > Invincibility (Looped)"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Makes current vehicle locally invisible."

    const-string v20, "invisible car"

    const/16 v21, 0x2

    const-string v15, "veh_invis"

    const-string v16, "vehicle_ops"

    const-string v17, "Invisibility"

    const-string v18, "Main > Vehicle Options > Invisibility"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v0, "Fix Only"

    const-string v2, "Wash Only"

    const-string v13, "Fix & Wash"

    filled-new-array {v13, v0, v2}, [Ljava/lang/String;

    move-result-object v21

    const-string v17, "Fix & Wash"

    const-string v20, "repair fix wash clean"

    const-string v15, "veh_fix_wash"

    const-string v16, "vehicle_ops"

    const-string v18, "Main > Vehicle Options > Fix & Wash"

    const-string v19, "Repair vehicle body/engine and wash off dirt."

    invoke-static/range {v15 .. v21}, La/i;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Auto-Repair"

    const-string v19, "Automatically repairs vehicle whenever damaged."

    const/16 v21, 0x3

    const-string v15, "veh_autorepair"

    const-string v16, "vehicle_ops"

    const-string v17, "Auto-Repair"

    const-string v20, "auto repair fix"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Auto-Flip"

    const-string v19, "Automatically rights vehicle when flipped upside down."

    const-string v15, "veh_autoflip"

    const-string v16, "vehicle_ops"

    const-string v17, "Auto-Flip"

    const-string v20, "auto flip upright"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Keep Engine & Lights On"

    const-string v19, "Leaves engine and headlights running when exiting."

    const/16 v21, 0x2

    const-string v15, "veh_keep_engine"

    const-string v16, "vehicle_ops"

    const-string v17, "Keep Engine & Lights On"

    const-string v20, "engine lights stay on"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Kill Engine"

    const-string v18, "Main > Vehicle Options > Kill Engine"

    const-string v15, "veh_kill_engine"

    const-string v16, "vehicle_ops"

    const-string v19, "Immediately shuts off the current vehicle engine."

    const-string v20, "kill stop engine"

    invoke-static/range {v15 .. v20}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Rainbow Mode"

    const-string v19, "Continuously cycles primary and secondary paint hues."

    const/16 v21, 0x3

    const-string v15, "veh_rainbow"

    const-string v16, "vehicle_ops"

    const-string v17, "Rainbow Mode"

    const-string v20, "rainbow color car"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Slidy Tyres"

    const-string v19, "Reduces tyre traction for easy drifting."

    const/16 v21, 0x2

    const-string v15, "veh_slidy"

    const-string v16, "vehicle_ops"

    const-string v17, "Slidy Tyres"

    const-string v20, "drift slidy tyres"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Cruise Control"

    const-string v19, "Holds current forward speed automatically."

    const/16 v21, 0x3

    const-string v15, "veh_cruise"

    const-string v16, "vehicle_ops"

    const-string v17, "Cruise Control"

    const-string v20, "cruise control speed"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Tow Mode (ALPHA)"

    const-string v19, "Tows nearby vehicles behind current vehicle."

    const-string v15, "veh_tow"

    const-string v16, "vehicle_ops"

    const-string v17, "Tow Mode (ALPHA)"

    const-string v20, "tow truck"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Race Boost On Horn"

    const-string v19, "Applies forward speed boost when pressing horn."

    const-string v15, "veh_horn_boost"

    const-string v16, "vehicle_ops"

    const-string v17, "Race Boost On Horn"

    const-string v20, "horn boost turbo"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Infinite Native Boost"

    const-string v19, "Unlimited rocket boost for Rocket Voltic / Oppressor."

    const-string v15, "veh_inf_boost"

    const-string v16, "vehicle_ops"

    const-string v17, "Infinite Native Boost"

    const-string v20, "rocket boost oppressor"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > SuprKar Mode"

    const-string v19, "Extra traction, boost and braking responsiveness."

    const-string v15, "veh_supercar"

    const-string v16, "vehicle_ops"

    const-string v17, "SuprKar Mode"

    const-string v20, "supercar handling"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Fly Mode"

    const-string v19, "Allows ground vehicles to fly through the air."

    const-string v15, "veh_fly"

    const-string v16, "vehicle_ops"

    const-string v17, "Fly Mode"

    const-string v20, "flying car"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Glue to Ground"

    const-string v19, "Keeps tyres planted firmly to terrain."

    const-string v15, "veh_glue"

    const-string v16, "vehicle_ops"

    const-string v17, "Glue to Ground"

    const-string v20, "glue ground grip"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v0, "Tap"

    const-string v2, "Hold"

    filled-new-array {v8, v0, v2}, [Ljava/lang/String;

    move-result-object v21

    const-string v17, "Vehicle Jump"

    const-string v20, "car jump hop"

    const-string v15, "veh_jump"

    const-string v16, "vehicle_ops"

    const-string v18, "Main > Vehicle Options > Vehicle Jump"

    const-string v19, "Launch vehicle upward on trigger."

    invoke-static/range {v15 .. v21}, La/i;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Hydraulics"

    const-string v19, "Enables bouncy lowrider suspension."

    const/16 v21, 0x2

    const-string v15, "veh_hydraulics"

    const-string v16, "vehicle_ops"

    const-string v17, "Hydraulics"

    const-string v20, "hydraulics bounce"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Drive On Water"

    const-string v19, "Drive across oceans and lakes on water surface."

    const/16 v21, 0x3

    const-string v15, "veh_water"

    const-string v16, "vehicle_ops"

    const-string v17, "Drive On Water"

    const-string v20, "drive water ocean"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Increased Mass"

    const-string v19, "Makes vehicle heavy to plow through traffic."

    const/16 v21, 0x2

    const-string v15, "veh_mass"

    const-string v16, "vehicle_ops"

    const-string v17, "Increased Mass"

    const-string v20, "heavy mass ram"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Child Locks"

    const-string v19, "Prevents occupants from exiting the vehicle."

    const-string v15, "veh_childlocks"

    const-string v16, "vehicle_ops"

    const-string v17, "Child Locks"

    const-string v20, "child locks doors"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Door Locks"

    const-string v19, "Locks vehicle doors from outside entry."

    const-string v15, "veh_doorlocks"

    const-string v16, "vehicle_ops"

    const-string v17, "Door Locks"

    const-string v20, "lock doors"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > No Gravity"

    const-string v19, "Disables gravity for the current vehicle."

    const-string v15, "veh_nograv"

    const-string v16, "vehicle_ops"

    const-string v17, "No Gravity"

    const-string v20, "no gravity float"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Freeze Vehicle"

    const-string v19, "Freezes current vehicle in place."

    const-string v15, "veh_freeze"

    const-string v16, "vehicle_ops"

    const-string v17, "Freeze Vehicle"

    const-string v20, "freeze car position"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Main > Vehicle Options > Set on Fire"

    const-string v19, "Ignites the current vehicle."

    const-string v15, "veh_fire"

    const-string v16, "vehicle_ops"

    const-string v17, "Set on Fire"

    const-string v20, "burn fire car"

    invoke-static/range {v15 .. v21}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    new-instance v0, Le/b;

    const-string v2, "veh_delete"

    const-string v13, "Delete Vehicle"

    const/16 v15, 0x9

    invoke-direct {v0, v2, v12, v13, v15}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Le/b;->a(Le/j;)V

    const-string v2, "Main > Vehicle Options > Delete Vehicle"

    iput-object v2, v0, Le/b;->e:Ljava/lang/String;

    const-string v2, "Deletes the current vehicle from the world."

    iput-object v2, v0, Le/b;->h:Ljava/lang/String;

    const-string v2, "Confirm deleting the current vehicle?"

    iput-object v2, v0, Le/b;->k:Ljava/lang/String;

    const-string v2, "delete remove car"

    iput-object v2, v0, Le/b;->i:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v7, v2}, Le/i;->h(Le/d;)V

    const-string v23, "veh_spawn_settings"

    const-string v25, "Main > Vehicle Options > Vehicle Spawner > Spawn Settings"

    const-string v20, "veh_spawn_set"

    const-string v21, "veh_spawner"

    const-string v22, "Spawn Settings"

    const-string v26, "Configure persistent default options for spawned vehicles (Class A)."

    const-string v27, "spawn settings defaults"

    invoke-static/range {v20 .. v27}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Random Vehicle"

    const-string v19, "Main > Vehicle Options > Vehicle Spawner > Random Vehicle"

    const-string v16, "veh_spawn_rand"

    const-string v17, "veh_spawner"

    const-string v20, "Spawns a random single-player vehicle."

    const-string v21, "random car"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_spawn_input"

    invoke-static {v0, v14, v9, v11, v1}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v0

    const-string v2, "Main > Vehicle Options > Vehicle Spawner > Input Model"

    iput-object v2, v0, Le/b;->e:Ljava/lang/String;

    const-string v2, "Enter vehicle model name (e.g. adder, zentorno, hydra)."

    iput-object v2, v0, Le/b;->h:Ljava/lang/String;

    const-string v2, "spawn model name"

    iput-object v2, v0, Le/b;->i:Ljava/lang/String;

    iput-object v3, v0, Le/b;->u:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v7, v2}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Vehicle Spawner > Spawn Settings > Delete Old Vehicle"

    const-string v20, "Persisted preference: delete previous vehicle before spawning."

    const/16 v22, 0x1

    const-string v16, "sp_set_del_old"

    const-string v17, "veh_spawn_settings"

    const-string v18, "Delete Old Vehicle"

    const-string v21, "delete old spawn"

    invoke-static/range {v16 .. v22}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Vehicle Spawner > Spawn Settings > Auto-Sit In Vehicle"

    const-string v20, "Persisted preference: place player directly into driver seat."

    const-string v16, "sp_set_auto_sit"

    const-string v17, "veh_spawn_settings"

    const-string v18, "Auto-Sit In Vehicle"

    const-string v21, "auto sit spawn"

    invoke-static/range {v16 .. v22}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Vehicle Spawner > Spawn Settings > Spawn Pre-Upgraded"

    const-string v20, "Persisted preference: apply max LSC performance upgrades on spawn."

    const/16 v22, 0x0

    const-string v16, "sp_set_pre_up"

    const-string v17, "veh_spawn_settings"

    const-string v18, "Spawn Pre-Upgraded"

    const-string v21, "pre upgraded max"

    invoke-static/range {v16 .. v22}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Vehicle Spawner > Spawn Settings > Spawn Invincible"

    const-string v20, "Persisted preference: spawn vehicles with invincibility enabled."

    const-string v16, "sp_set_invinc"

    const-string v17, "veh_spawn_settings"

    const-string v18, "Spawn Invincible"

    const-string v21, "spawn god mode"

    invoke-static/range {v16 .. v22}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Vehicle Spawner > Spawn Settings > Spawn Persistent"

    const-string v20, "Keep spawned vehicle locked as mission entity (OFF allows saving in garages)."

    const/16 v22, 0x0

    const-string v16, "sp_set_persist"

    const-string v17, "veh_spawn_settings"

    const-string v18, "Spawn Persistent"

    const-string v21, "spawn persistent"

    invoke-static/range {v16 .. v22}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "AUTO UPGRADE"

    const-string v19, "Main > Vehicle Options > D4 Customs > AUTO UPGRADE"

    const-string v16, "veh_cust_auto"

    const-string v17, "veh_customs"

    const-string v20, "Installs highest performance upgrades on current vehicle."

    const-string v21, "auto max upgrade"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Armour"

    const-string v19, "Main > Vehicle Options > D4 Customs > Armour"

    const-wide/high16 v24, 0x4010000000000000L    # 4.0

    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    const/16 v28, 0x0

    const-wide/high16 v29, 0x4010000000000000L    # 4.0

    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    const-string v16, "veh_cust_armor"

    const-string v17, "veh_customs"

    const-string v20, "Select vehicle armour level."

    const-string v21, "armor upgrade"

    invoke-static/range {v16 .. v30}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Engine"

    const-string v19, "Main > Vehicle Options > D4 Customs > Engine"

    const-wide/high16 v24, 0x4008000000000000L    # 3.0

    const-wide/high16 v29, 0x4008000000000000L    # 3.0

    const-string v16, "veh_cust_engine"

    const-string v17, "veh_customs"

    const-string v20, "Select engine tune level."

    const-string v21, "engine tune"

    invoke-static/range {v16 .. v30}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Turn All Off"

    const-string v19, "Main > Vehicle Options > Vehicle Weapons > Turn All Off"

    const-string v16, "veh_wpn_off"

    const-string v17, "veh_weapons"

    const-string v20, "Disables all active vehicle weapons."

    const-string v21, "disable vehicle weapons"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Acceleration"

    const-string v19, "Main > Vehicle Options > Vehicle Multipliers > Acceleration"

    const-wide/high16 v24, 0x4069000000000000L    # 200.0

    const-wide/16 v29, 0x0

    const-wide/16 v22, 0x0

    const-string v16, "veh_mult_acc"

    const-string v17, "veh_multipliers"

    const-string v20, "Engine power multiplier (0-200)."

    const-string v21, "acceleration boost"

    invoke-static/range {v16 .. v30}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Multi-Platform Neons > Toggle Neons"

    const-string v20, "Enable all 4 underglow neon bars."

    const/16 v22, 0x2

    const-string v16, "veh_neons_tog"

    const-string v17, "veh_neons"

    const-string v18, "Toggle Neons"

    const-string v21, "neon toggle"

    invoke-static/range {v16 .. v22}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Remember Vehicle"

    const-string v19, "Main > Vehicle Options > PV Options > Remember Vehicle"

    const-string v16, "veh_pv_remember"

    const-string v17, "veh_pv"

    const-string v20, "Save current vehicle handle as personal vehicle."

    const-string v21, "remember pv"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v19, "Main > Vehicle Options > Auto Drive > Go To Waypoint"

    const-string v20, "Start AI chauffeur to map waypoint."

    const/16 v22, 0x3

    const-string v16, "veh_ad_go"

    const-string v17, "veh_autodrive"

    const-string v18, "Go To Waypoint"

    const-string v21, "go waypoint drive"

    invoke-static/range {v16 .. v22}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Downforce Multiplier"

    const-string v19, "Main > Vehicle Options > Slam It > Downforce Multiplier"

    const-wide/high16 v24, 0x4014000000000000L    # 5.0

    const-wide/high16 v26, 0x3fd0000000000000L    # 0.25

    const/16 v28, 0x2

    const-wide/high16 v29, 0x3ff0000000000000L    # 1.0

    const-wide/16 v22, 0x0

    const-string v16, "veh_slam_val"

    const-string v17, "veh_slam"

    const-string v20, "Adjust downforce slam intensity."

    const-string v21, "slam downforce"

    invoke-static/range {v16 .. v30}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Alpha Level"

    const-string v19, "Main > Vehicle Options > Opacity (Local) > Alpha Level"

    const-wide v24, 0x406fe00000000000L    # 255.0

    const-wide/high16 v26, 0x4014000000000000L    # 5.0

    const/16 v28, 0x0

    const-wide v29, 0x406fe00000000000L    # 255.0

    const-string v16, "veh_op_val"

    const-string v17, "veh_opacity"

    const-string v20, "Vehicle opacity (0 invisible - 255 solid)."

    const-string v21, "vehicle opacity"

    invoke-static/range {v16 .. v30}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Forward"

    const-string v19, "Main > Teleport Options > Forward"

    const-string v16, "tp_forward"

    const-string v17, "teleport_ops"

    const-string v20, "Teleport 5 meters straight ahead."

    const-string v21, "teleport forward wall"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Waypoint"

    const-string v19, "Main > Teleport Options > Waypoint"

    const-string v16, "tp_waypoint"

    const-string v17, "teleport_ops"

    const-string v20, "Teleport player (and current vehicle) to map waypoint."

    const-string v21, "waypoint warp map"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "Mission Objective"

    const-string v19, "Main > Teleport Options > Mission Objective"

    const-string v16, "tp_objective"

    const-string v17, "teleport_ops"

    const-string v20, "Teleport to active mission objective marker."

    const-string v21, "mission objective warp"

    invoke-static/range {v16 .. v21}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v18, "tp_landmarks"

    const-string v20, "Main > Teleport Options > Ready To Go (Landmarks)"

    move v0, v15

    const-string v15, "tp_landmarks"

    const-string v16, "teleport_ops"

    const-string v17, "Ready To Go (Landmarks)"

    const-string v21, "Safehouses, Mt. Chiliad, Airport, Military Base & Interiors."

    const-string v22, "landmarks chiliad airport"

    move-object/from16 v19, v1

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v18, "tp_custom"

    const-string v20, "Main > Teleport Options > Custom Coordinates"

    const-string v15, "tp_custom"

    const-string v16, "teleport_ops"

    const-string v17, "Custom Coordinates"

    const-string v21, "Enter exact X, Y, Z coordinates to teleport."

    const-string v22, "xyz custom coords"

    invoke-static/range {v15 .. v22}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    move-object/from16 v2, v19

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Mount Chiliad Summit"

    const-string v14, "Main > Teleport Options > Landmarks > Mount Chiliad Summit"

    const-string v11, "tp_lm_chiliad"

    const-string v12, "tp_landmarks"

    const-string v15, "450.7, 5566.6, 806.2"

    const-string v16, "chiliad mountain"

    invoke-static/range {v11 .. v16}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Los Santos International Airport"

    const-string v14, "Main > Teleport Options > Landmarks > LSIA"

    const-string v11, "tp_lm_lsia"

    const-string v12, "tp_landmarks"

    const-string v15, "-1336.0, -3044.0, 13.9"

    const-string v16, "airport lsia"

    invoke-static/range {v11 .. v16}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Fort Zancudo"

    const-string v14, "Main > Teleport Options > Landmarks > Fort Zancudo"

    const-string v11, "tp_lm_zancudo"

    const-string v12, "tp_landmarks"

    const-string v15, "-2047.4, 3132.1, 32.8"

    const-string v16, "military base zancudo"

    invoke-static/range {v11 .. v16}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "X Coordinate"

    const-string v14, "Main > Teleport Options > Custom Coordinates > X"

    const-wide v19, 0x40bf400000000000L    # 8000.0

    const-wide/high16 v21, 0x4024000000000000L    # 10.0

    const/16 v23, 0x1

    const-wide/16 v24, 0x0

    const-wide v17, -0x3f40c00000000000L    # -8000.0

    const-string v11, "tp_x"

    const-string v12, "tp_custom"

    const-string v15, "Target X world coordinate."

    const-string v16, "coord x"

    invoke-static/range {v11 .. v25}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Y Coordinate"

    const-string v14, "Main > Teleport Options > Custom Coordinates > Y"

    const-string v11, "tp_y"

    const-string v12, "tp_custom"

    const-string v15, "Target Y world coordinate."

    const-string v16, "coord y"

    invoke-static/range {v11 .. v25}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Z Coordinate"

    const-string v14, "Main > Teleport Options > Custom Coordinates > Z"

    const-wide v19, 0x409f400000000000L    # 2000.0

    const-wide/high16 v21, 0x4014000000000000L    # 5.0

    const-wide/high16 v24, 0x403e000000000000L    # 30.0

    const-wide/high16 v17, -0x3f97000000000000L    # -200.0

    const-string v11, "tp_z"

    const-string v12, "tp_custom"

    const-string v15, "Target Z world elevation."

    const-string v16, "coord z"

    invoke-static/range {v11 .. v25}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Apply Teleport"

    const-string v14, "Main > Teleport Options > Custom Coordinates > Apply"

    const-string v11, "tp_apply"

    const-string v12, "tp_custom"

    const-string v15, "Warp to entered X/Y/Z coordinates."

    const-string v16, "apply teleport"

    invoke-static/range {v11 .. v16}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Give All Weapons"

    const-string v14, "Main > Weapon Options > Give All Weapons"

    const-string v11, "wpn_give_all"

    const-string v12, "weapon_ops"

    const-string v15, "Grants every single-player weapon with full ammo."

    const-string v16, "all weapons guns"

    invoke-static/range {v11 .. v16}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Give Max Ammo"

    const-string v14, "Main > Weapon Options > Give Max Ammo"

    const-string v11, "wpn_max_ammo"

    const-string v12, "weapon_ops"

    const-string v15, "Refills ammunition for all owned weapons."

    const-string v16, "max ammo refill"

    invoke-static/range {v11 .. v16}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v1, "wpn_remove_all"

    const-string v3, "Remove All Weapons"

    invoke-static {v1, v10, v3, v0, v2}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v0

    const-string v1, "Main > Weapon Options > Remove All Weapons"

    iput-object v1, v0, Le/b;->e:Ljava/lang/String;

    const-string v1, "Removes all weapons from player inventory."

    iput-object v1, v0, Le/b;->h:Ljava/lang/String;

    const-string v1, "Confirm removing all weapons from your character?"

    iput-object v1, v0, Le/b;->k:Ljava/lang/String;

    const-string v1, "remove strip weapons"

    iput-object v1, v0, Le/b;->i:Ljava/lang/String;

    new-instance v1, Le/d;

    invoke-direct {v1, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v7, v1}, Le/i;->h(Le/d;)V

    const-string v12, "Always keeps a parachute equipped."

    const-string v13, "parachute skydive"

    const/4 v14, 0x3

    const-string v8, "wpn_inf_chutes"

    const-string v9, "weapon_ops"

    const-string v10, "Infinite Parachutes"

    const-string v11, "Main > Weapon Options > Infinite Parachutes"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v12, "Shoot continuously without ever reloading."

    const-string v13, "infinite ammo no reload"

    const/4 v14, 0x2

    const-string v8, "wpn_inf_clip"

    const-string v9, "weapon_ops"

    const-string v10, "Infinite Ammo In Clip"

    const-string v11, "Main > Weapon Options > Infinite Ammo In Clip"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Explosive Melee"

    const-string v12, "Melee hits trigger explosions."

    const/4 v14, 0x3

    const-string v8, "wpn_exp_melee"

    const-string v9, "weapon_ops"

    const-string v10, "Explosive Melee"

    const-string v13, "explosive punch melee"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Explosive Ammo"

    const-string v12, "Bullets explode on impact."

    const-string v8, "wpn_exp_ammo"

    const-string v9, "weapon_ops"

    const-string v10, "Explosive Ammo"

    const-string v13, "explosive bullets ammo"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Flaming Bullets"

    const-string v12, "Bullets ignite targets on impact."

    const-string v8, "wpn_fire_ammo"

    const-string v9, "weapon_ops"

    const-string v10, "Flaming Bullets"

    const-string v13, "fire bullets incendiary"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v10, "Weapon Damage"

    const-string v11, "Main > Weapon Options > Weapon Damage"

    const-string v8, "wpn_dmg"

    const-string v9, "weapon_ops"

    const-string v12, "Player weapon damage multiplier."

    const-string v13, "damage multiplier one shot"

    const-wide v14, 0x3fb999999999999aL    # 0.1

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    const-wide/high16 v18, 0x3fe0000000000000L    # 0.5

    const/16 v20, 0x1

    const-wide/high16 v21, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v8 .. v22}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Bullet Time"

    const-string v12, "Slows time while free-aiming a weapon."

    const/4 v14, 0x3

    const-string v8, "wpn_bullet_time"

    const-string v9, "weapon_ops"

    const-string v10, "Bullet Time"

    const-string v13, "slow motion aim"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Rapid Fire"

    const-string v12, "Fires projectiles rapidly without cooldown."

    const-string v8, "wpn_rapid_fire"

    const-string v9, "weapon_ops"

    const-string v10, "Rapid Fire"

    const-string v13, "rapid fire fast shoot"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Teleport Gun"

    const-string v12, "Warps player to where bullets impact."

    const-string v8, "wpn_tp_gun"

    const-string v9, "weapon_ops"

    const-string v10, "Teleport Gun"

    const-string v13, "teleport gun warp"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v11, "Main > Weapon Options > Entity Removal Gun"

    const-string v12, "Deletes the entity hit by your weapon."

    const-string v8, "wpn_del_gun"

    const-string v9, "weapon_ops"

    const-string v10, "Entity Removal Gun"

    const-string v13, "delete gun remove"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v10, "Reset Weather"

    const-string v11, "Main > Weather Options > Reset Weather"

    const-string v8, "wth_reset"

    const-string v9, "weather_ops"

    const-string v12, "Restores dynamic natural weather progression."

    const-string v13, "reset weather clear"

    invoke-static/range {v8 .. v13}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v17, "Snow"

    const-string v18, "Blizzard"

    const-string v8, "ExtraSunny"

    const-string v9, "Clear"

    const-string v10, "Clouds"

    const-string v11, "Smog"

    const-string v12, "Foggy"

    const-string v13, "Overcast"

    const-string v14, "Rain"

    const-string v15, "Thunder"

    const-string v16, "Clearing"

    const-string v19, "Xmas"

    const-string v20, "Halloween"

    filled-new-array/range {v8 .. v20}, [Ljava/lang/String;

    move-result-object v27

    const-string v23, "Weather Type"

    const-string v26, "sunny rain thunder snow fog"

    const-string v21, "wth_preset"

    const-string v22, "weather_ops"

    const-string v24, "Main > Weather Options > Weather Type"

    const-string v25, "Override world weather immediately."

    invoke-static/range {v21 .. v27}, La/i;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v12, "Covers roads and landscape in snow."

    const-string v13, "snow ground winter"

    const/4 v14, 0x2

    const-string v8, "wth_snow"

    const-string v9, "weather_ops"

    const-string v10, "Snow On Terrain"

    const-string v11, "Main > Weather Options > Snow On Terrain"

    invoke-static/range {v8 .. v14}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v10, "Wind Speed"

    const-string v11, "Main > Weather Options > Wind Speed"

    const-wide/high16 v16, 0x4028000000000000L    # 12.0

    const-wide/high16 v18, 0x3fe0000000000000L    # 0.5

    const/16 v20, 0x2

    const-wide/high16 v21, 0x3ff0000000000000L    # 1.0

    const-wide/16 v14, 0x0

    const-string v8, "wth_wind"

    const-string v9, "weather_ops"

    const-string v12, "World wind speed intensity."

    const-string v13, "wind speed storm"

    invoke-static/range {v8 .. v22}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v10, "Ocean Wave Strength"

    const-string v11, "Main > Weather Options > Ocean Wave Strength"

    const-wide/high16 v16, 0x4024000000000000L    # 10.0

    const-wide/high16 v18, 0x3fd0000000000000L    # 0.25

    const-string v8, "wth_waves"

    const-string v9, "weather_ops"

    const-string v12, "Adjusts ocean wave height."

    const-string v13, "waves ocean water"

    invoke-static/range {v8 .. v22}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v10, "Rain Puddles Multiplier"

    const-string v11, "Main > Weather Options > Rain Puddles Multiplier"

    const-wide/high16 v16, 0x4014000000000000L    # 5.0

    const-wide v18, 0x3fb999999999999aL    # 0.1

    const-wide/16 v21, 0x0

    const-string v8, "wth_puddles"

    const-string v9, "weather_ops"

    const-string v12, "Wet ground puddle intensity."

    const-string v13, "rain puddles wet"

    invoke-static/range {v8 .. v22}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    const-string v0, "Normal"

    const-string v1, "Low"

    const-string v2, "Lower (Moon)"

    const-string v3, "Zero"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v14

    const-string v10, "Gravity Level"

    const-string v13, "gravity moon zero float"

    const-string v8, "wth_gravity"

    const-string v9, "weather_ops"

    const-string v11, "Main > Weather Options > Gravity Level"

    const-string v12, "Adjusts world physics gravity."

    invoke-static/range {v8 .. v14}, La/i;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {v7, v0}, Le/i;->h(Le/d;)V

    invoke-static {v7}, La/i;->G(Le/i;)V

    invoke-static {v7}, La/i;->E(Le/i;)V

    invoke-static {v7}, La/i;->D(Le/i;)V

    invoke-static {v7}, La/i;->F(Le/i;)V

    iput-object v7, v5, Lc/v;->e:Le/i;

    new-instance v0, Lc/G;

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object v3, v7

    invoke-direct/range {v0 .. v5}, Lc/G;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;Lf/a;Le/i;La/d;Lc/v;)V

    iput-object v0, v5, Lc/v;->f:Lc/G;

    invoke-virtual {v0}, Lc/G;->a()V

    invoke-static {v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAll(Lc/v;)V

    new-instance v0, Lc/g;

    invoke-direct {v0, v1, v6}, Lc/g;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;Landroid/view/WindowManager;)V

    iput-object v0, v5, Lc/v;->g:Lc/g;

    invoke-virtual {v0, v2}, Lc/g;->b(Lf/a;)V

    return-void
.end method

.method public static a(Lc/v;Le/h;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_0

    goto/16 :goto_f

    :cond_0
    iget-object v2, v1, Le/h;->a:Le/d;

    iget v3, v2, Le/d;->f:I

    const/16 v4, 0xb

    if-ne v3, v4, :cond_1

    goto/16 :goto_f

    :cond_1
    iget-boolean v3, v1, Le/h;->b:Z

    if-nez v3, :cond_2

    iget-object v2, v1, Le/h;->d:Ljava/lang/String;

    const-string v3, "Locked: "
    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lc/v;->w(Ljava/lang/String;)V

    iget-object v2, v0, Lc/v;->o:Lc/o;

    iget v2, v2, Lc/o;->I:I

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Lc/v;->o()V

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lc/C;->b()V

    :cond_3
    # Keep arrow navigation intact. A direct tap opens the existing number dialog.
    invoke-static {v0, v2}, Lcom/d4trainer/plus/WardrobeInput;->openWardrobeNumber(Lc/v;Le/d;)Z
    move-result v1
    if-eqz v1, :regular_action
    return-void

    :regular_action
    iget v1, v2, Le/d;->f:I

    invoke-static {v1}, Le/k;->a(I)I

    move-result v1

    sget-object v3, Le/j;->b:Le/j;

    iget-object v4, v2, Le/d;->g:Le/j;

    const/4 v5, 0x1

    const/4 v8, 0x0

    iget-object v9, v0, Lc/v;->c:Lf/a;

    iget-object v6, v2, Le/d;->b:Ljava/lang/String;

    iget-object v10, v2, Le/d;->a:Ljava/lang/String;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_e

    :pswitch_0
    iget-object v1, v2, Le/d;->w:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto/16 :goto_e

    :pswitch_1
    invoke-virtual {v9}, Lf/a;->g()Lg/a;

    move-result-object v1

    new-instance v3, Lc/j;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v2, v4}, Lc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v4, Lc/q;

    const/4 v7, 0x2

    invoke-direct {v4, v0, v7}, Lc/q;-><init>(Lc/v;I)V

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v1

    :goto_0
    iget-object v7, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v7, v1}, La/i;->h(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v10, "sans-serif"

    invoke-static {v10, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-static {v10, v8}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, v1, Lg/a;->i:I

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41880000    # 17.0f

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v9, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v2, v2, Le/d;->k:Ljava/lang/String;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v1, Lg/a;->v:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v7, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v7, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v5, v8, v6, v8, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, 0x800005

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v1}, Lg/a;->i()Z

    move-result v6

    if-eqz v6, :cond_5

    const v6, -0x1d1710

    goto :goto_1

    :cond_5
    const v6, -0xdcd4c5

    :goto_1
    iget v10, v1, Lg/a;->i:I

    const-string v11, "Cancel"
    invoke-static {v11}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11

    iget v12, v1, Lg/a;->w:I

    invoke-static {v7, v11, v6, v10, v12}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    new-instance v10, Lc/k;

    const/4 v11, 0x0

    invoke-direct {v10, v4, v11}, Lc/k;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v7, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v1, v1, Lg/a;->w:I

    const-string v2, "Confirm"
    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2

    const v4, -0x23d9da

    const/4 v6, -0x1

    invoke-static {v7, v2, v4, v6, v1}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lc/k;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lc/k;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v9, v8}, Lc/v;->v(Landroid/widget/LinearLayout;Z)V

    goto/16 :goto_e

    :pswitch_2
    invoke-virtual {v9}, Lf/a;->g()Lg/a;

    move-result-object v12

    const-string v1, "col_panel_bg"

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "tog_bg_col"

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    move v15, v8

    goto :goto_3

    :cond_7
    :goto_2
    move v15, v5

    :goto_3
    iget v1, v12, Lg/a;->h:I

    const-string v3, "col_header_text"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/high16 v4, 0x4012000000000000L    # 4.5

    if-eqz v3, :cond_8

    iget v1, v12, Lg/a;->b:I

    :goto_4
    move/from16 v16, v1

    move-wide/from16 v17, v4

    goto :goto_5

    :cond_8
    const-string v3, "col_option_text"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget v1, v12, Lg/a;->h:I

    goto :goto_4

    :cond_9
    const-string v3, "col_sel_text"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    iget v1, v12, Lg/a;->l:I

    goto :goto_4

    :cond_a
    const-string v3, "col_accent"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    iget v1, v12, Lg/a;->h:I

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    goto :goto_4

    :cond_b
    const-string v3, "tog_txt_col"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    iget v1, v12, Lg/a;->B:I

    goto :goto_4

    :cond_c
    const-wide/16 v4, 0x0

    goto :goto_4

    :goto_5
    new-instance v10, Lc/L;

    iget v14, v2, Le/d;->v:I

    new-instance v1, Lc/u;

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Lc/u;-><init>(Lc/v;Ljava/lang/Object;I)V

    iget-object v11, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-object v13, v2, Le/d;->b:Ljava/lang/String;

    move-object/from16 v19, v1

    invoke-direct/range {v10 .. v19}, Lc/L;-><init>(Landroid/content/Context;Lg/a;Ljava/lang/String;IZIDLc/u;)V

    invoke-virtual {v0, v10, v8}, Lc/v;->v(Landroid/widget/LinearLayout;Z)V

    goto/16 :goto_e

    :pswitch_3
    invoke-virtual {v9}, Lf/a;->g()Lg/a;

    move-result-object v12

    iget-object v15, v2, Le/d;->u:Ljava/lang/String;

    new-instance v1, Lc/u;

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, v3}, Lc/u;-><init>(Lc/v;Ljava/lang/Object;I)V

    iget-object v14, v2, Le/d;->h:Ljava/lang/String;

    const/16 v16, 0x0

    iget-object v11, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-object v13, v2, Le/d;->b:Ljava/lang/String;

    move-object/from16 v17, v1

    invoke-static/range {v11 .. v17}, La/i;->i(Landroid/content/Context;Lg/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLc/u;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Lc/v;->v(Landroid/widget/LinearLayout;Z)V

    goto/16 :goto_e

    :pswitch_4
    iget-object v1, v2, Le/d;->q:Ljava/util/List;

    if-ne v4, v3, :cond_10

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    move v4, v8

    goto :goto_6

    :cond_d
    const-string v3, "veh_fix_wash"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_fixwash_cyc

    iget v4, v2, Le/d;->t:I

    goto :goto_6

    :cond_fixwash_cyc
    iget v3, v2, Le/d;->t:I

    add-int/2addr v3, v5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v3, v4

    move v4, v3

    :goto_6
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    const-string v1, ""

    :goto_7
    move-object v6, v1

    goto :goto_8

    :cond_e
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_7

    :goto_8
    invoke-virtual {v0}, Lc/v;->n()I

    move-result v7

    const/4 v3, 0x3

    const/4 v5, 0x0

    iget-object v1, v0, Lc/v;->d:La/d;

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    iget-boolean v3, v1, La/c;->a:Z

    if-eqz v3, :cond_f

    invoke-virtual {v2, v4, v8}, Le/d;->d(IZ)V

    invoke-virtual {v0, v10, v4}, Lc/v;->B(Ljava/lang/String;I)V

    :cond_f
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_a

    :cond_10
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_9

    :cond_11
    iget v1, v2, Le/d;->t:I

    add-int/2addr v1, v5

    invoke-virtual {v2, v1, v5}, Le/d;->d(IZ)V

    :goto_9
    invoke-virtual {v9, v10}, Lf/a;->l(Ljava/lang/String;)V

    :goto_a
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto/16 :goto_e

    :pswitch_5
    invoke-virtual {v0, v2}, Lc/v;->m(Le/d;)V

    goto/16 :goto_e

    :pswitch_6
    if-ne v4, v3, :cond_13

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v7

    const/4 v3, 0x0

    const-string v6, ""

    iget-object v1, v0, Lc/v;->d:La/d;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    iget-boolean v2, v1, La/c;->a:Z

    if-eqz v2, :cond_12

    invoke-virtual {v9, v10}, Lf/a;->l(Ljava/lang/String;)V

    :cond_12
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_b

    :cond_13
    invoke-virtual {v9, v10}, Lf/a;->l(Ljava/lang/String;)V

    iget-object v1, v2, Le/d;->y:Le/a;

    if-eqz v1, :cond_14

    invoke-interface {v1}, Le/a;->a()V

    :cond_14
    :goto_b
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto/16 :goto_e

    :pswitch_7
    if-ne v4, v3, :cond_16

    iget-boolean v1, v2, Le/d;->r:Z

    xor-int/lit8 v4, v1, 0x1

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v7

    iget-object v1, v0, Lc/v;->d:La/d;

    const-string v6, ""

    const/4 v3, 0x1

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    iget-boolean v3, v1, La/c;->a:Z

    if-eqz v3, :cond_15

    invoke-virtual {v2, v4, v8}, Le/d;->b(ZZ)V

    invoke-virtual {v9, v10}, Lf/a;->l(Ljava/lang/String;)V

    :cond_15
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_c

    :cond_16
    iget-boolean v1, v2, Le/d;->r:Z

    xor-int/2addr v1, v5

    invoke-virtual {v2, v1, v5}, Le/d;->b(ZZ)V

    invoke-virtual {v9, v10}, Lf/a;->l(Ljava/lang/String;)V

    :goto_c
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto :goto_e

    :pswitch_8
    iget-object v1, v0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lc/C;->c()V

    :cond_17
    const-string v1, "menu_layout"

    const-string v3, "DRILLDOWN"

    invoke-virtual {v9, v1, v3}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "ACCORDION"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    move-object v3, v4

    :cond_18
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, v2, Le/d;->e:Ljava/lang/String;

    if-eqz v1, :cond_1a

    const-string v1, "main"

    iget-object v3, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    iget-object v1, v0, Lc/v;->j:Ljava/util/HashSet;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_19
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onSubmenuOpening(Lc/v;Ljava/lang/String;)V

    :goto_d
    invoke-virtual {v0, v8}, Lc/v;->q(Z)V

    goto :goto_e

    :cond_1a
    invoke-virtual {v0, v2}, Lc/v;->j(Ljava/lang/String;)V

    :cond_1b
    :goto_e
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1c

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    :cond_1c
    :goto_f
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static b(Lc/v;)V
    .locals 3

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lc/v;->i()V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->handleBackIfInlineSearchOpen(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_0_chk_q

    return-void

    :cond_0_chk_q
    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lc/C;->c()V

    iget-object p0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {p0}, Lc/C;->b()V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->collapseInlineSearch(Lc/C;)V

    return-void

    :cond_1
    const-string v0, "__favourites__"

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    const-string v0, "__recents__"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "__active__"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, v0, Le/l;->c:Ljava/lang/String;

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lc/v;->s()V

    iput-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lc/v;->q(Z)V

    return-void

    :cond_4
    :goto_0
    invoke-virtual {p0}, Lc/v;->g()V

    return-void

    :cond_5
    :goto_1
    const-string v0, "main"

    iput-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lc/v;->q(Z)V

    return-void
.end method


# virtual methods
.method public final B(Ljava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v0, p1}, Lf/a;->l(Ljava/lang/String;)V

    return-void
.end method

.method public final C(Z)V
    .locals 20

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lc/v;->u:Z

    if-eqz v1, :cond_1f

    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_1f

    iget-object v1, v0, Lc/v;->m:Lc/m;

    if-eqz v1, :cond_1f

    iget-object v1, v0, Lc/v;->p:Lc/l;

    if-nez v1, :cond_0

    goto/16 :goto_b

    :cond_0
    iget-object v1, v0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ""

    iget-object v3, v0, Lc/v;->d:La/d;

    iget-object v4, v0, Lc/v;->e:Le/i;

    const/4 v12, 0x0

    iget-object v5, v0, Lc/v;->c:Lf/a;

    if-nez v1, :cond_11

    iget-object v1, v0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v5}, Lf/a;->i()Z

    move-result v6

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_1

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto/16 :goto_5

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto/16 :goto_5

    :cond_2
    iget-object v7, v4, Le/i;->c:Ljava/util/ArrayList;

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    new-instance v7, Ljava/util/ArrayList;

    iget-object v8, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Le/d;

    new-instance v10, Le/f;

    invoke-direct {v10, v9}, Le/f;-><init>(Le/d;)V

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    iput-object v7, v4, Le/i;->c:Ljava/util/ArrayList;

    :goto_1
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v8, v4, Le/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v10, v12

    :cond_5
    :goto_2
    if-ge v10, v9, :cond_d

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Le/f;

    iget-object v13, v11, Le/f;->a:Le/d;

    iget v13, v13, Le/d;->f:I

    const/16 v14, 0xb

    if-ne v13, v14, :cond_6

    goto :goto_2

    :cond_6
    iget-object v13, v11, Le/f;->b:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    const/16 v13, 0x64

    :goto_3
    move/from16 v19, v13

    goto :goto_4

    :cond_7
    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8

    const/16 v13, 0x50

    goto :goto_3

    :cond_8
    invoke-virtual {v13, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_9

    const/16 v13, 0x3c

    goto :goto_3

    :cond_9
    iget-object v13, v11, Le/f;->c:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_a

    const/16 v13, 0x28

    goto :goto_3

    :cond_a
    iget-object v13, v11, Le/f;->d:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_b

    const/16 v13, 0x14

    goto :goto_3

    :cond_b
    move/from16 v19, v12

    :goto_4
    if-lez v19, :cond_5

    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    iget-object v14, v11, Le/f;->a:Le/d;

    invoke-virtual {v4, v14, v3, v13}, Le/i;->b(Le/d;La/d;Ljava/util/HashSet;)La/e;

    move-result-object v13

    iget-boolean v14, v13, La/e;->a:Z

    if-nez v14, :cond_c

    if-eqz v6, :cond_5

    :cond_c
    move/from16 v16, v14

    new-instance v14, Le/g;

    iget-object v15, v13, La/e;->c:Ljava/lang/String;

    iget-object v11, v11, Le/f;->a:Le/d;

    iget-boolean v13, v13, La/e;->b:Z

    move/from16 v17, v13

    move-object/from16 v18, v15

    move-object v15, v11

    invoke-direct/range {v14 .. v19}, Le/g;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_d
    new-instance v1, Le/e;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    move-object v1, v7

    :goto_5
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le/g;

    new-instance v6, Le/h;

    iget-object v7, v4, Le/g;->a:Le/d;

    iget-object v10, v4, Le/g;->d:Ljava/lang/String;

    iget-boolean v8, v4, Le/g;->b:Z

    iget-boolean v9, v4, Le/g;->c:Z

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v11}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_e
    iget-object v1, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v5}, Lf/a;->i()Z

    move-result v4

    if-eqz v4, :cond_f

    const-string v4, "No matching options found"

    goto :goto_7

    :cond_f
    const-string v4, "No matches found"

    :goto_7
    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lc/o;->p(Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v1, v3, v12, v12}, Lc/o;->q(Ljava/util/List;II)V

    invoke-virtual {v0}, Lc/v;->z()V

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_10

    iput-object v2, v1, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v1}, Lc/C;->d()V

    :cond_10
    iget-object v1, v0, Lc/v;->o:Lc/o;

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_11
    iget-object v1, v0, Lc/v;->h:Ljava/lang/String;

    const-string v6, "__favourites__"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "favourites_csv"

    invoke-virtual {v5, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lf/a;->k(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v5}, Lf/a;->i()Z

    move-result v2

    invoke-virtual {v4, v1, v3, v2}, Le/i;->d(Ljava/util/List;La/d;Z)Ljava/util/List;

    move-result-object v1

    iget-object v2, v0, Lc/v;->o:Lc/o;

    const-string v3, "Tap \u2606 next to any feature to pin it to Favourites"

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lc/o;->p(Ljava/lang/String;)V

    iget-object v2, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v2, v1, v12, v12}, Lc/o;->q(Ljava/util/List;II)V

    invoke-virtual {v0}, Lc/v;->z()V

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_12

    iput-object v6, v1, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v1}, Lc/C;->d()V

    :cond_12
    iget-object v1, v0, Lc/v;->o:Lc/o;

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_13
    iget-object v1, v0, Lc/v;->h:Ljava/lang/String;

    const-string v6, "__recents__"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->flushRecentsIfPending()V

    const-string v1, "recents_csv"

    invoke-virtual {v5, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lf/a;->k(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v5}, Lf/a;->i()Z

    move-result v2

    invoke-virtual {v4, v1, v3, v2}, Le/i;->d(Ljava/util/List;La/d;Z)Ljava/util/List;

    move-result-object v1

    iget-object v2, v0, Lc/v;->o:Lc/o;

    const-string v3, "Recently used features will appear here"

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lc/o;->p(Ljava/lang/String;)V

    iget-object v2, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v2, v1, v12, v12}, Lc/o;->q(Ljava/util/List;II)V

    invoke-virtual {v0}, Lc/v;->z()V

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_14

    iput-object v6, v1, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v1}, Lc/C;->d()V

    :cond_14
    iget-object v1, v0, Lc/v;->o:Lc/o;

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_15
    iget-object v1, v0, Lc/v;->h:Ljava/lang/String;

    const-string v6, "__active__"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15_menu

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->populateActiveCheatsView(Lc/v;)V

    return-void

    :cond_15_menu
    iget-object v1, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v4, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    const-string v6, "main"

    if-nez v1, :cond_16

    iput-object v6, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v4, v6}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    :cond_16
    if-nez v1, :cond_17

    goto/16 :goto_b

    :cond_17
    iget-object v7, v1, Le/l;->a:Ljava/lang/String;

    const-string v8, "settings_about"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_18

    iget-object v8, v0, Lc/v;->f:Lc/G;

    invoke-virtual {v8}, Lc/G;->e()V

    :cond_18
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v8, "menu_layout"

    const-string v9, "DRILLDOWN"

    invoke-virtual {v5, v8, v9}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "ACCORDION"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_19

    move-object v9, v10

    :cond_19
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1a

    if-eqz v6, :cond_1a

    invoke-virtual {v5}, Lf/a;->i()Z

    move-result v8

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    iget-object v6, v0, Lc/v;->j:Ljava/util/HashSet;

    iget-object v7, v0, Lc/v;->d:La/d;

    iget-object v5, v1, Le/l;->a:Ljava/lang/String;

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v11}, Le/i;->a(Ljava/lang/String;Ljava/util/HashSet;La/d;ZILjava/util/ArrayList;Ljava/util/HashSet;)V

    goto :goto_8

    :cond_1a
    invoke-virtual {v5}, Lf/a;->i()Z

    move-result v5

    invoke-virtual {v4, v7, v3, v5}, Le/i;->g(Ljava/lang/String;La/d;Z)Ljava/util/List;

    move-result-object v10

    :goto_8
    iget-object v3, v0, Lc/v;->o:Lc/o;

    const-string v4, "No options available in this category"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lc/o;->p(Ljava/lang/String;)V

    if-eqz p1, :cond_1b

    move v3, v12

    goto :goto_9

    :cond_1b
    iget v3, v1, Le/l;->e:I

    :goto_9
    if-eqz p1, :cond_1c

    goto :goto_a

    :cond_1c
    iget v12, v1, Le/l;->f:I

    :goto_a
    iget-object v1, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v1, v10, v3, v12}, Lc/o;->q(Ljava/util/List;II)V

    invoke-virtual {v0}, Lc/v;->z()V

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_1e

    iget-object v3, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1d

    move-object v2, v3

    :cond_1d
    iput-object v2, v1, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v1}, Lc/C;->d()V

    :cond_1e
    iget-object v1, v0, Lc/v;->o:Lc/o;

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    :cond_1f
    :goto_b
    return-void
.end method

.method public final D()V
    .locals 3

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->onMenuDestroyed(Lc/v;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/v;->u:Z

    iput-boolean v0, p0, Lc/v;->v:Z

    iput-boolean v0, p0, Lc/v;->w:Z

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    const-string v0, ""

    iput-object v0, p0, Lc/v;->i:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_0
    iget-object v0, p0, Lc/v;->m:Lc/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iput-object v1, v0, Lc/m;->p:Lc/t;

    :cond_1
    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_2

    iput-object v1, v0, Lc/C;->k:Lc/t;

    :cond_2
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_3

    iput-object v1, v0, Lc/o;->E:Lc/t;

    :cond_3
    iget-object v0, p0, Lc/v;->q:Lc/c;

    if-eqz v0, :cond_4

    iput-object v1, v0, Lc/c;->d:Lc/u;

    :cond_4
    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_5
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    iget-object v2, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-eqz v2, :cond_6

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :try_start_0
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-interface {v2, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    iput-object v1, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    iput-object v1, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lc/v;->m:Lc/m;

    iput-object v1, p0, Lc/v;->n:Lc/C;

    iput-object v1, p0, Lc/v;->o:Lc/o;

    iput-object v1, p0, Lc/v;->p:Lc/l;

    iput-object v1, p0, Lc/v;->q:Lc/c;

    iput-object v1, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    iput-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->setToggleVisible(Z)V

    const-string p0, "Menu overlay detached and views released"

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V

    return-void
.end method

.method public final E()V
    .locals 8

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result v6

    invoke-static {v3, v0}, La/i;->u(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object v5

    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v4

    invoke-virtual {v0}, Lf/a;->e()Ljava/lang/String;

    move-result-object v7

    new-instance v2, Lc/w;

    invoke-direct/range {v2 .. v7}, Lc/w;-><init>(Landroid/content/Context;Lg/a;Ld/h;ZLjava/lang/String;)V

    iput-object v2, p0, Lc/v;->t:Lc/w;

    invoke-virtual {p0}, Lc/v;->d()V

    iget-object v1, p0, Lc/v;->m:Lc/m;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v3, p0, Lc/v;->t:Lc/w;

    const-string v4, "centre_title"

    invoke-virtual {v0, v4, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v1, v3, v4}, Lc/m;->a(Lc/w;Z)V

    :cond_1
    iget-object v1, p0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_2

    iget-object v3, p0, Lc/v;->t:Lc/w;

    invoke-virtual {v1, v3}, Lc/C;->a(Lc/w;)V

    :cond_2
    iget-object v1, p0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_3

    iget-object v3, p0, Lc/v;->t:Lc/w;

    invoke-virtual {v1, v3}, Lc/o;->a(Lc/w;)V

    :cond_3
    iget-object v1, p0, Lc/v;->p:Lc/l;

    if-eqz v1, :cond_4

    iget-object v3, p0, Lc/v;->t:Lc/w;

    invoke-virtual {v1, v3}, Lc/l;->a(Lc/w;)V

    :cond_4
    iget-boolean v1, p0, Lc/v;->v:Z

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lc/v;->t(Z)V

    goto :goto_0

    :cond_5
    iget-object v1, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    invoke-virtual {p0, v5, v6}, Lc/v;->f(Ld/h;Z)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    :goto_0
    iget-object v1, p0, Lc/v;->q:Lc/c;

    if-eqz v1, :cond_8

    iget-object v3, p0, Lc/v;->t:Lc/w;

    invoke-virtual {v1, v3}, Lc/c;->a(Lc/w;)V

    iget-object v1, p0, Lc/v;->q:Lc/c;

    iget-boolean v3, p0, Lc/v;->v:Z

    if-nez v3, :cond_7

    const-string v3, "classic_nav"

    invoke-virtual {v0, v3, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_1

    :cond_7
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v5}, Lc/v;->x(Ld/h;)V

    :cond_8
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_9

    iget v1, v0, Lc/o;->I:I

    invoke-virtual {v0}, Lc/o;->k()Le/h;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lc/v;->y(ILe/h;)V

    :cond_9
    :goto_2
    return-void
.end method

.method public final F(Z)V
    .locals 5

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lc/v;->v:Z

    if-eqz p1, :cond_2

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lc/C;->b()V

    :cond_1
    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p0}, Lc/v;->i()V

    :cond_2
    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_3

    move v2, v1

    goto :goto_0

    :cond_3
    move v2, v0

    :goto_0
    iget-object v3, p0, Lc/v;->n:Lc/C;

    if-eqz v3, :cond_4

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    iget-object v3, p0, Lc/v;->o:Lc/o;

    if-eqz v3, :cond_5

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    iget-object v3, p0, Lc/v;->p:Lc/l;

    if-eqz v3, :cond_6

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    iget-object v3, p0, Lc/v;->q:Lc/c;

    if-eqz v3, :cond_8

    if-nez p1, :cond_7

    iget-object v4, p0, Lc/v;->c:Lf/a;

    const-string v2, "classic_nav"

    invoke-virtual {v4, v2, v0}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v0

    goto :goto_1

    :cond_7
    move v2, v1

    :goto_1
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    if-eqz p1, :cond_9

    iput-boolean v0, p0, Lc/v;->w:Z

    :cond_9
    invoke-virtual {p0}, Lc/v;->z()V

    invoke-virtual {p0}, Lc/v;->G()V

    :cond_a
    return-void
.end method

.method public final getClassicPad()Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lc/v;->q:Lc/c;

    return-object p0
.end method

.method public final buildActiveRow(Le/d;Ljava/util/HashSet;)Le/h;
    .locals 6

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v1, p0, Lc/v;->d:La/d;

    if-eqz v0, :cond_done

    if-eqz v1, :cond_done

    invoke-virtual {v0, p1, v1, p2}, Le/i;->b(Le/d;La/d;Ljava/util/HashSet;)La/e;

    move-result-object v0

    if-eqz v0, :cond_done

    iget-boolean v2, v0, La/e;->a:Z

    iget-object v4, v0, La/e;->c:Ljava/lang/String;

    :cond_done
    new-instance v0, Le/h;

    const/4 v5, 0x0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    return-object v0
.end method

.method public final G()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->applyMenuWindowPosition(Lc/v;)V

    return-void
.end method

.method public final H()V
    .locals 13

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->buildRootTabChips(Lc/v;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v3, 0x1

    iget-object v1, p0, Lc/v;->n:Lc/C;

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p0, :cond_b

    goto :goto_2

    :cond_b
    const-string p0, ""

    :goto_2
    iput-object p0, v1, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    iget-object v2, v1, Lc/C;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    if-eq p0, v4, :cond_c

    move p0, v3

    goto :goto_3

    :cond_c
    move p0, v5

    :goto_3
    if-nez p0, :cond_f

    move v4, v5

    :goto_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_f

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/B;

    iget-object v6, v6, Lc/B;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lc/B;

    iget-object v7, v7, Lc/B;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/B;

    iget-object v6, v6, Lc/B;->b:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lc/B;

    iget-object v7, v7, Lc/B;->b:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    goto :goto_5

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_e
    :goto_5
    move p0, v3

    :cond_f
    if-eqz p0, :cond_13

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p0, v1, Lc/C;->f:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, v1, Lc/C;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v4, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42100000    # 36.0f

    invoke-static {v4, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, v1, Lc/C;->j:Lc/w;

    if-eqz v8, :cond_10

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v4, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    iget v8, v8, Lc/w;->g:I

    sub-int/2addr v8, v9

    goto :goto_6

    :cond_10
    const/16 v8, 0x60

    :goto_6
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    move v8, v5

    :goto_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_12

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lc/B;

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v11, v9, Lc/B;->b:Ljava/lang/String;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v11, 0x11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v11, 0x42580000    # 54.0f

    invoke-static {v4, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setMinWidth(I)V

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v4, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v11, v5, v11, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v11, Lc/x;

    const/4 v12, 0x0

    invoke-direct {v11, v1, v9, v12}, Lc/x;-><init>(Lc/C;Ljava/lang/Object;I)V

    invoke-virtual {v10, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v3

    if-ge v8, v11, :cond_11

    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_11
    invoke-virtual {p0, v10, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_12
    invoke-virtual {v1}, Lc/C;->d()V

    return-void

    :cond_13
    invoke-virtual {v1}, Lc/C;->d()V

    return-void
.end method

.method public final c(ILe/h;)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v2, :cond_10

    iget-boolean v3, v2, Le/h;->b:Z

    if-nez v3, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {v0}, Lc/v;->o()V

    iget-object v5, v2, Le/h;->a:Le/d;

    iget-object v2, v5, Le/d;->g:Le/j;

    sget-object v3, Le/j;->b:Le/j;

    const/4 v4, 0x1

    iget-object v6, v5, Le/d;->q:Ljava/util/List;

    const/4 v7, 0x2

    const/4 v8, 0x5

    const/4 v9, 0x6

    const/4 v10, 0x4

    iget-object v12, v0, Lc/v;->c:Lf/a;

    iget-wide v13, v5, Le/d;->n:D

    iget v15, v5, Le/d;->f:I

    iget-object v11, v5, Le/d;->a:Ljava/lang/String;

    if-ne v2, v3, :cond_9

    if-eq v15, v10, :cond_6

    if-ne v15, v9, :cond_1

    goto :goto_1

    :cond_1
    if-ne v15, v8, :cond_3

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    iget v3, v5, Le/d;->t:I

    add-int/2addr v3, v1

    rem-int/2addr v3, v2

    add-int/2addr v3, v2

    rem-int v7, v3, v2

    const-string v1, "veh_fix_wash"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fixwash_arrow_norm

    const/4 v2, 0x0

    invoke-virtual {v5, v7, v2}, Le/d;->d(IZ)V

    invoke-virtual {v0, v11, v7}, Lc/v;->B(Ljava/lang/String;I)V

    goto :goto_2

    :cond_fixwash_arrow_norm
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v10

    const/4 v6, 0x3

    const/4 v8, 0x0

    iget-object v4, v0, Lc/v;->d:La/d;

    invoke-virtual/range {v4 .. v10}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    iget-boolean v2, v1, La/c;->a:Z

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v5, v7, v2}, Le/d;->d(IZ)V

    invoke-virtual {v0, v11, v7}, Lc/v;->B(Ljava/lang/String;I)V

    :cond_2
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    if-ne v15, v7, :cond_8

    if-lez v1, :cond_4

    move v7, v4

    goto :goto_0

    :cond_4
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v0}, Lc/v;->n()I

    move-result v10

    const/4 v6, 0x1

    const/4 v8, 0x0

    iget-object v4, v0, Lc/v;->d:La/d;

    const-string v9, ""

    invoke-virtual/range {v4 .. v10}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    iget-boolean v2, v1, La/c;->a:Z

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    invoke-virtual {v5, v7, v2}, Le/d;->b(ZZ)V

    invoke-virtual {v12, v11}, Lf/a;->l(Ljava/lang/String;)V

    :cond_5
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    :goto_1
    iget-wide v2, v5, Le/d;->s:D

    int-to-double v6, v1

    mul-double/2addr v6, v13

    add-double/2addr v6, v2

    iget-wide v1, v5, Le/d;->m:D

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    iget-wide v3, v5, Le/d;->l:D

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v7, v3

    double-to-float v8, v1

    invoke-virtual {v0}, Lc/v;->n()I

    move-result v10

    iget-object v4, v0, Lc/v;->d:La/d;

    const/4 v6, 0x2

    const-string v9, ""

    invoke-virtual/range {v4 .. v10}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v3

    iget-boolean v4, v3, La/c;->a:Z

    if-eqz v4, :cond_7

    const/4 v4, 0x0

    invoke-virtual {v5, v1, v2, v4}, Le/d;->e(DZ)V

    invoke-virtual {v12, v11}, Lf/a;->l(Ljava/lang/String;)V

    :cond_7
    iget-object v1, v3, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    :cond_8
    :goto_2
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    iget-object v1, v0, Lc/v;->o:Lc/o;

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    return-void

    :cond_9
    const/4 v2, 0x0

    if-eq v15, v10, :cond_e

    if-ne v15, v9, :cond_a

    goto :goto_4

    :cond_a
    if-ne v15, v8, :cond_c

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_3

    :cond_b
    iget v2, v5, Le/d;->t:I

    add-int/2addr v2, v1

    invoke-virtual {v5, v2, v4}, Le/d;->d(IZ)V

    :goto_3
    invoke-virtual {v12, v11}, Lf/a;->l(Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto :goto_5

    :cond_c
    if-ne v15, v7, :cond_f

    if-lez v1, :cond_d

    move v2, v4

    :cond_d
    invoke-virtual {v5, v2, v4}, Le/d;->b(ZZ)V

    invoke-virtual {v12, v11}, Lf/a;->l(Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto :goto_5

    :cond_e
    :goto_4
    iget-wide v2, v5, Le/d;->s:D

    int-to-double v6, v1

    mul-double/2addr v6, v13

    add-double/2addr v6, v2

    invoke-virtual {v5, v6, v7, v4}, Le/d;->e(DZ)V

    invoke-virtual {v12, v11}, Lf/a;->l(Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_f
    :goto_5
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_10

    iget v2, v1, Lc/o;->I:I

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc/v;->y(ILe/h;)V

    :cond_10
    :goto_6
    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lc/v;->t:Lc/w;

    if-eqz v1, :cond_0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->stylePanelContainer(Landroid/widget/LinearLayout;Lc/w;)V

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 2

    invoke-virtual {p0}, Lc/v;->E()V

    invoke-virtual {p0}, Lc/v;->G()V

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e_not_veh

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->show(Lc/v;)V

    goto :goto_0

    :cond_e_not_veh
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->show(Lc/v;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->show(Lc/v;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final f(Ld/h;Z)Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lc/v;->t:Lc/w;

    iget v1, v1, Lc/w;->d:I

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v1, 0x800033

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-object v0
.end method

.method public final g()V
    .locals 3

    iget-boolean v0, p0, Lc/v;->u:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lc/v;->s()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->setMenuOpenDirect(Z)V

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    const-string v0, "reduce_animations"

    const/4 v1, 0x0

    iget-object v2, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v2, v0, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f7851ec    # 0.97f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x6e

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lc/q;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lc/q;-><init>(Lc/v;I)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_1
    invoke-virtual {p0}, Lc/v;->h()V

    return-void
.end method

.method public final h()V
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->hide(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->hide(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->hide(Lc/v;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Lc/v;->D()V

    return-void
.end method

.method public final i()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->dismissModalDialog(Lc/v;)V

    return-void
.end method

.method public final j(Ljava/lang/String;)V
    .locals 2

    const-string v0, "__favourites__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "__recents__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "__active__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Lc/v;->s()V

    iput-object p1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onSubmenuOpening(Lc/v;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lc/v;->q(Z)V

    return-void
.end method

.method public final k()V
    .locals 1

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onMenuOpening(Lc/v;)V

    invoke-virtual {p0}, Lc/v;->p()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc/v;->q(Z)V

    :cond_0
    return-void
.end method

.method public final l()V
    .locals 1

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc/v;->e()V

    :cond_0
    return-void
.end method

.method public final m(Le/d;)V
    .locals 10

    iget-wide v0, p1, Le/d;->l:D

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Range: "
    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p1, Le/d;->m:D

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " (step "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p1, Le/d;->n:D

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v4

    invoke-virtual {p1}, Le/d;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Le/d;->p:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Lc/u;

    const/4 v0, 0x0

    invoke-direct {v9, p0, p1, v0}, Lc/u;-><init>(Lc/v;Ljava/lang/Object;I)V

    iget-object v5, p1, Le/d;->b:Ljava/lang/String;

    const/4 v8, 0x1

    iget-object v3, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static/range {v3 .. v9}, La/i;->i(Landroid/content/Context;Lg/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLc/u;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lc/v;->v(Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method public final n()I
    .locals 4

    iget-object p0, p0, Lc/v;->c:Lf/a;

    const-string v0, "spawn_delete_old"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "spawn_auto_sit"

    invoke-virtual {p0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    or-int/lit8 v0, v0, 0x2

    :cond_0
    const-string v2, "spawn_pre_upgraded"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    or-int/lit8 v0, v0, 0x4

    :cond_1
    const-string v2, "spawn_invincible"

    invoke-virtual {p0, v2, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    or-int/lit8 v0, v0, 0x8

    :cond_2
    const-string v2, "spawn_persistent"

    invoke-virtual {p0, v2, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    or-int/lit8 v0, v0, 0x10

    :cond_3
    const-string v2, "spooner_dynamic"

    invoke-virtual {p0, v2, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    or-int/lit8 v0, v0, 0x20

    :cond_4
    const-string v2, "spooner_freeze_on_move"

    invoke-virtual {p0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    or-int/lit8 v0, v0, 0x40

    :cond_5
    const-string v2, "spooner_invincible"

    invoke-virtual {p0, v2, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    or-int/lit16 v0, v0, 0x80

    :cond_6
    const-string v2, "spooner_still_peds"

    invoke-virtual {p0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_7

    or-int/lit16 p0, v0, 0x100

    return p0

    :cond_7
    return v0
.end method

.method public final o()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->performMenuFeedback(Lc/v;)V

    return-void
.end method

.method public final p()V
    .locals 0

    invoke-virtual {p0}, Lc/v;->G()V

    invoke-virtual {p0}, Lc/v;->H()V

    return-void
.end method

.method public final q(Z)V
    .locals 2

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->m:Lc/m;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_not_veh_grid

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onLeave(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->show(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_not_veh_grid
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->onLeave(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onLeave(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->show(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_1
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->onLeave(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->show(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->hide(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->hide(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->hide(Lc/v;)V

    invoke-virtual {p0, p1}, Lc/v;->C(Z)V

    :cond_3
    return-void
.end method

.method public final r(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "main"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "__favourites__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "__recents__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "__active__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x10

    if-ge v1, v3, :cond_3

    iget-object v1, p0, Lc/v;->e:Le/i;

    invoke-virtual {v1, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p1, Le/l;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object p0, p1, Le/l;->a:Ljava/lang/String;

    return-object p0

    :cond_2
    move-object p1, v1

    move v1, v2

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0

    :cond_4
    :goto_2
    return-object p1
.end method

.method public final s()V
    .locals 2

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lc/v;->o:Lc/o;

    iget v1, p0, Lc/o;->I:I

    iput v1, v0, Le/l;->e:I

    iget p0, p0, Lc/o;->L:I

    iput p0, v0, Le/l;->f:I

    :cond_1
    :goto_0
    return-void
.end method

.method public final t(Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lc/v;->F(Z)V

    invoke-static {p0, p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->onPeek(Lc/v;Z)V

    invoke-static {p0, p1}, Lcom/d4trainer/spawner/AddOnCarPanel;->onPeek(Lc/v;Z)V

    invoke-static {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onPeek(Lc/v;Z)V

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    return-void
.end method

.method public final u(Z)V
    .locals 4

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lc/v;->v:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_3

    iget-object v2, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v3, p0, Lc/v;->w:Z

    if-ne v3, p1, :cond_1

    goto :goto_1

    :cond_1
    iput-boolean p1, p0, Lc/v;->w:Z

    if-eqz p1, :cond_2

    iget p0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 p0, p0, -0x9

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 p0, 0x10

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    goto :goto_0

    :cond_2
    iget p0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 p0, p0, 0x8

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    :goto_0
    :try_start_0
    invoke-interface {v2, v0, v1}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Focus toggle failed: "
    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final v(Landroid/widget/LinearLayout;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/TrainerUiStyle;->showModalDialog(Lc/v;Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method public final w(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final x(Ld/h;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->moveClassicNavPad(Lc/v;)V

    return-void
.end method

.method public final y(ILe/h;)V
    .locals 5

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Search: "
    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Le/i;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, ""

    if-eqz p2, :cond_5

    iget-boolean v2, p2, Le/h;->b:Z

    if-nez v2, :cond_2

    iget-object p2, p2, Le/h;->d:Ljava/lang/String;

    const-string v2, "Locked: "
    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    iget-boolean v2, p2, Le/h;->c:Z

    iget-object p2, p2, Le/h;->a:Le/d;

    if-eqz v2, :cond_3

    iget-object p2, p2, Le/d;->h:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[UNVERIFIED] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object p2, p2, Le/d;->c:Ljava/lang/String;

    goto :goto_1

    :cond_4
    iget-object p2, p2, Le/d;->h:Ljava/lang/String;

    goto :goto_1

    :cond_5
    move-object p2, v1

    :goto_1
    iget-object v2, p0, Lc/v;->p:Lc/l;

    add-int/lit8 p1, p1, 0x1

    iget-object v3, p0, Lc/v;->o:Lc/o;

    iget-object v3, v3, Lc/o;->F:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object p0, p0, Lc/v;->o:Lc/o;

    iget-object v4, p0, Lc/o;->D:Lc/w;

    if-eqz v4, :cond_6

    iget-object v4, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget-object p0, p0, Lc/o;->D:Lc/w;

    iget p0, p0, Lc/w;->m:I

    :cond_6
    if-lez v3, :cond_7

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_7
    const-string p0, "0 / 0"

    :goto_2
    iput-object p0, v2, Lc/l;->g:Ljava/lang/String;

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    move-object v0, p2

    goto :goto_3

    :cond_8
    if-eqz v0, :cond_9

    goto :goto_3

    :cond_9
    move-object v0, v1

    :goto_3
    iput-object v0, v2, Lc/l;->h:Ljava/lang/String;

    invoke-virtual {v2}, Lc/l;->b()V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    :cond_a
    :goto_4
    return-void
.end method

.method public final z()V
    .locals 6

    iget-object v0, p0, Lc/v;->m:Lc/m;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lc/v;->m:Lc/m;

    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Results for \""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-boolean p0, p0, Lc/v;->v:Z

    const-string v3, "Search"
    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    invoke-virtual {v0, v3, v2, v1, p0}, Lc/m;->d(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void

    :cond_1
    const-string v0, "__favourites__"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_root_tab_hdr

    const-string v0, "__recents__"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_root_tab_hdr

    const-string v0, "__active__"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_root_tab_hdr
    iget-object v0, p0, Lc/v;->m:Lc/m;

    const-string v3, "D4 TRAINER"

    const-string v2, ""

    const/4 v1, 0x0

    iget-boolean p0, p0, Lc/v;->v:Z

    invoke-virtual {v0, v3, v2, v1, p0}, Lc/m;->d(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void

    :cond_3
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    iget-object v2, p0, Lc/v;->e:Le/i;

    invoke-virtual {v2, v0}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    const-string v3, ""

    if-nez v0, :cond_4

    iget-object v0, p0, Lc/v;->m:Lc/m;

    const/4 v1, 0x0

    iget-boolean p0, p0, Lc/v;->v:Z

    const-string v2, "D4 TRAINER"

    invoke-virtual {v0, v2, v3, v1, p0}, Lc/m;->d(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void

    :cond_4
    const-string v4, "main"

    iget-object v5, v0, Le/l;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {v2, v5}, Le/i;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_0
    iget-object v2, p0, Lc/v;->m:Lc/m;

    xor-int/2addr v1, v4

    iget-boolean p0, p0, Lc/v;->v:Z

    iget-object v0, v0, Le/l;->b:Ljava/lang/String;

    invoke-virtual {v2, v0, v3, v1, p0}, Lc/m;->d(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method
