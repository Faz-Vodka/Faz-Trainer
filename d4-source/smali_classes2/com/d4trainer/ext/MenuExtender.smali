.class public final Lcom/d4trainer/ext/MenuExtender;
.super Ljava/lang/Object;
.source "MenuExtender.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static registerExtraItems(Le/i;)V
    .locals 7

    if-eqz p0, :cond_0

    const-string v0, "tp_lm_michael"

    const-string v1, "tp_landmarks"

    const-string v2, "Michael\'s House"

    const-string v3, "Main > Teleport Options > Landmarks > Michael\'s House"

    const-string v4, "Safehouse in Rockford Hills."

    const-string v5, "teleport landmark michael\'s house"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_franklin_hills"

    const-string v1, "tp_landmarks"

    const-string v2, "Franklin\'s House (Hills)"

    const-string v3, "Main > Teleport Options > Landmarks > Franklin\'s House (Hills)"

    const-string v4, "Safehouse in Vinewood Hills."

    const-string v5, "teleport landmark franklin\'s house (hills)"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_franklin_aunt"

    const-string v1, "tp_landmarks"

    const-string v2, "Franklin\'s House (Strawberry)"

    const-string v3, "Main > Teleport Options > Landmarks > Franklin\'s House (Strawberry)"

    const-string v4, "Safehouse on Forum Drive."

    const-string v5, "teleport landmark franklin\'s house (strawberry)"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_trevor"

    const-string v1, "tp_landmarks"

    const-string v2, "Trevor\'s Trailer"

    const-string v3, "Main > Teleport Options > Landmarks > Trevor\'s Trailer"

    const-string v4, "Safehouse in Sandy Shores."

    const-string v5, "teleport landmark trevor\'s trailer"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_mazebank"

    const-string v1, "tp_landmarks"

    const-string v2, "Maze Bank Tower Roof"

    const-string v3, "Main > Teleport Options > Landmarks > Maze Bank Tower Roof"

    const-string v4, "Helipad atop Maze Bank Tower."

    const-string v5, "teleport landmark maze bank tower roof"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_pier"

    const-string v1, "tp_landmarks"

    const-string v2, "Del Perro Pier"

    const-string v3, "Main > Teleport Options > Landmarks > Del Perro Pier"

    const-string v4, "Iconic beachfront pier."

    const-string v5, "teleport landmark del perro pier"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_vinewood"

    const-string v1, "tp_landmarks"

    const-string v2, "Vinewood Sign"

    const-string v3, "Main > Teleport Options > Landmarks > Vinewood Sign"

    const-string v4, "Hilltop overlooking Los Santos."

    const-string v5, "teleport landmark vinewood sign"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_observatory"

    const-string v1, "tp_landmarks"

    const-string v2, "Galileo Observatory"

    const-string v3, "Main > Teleport Options > Landmarks > Galileo Observatory"

    const-string v4, "Observatory courtyard above city."

    const-string v5, "teleport landmark galileo observatory"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_sandy"

    const-string v1, "tp_landmarks"

    const-string v2, "Sandy Shores Airfield"

    const-string v3, "Main > Teleport Options > Landmarks > Sandy Shores Airfield"

    const-string v4, "Desert airstrip in Blaine County."

    const-string v5, "teleport landmark sandy shores airfield"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_paleto"

    const-string v1, "tp_landmarks"

    const-string v2, "Paleto Bay"

    const-string v3, "Main > Teleport Options > Landmarks > Paleto Bay"

    const-string v4, "Northern coastal town."

    const-string v5, "teleport landmark paleto bay"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_prison"

    const-string v1, "tp_landmarks"

    const-string v2, "Bolingbroke Penitentiary"

    const-string v3, "Main > Teleport Options > Landmarks > Bolingbroke Penitentiary"

    const-string v4, "State prison yard."

    const-string v5, "teleport landmark bolingbroke penitentiary"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_altruist"

    const-string v1, "tp_landmarks"

    const-string v2, "Altruist Camp"

    const-string v3, "Main > Teleport Options > Landmarks > Altruist Camp"

    const-string v4, "Mountain compound on Mt. Chiliad."

    const-string v5, "teleport landmark altruist camp"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_stripclub"

    const-string v1, "tp_landmarks"

    const-string v2, "Vanilla Unicorn (Interior)"

    const-string v3, "Main > Teleport Options > Landmarks > Vanilla Unicorn (Interior)"

    const-string v4, "Interior club in Strawberry."

    const-string v5, "teleport landmark vanilla unicorn (interior)"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_bank"

    const-string v1, "tp_landmarks"

    const-string v2, "Pacific Standard Bank"

    const-string v3, "Main > Teleport Options > Landmarks > Pacific Standard Bank"

    const-string v4, "Bank lobby interior in Vinewood."

    const-string v5, "teleport landmark pacific standard bank"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_fib"

    const-string v1, "tp_landmarks"

    const-string v2, "FIB Building Roof"

    const-string v3, "Main > Teleport Options > Landmarks > FIB Building Roof"

    const-string v4, "Downtown FIB tower helipad."

    const-string v5, "teleport landmark fib building roof"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_humane"

    const-string v1, "tp_landmarks"

    const-string v2, "Humane Labs"

    const-string v3, "Main > Teleport Options > Landmarks > Humane Labs"

    const-string v4, "Research facility courtyard."

    const-string v5, "teleport landmark humane labs"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_lsc"

    const-string v1, "tp_landmarks"

    const-string v2, "Los Santos Customs"

    const-string v3, "Main > Teleport Options > Landmarks > Los Santos Customs"

    const-string v4, "Main Burton vehicle mod shop."

    const-string v5, "teleport landmark los santos customs"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "tp_lm_lester"

    const-string v1, "tp_landmarks"

    const-string v2, "Lester\'s House"

    const-string v3, "Main > Teleport Options > Landmarks > Lester\'s House"

    const-string v4, "El Burro Heights safehouse."

    const-string v5, "teleport landmark lester\'s house"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_pv_tp_to"

    const-string v1, "veh_pv"

    const-string v2, "Teleport Into Personal Vehicle"

    const-string v3, "Main > Vehicle Options > PV Options > Teleport Into PV"

    const-string v4, "Warp directly into your remembered personal vehicle."

    const-string v5, "pv personal vehicle teleport warp"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_pv_bring"

    const-string v1, "veh_pv"

    const-string v2, "Bring Personal Vehicle Here"

    const-string v3, "Main > Vehicle Options > PV Options > Bring PV Here"

    const-string v4, "Deliver your remembered personal vehicle right in front of you."

    const-string v5, "pv personal vehicle bring summon"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_wpn_rpg"

    const-string v1, "veh_weapons"

    const-string v2, "Vehicle Rockets (RPG)"

    const-string v3, "Main > Vehicle Options > Vehicle Weapons > Vehicle Rockets (RPG)"

    const-string v4, "Fire RPG rockets from vehicle using Horn/Aim."

    const-string v5, "vehicle weapon shoot vehicle rockets (rpg)"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_wpn_minigun"

    const-string v1, "veh_weapons"

    const-string v2, "Vehicle Minigun"

    const-string v3, "Main > Vehicle Options > Vehicle Weapons > Vehicle Minigun"

    const-string v4, "Rapid-fire minigun bullets from vehicle using Horn/Aim."

    const-string v5, "vehicle weapon shoot vehicle minigun"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_wpn_firework"

    const-string v1, "veh_weapons"

    const-string v2, "Vehicle Fireworks"

    const-string v3, "Main > Vehicle Options > Vehicle Weapons > Vehicle Fireworks"

    const-string v4, "Launch fireworks from vehicle using Horn/Aim."

    const-string v5, "vehicle weapon shoot vehicle fireworks"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_wpn_flare"

    const-string v1, "veh_weapons"

    const-string v2, "Vehicle Flares"

    const-string v3, "Main > Vehicle Options > Vehicle Weapons > Vehicle Flares"

    const-string v4, "Shoot flares from vehicle using Horn/Aim."

    const-string v5, "vehicle weapon shoot vehicle flares"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "veh_wpn_snowball"

    const-string v1, "veh_weapons"

    const-string v2, "Vehicle Snowballs"

    const-string v3, "Main > Vehicle Options > Vehicle Weapons > Vehicle Snowballs"

    const-string v4, "Throw snowballs from vehicle using Horn/Aim."

    const-string v5, "vehicle weapon shoot vehicle snowballs"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_pushups"

    const-string v1, "player_anims"

    const-string v2, "Push-Ups"

    const-string v3, "Main > Player Options > Animations > Push-Ups"

    const-string v4, "Perform push-ups in place."

    const-string v5, "animation scenario push-ups"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_situps"

    const-string v1, "player_anims"

    const-string v2, "Sit-Ups"

    const-string v3, "Main > Player Options > Animations > Sit-Ups"

    const-string v4, "Perform sit-ups in place."

    const-string v5, "animation scenario sit-ups"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_yoga"

    const-string v1, "player_anims"

    const-string v2, "Yoga"

    const-string v3, "Main > Player Options > Animations > Yoga"

    const-string v4, "Perform yoga pose in place."

    const-string v5, "animation scenario yoga"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_party"

    const-string v1, "player_anims"

    const-string v2, "Dance / Party"

    const-string v3, "Main > Player Options > Animations > Dance / Party"

    const-string v4, "Play dancing / party scenario."

    const-string v5, "animation scenario dance / party"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_guitar"

    const-string v1, "player_anims"

    const-string v2, "Play Guitar"

    const-string v3, "Main > Player Options > Animations > Play Guitar"

    const-string v4, "Play acoustic guitar scenario."

    const-string v5, "animation scenario play guitar"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_smoke"

    const-string v1, "player_anims"

    const-string v2, "Smoking"

    const-string v3, "Main > Player Options > Animations > Smoking"

    const-string v4, "Stand and smoke in place."

    const-string v5, "animation scenario smoking"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_guard"

    const-string v1, "player_anims"

    const-string v2, "Guard Stand"

    const-string v3, "Main > Player Options > Animations > Guard Stand"

    const-string v4, "Stand in security guard posture."

    const-string v5, "animation scenario guard stand"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_anim_binoc"

    const-string v1, "player_anims"

    const-string v2, "Binoculars"

    const-string v3, "Main > Player Options > Animations > Binoculars"

    const-string v4, "Look through binoculars."

    const-string v5, "animation scenario binoculars"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_michael"

    const-string v1, "player_model"

    const-string v2, "Michael (Story)"

    const-string v3, "Main > Player Options > Model Changer > Michael (Story)"

    const-string v4, "Switch player model to Michael De Santa."

    const-string v5, "model skin ped michael (story) player_zero"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_franklin"

    const-string v1, "player_model"

    const-string v2, "Franklin (Story)"

    const-string v3, "Main > Player Options > Model Changer > Franklin (Story)"

    const-string v4, "Switch player model to Franklin Clinton."

    const-string v5, "model skin ped franklin (story) player_one"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_trevor"

    const-string v1, "player_model"

    const-string v2, "Trevor (Story)"

    const-string v3, "Main > Player Options > Model Changer > Trevor (Story)"

    const-string v4, "Switch player model to Trevor Philips."

    const-string v5, "model skin ped trevor (story) player_two"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_cop"

    const-string v1, "player_model"

    const-string v2, "Police Officer"

    const-string v3, "Main > Player Options > Model Changer > Police Officer"

    const-string v4, "Switch player model to LSPD officer."

    const-string v5, "model skin ped police officer s_m_y_cop_01"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_swat"

    const-string v1, "player_model"

    const-string v2, "SWAT Operative"

    const-string v3, "Main > Player Options > Model Changer > SWAT Operative"

    const-string v4, "Switch player model to NOOSE SWAT."

    const-string v5, "model skin ped swat operative s_m_y_swat_01"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_marine"

    const-string v1, "player_model"

    const-string v2, "Army Marine"

    const-string v3, "Main > Player Options > Model Changer > Army Marine"

    const-string v4, "Switch player model to Fort Zancudo Marine."

    const-string v5, "model skin ped army marine s_m_y_marine_03"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_chop"

    const-string v1, "player_model"

    const-string v2, "Chop (Dog)"

    const-string v3, "Main > Player Options > Model Changer > Chop (Dog)"

    const-string v4, "Switch player model to Chop."

    const-string v5, "model skin ped chop (dog) a_c_chop"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_lion"

    const-string v1, "player_model"

    const-string v2, "Mountain Lion"

    const-string v3, "Main > Player Options > Model Changer > Mountain Lion"

    const-string v4, "Switch player model to Mountain Lion."

    const-string v5, "model skin ped mountain lion a_c_mtlion"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_chimp"

    const-string v1, "player_model"

    const-string v2, "Chimp"

    const-string v3, "Main > Player Options > Model Changer > Chimp"

    const-string v4, "Switch player model to Chimpanzee."

    const-string v5, "model skin ped chimp a_c_chimp"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v0, "pl_model_alien"

    const-string v1, "player_model"

    const-string v2, "Alien"

    const-string v3, "Main > Player Options > Model Changer > Alien"

    const-string v4, "Switch player model to Alien costume."

    const-string v5, "model skin ped alien s_m_m_movalien_01"

    invoke-static/range {v0 .. v5}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    :cond_0
    return-void
.end method
