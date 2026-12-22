.class public abstract La/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile a:Z


# direct methods
.method public static A(I)D
    .locals 4

    invoke-static {p0}, La/i;->k(I)I

    move-result p0

    int-to-double v0, p0

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    const-wide v2, 0x3fa41c8216c61523L    # 0.03928

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_0

    const-wide v2, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr v0, v2

    return-wide v0

    :cond_0
    const-wide v2, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr v0, v2

    const-wide v2, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr v0, v2

    const-wide v2, 0x4003333333333333L    # 2.4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public static B(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const-string v1, "0x"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x2

    if-nez v1, :cond_2

    const-string v1, "0X"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_3
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x6

    const/16 v5, 0x10

    if-ne v1, v4, :cond_4

    invoke-static {p0, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    const/high16 v1, -0x1000000

    or-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x8

    if-ne v1, v4, :cond_5

    invoke-static {p0, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x3

    if-ne v1, v4, :cond_6

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x11

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x11

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x11

    const/16 v3, 0xff

    invoke-static {v3, v1, v2, p0}, La/i;->c(IIII)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_6
    return-object v0
.end method

.method public static C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x42400000    # 48.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x42b00000    # 88.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinWidth(I)V

    const/high16 p1, 0x41900000    # 18.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1, p3, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    add-int/lit8 p4, p4, -0x2

    const/16 p2, 0xa

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public static D(Le/i;)V
    .locals 21

    move-object/from16 v0, p0

    const-string v5, "Fly camera and character freely through terrain and walls."

    const-string v6, "freecam noclip fly camera"

    const-string v1, "misc_freecam"

    const-string v2, "misc_ops"

    const-string v3, "FreeCam (No-Clip)"

    const-string v4, "Main > Misc Options > FreeCam (No-Clip)"

    const/4 v13, 0x3

    move v7, v13

    invoke-static/range {v1 .. v7}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v10, "Main > Misc Options > Top-Down View"

    const-string v11, "Classic overhead GTA camera view."

    const-string v7, "misc_topdown"

    const-string v8, "misc_ops"

    const-string v9, "Top-Down View"

    const-string v12, "top down camera"

    invoke-static/range {v7 .. v13}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v6, "Disables all city streetlights and building lighting."

    const-string v7, "blackout emp lights off"

    const-string v2, "misc_blackout"

    const-string v3, "misc_ops"

    const-string v4, "Simple Blackout Mode"

    const-string v5, "Main > Misc Options > Simple Blackout Mode"

    const/16 v20, 0x2

    move/from16 v8, v20

    invoke-static/range {v2 .. v8}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v10, "Main > Misc Options > Restricted Area Access"

    const-string v11, "Enter Fort Zancudo & Bolingbroke without instant stars."

    const-string v7, "misc_restricted"

    const-string v8, "misc_ops"

    const-string v9, "Restricted Area Access"

    const-string v12, "military base prison restricted"

    invoke-static/range {v7 .. v13}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v10, "Main > Misc Options > Decreased Ped Population"

    const-string v11, "Reduces ambient pedestrian density to minimum."

    const-string v7, "misc_no_peds"

    const-string v8, "misc_ops"

    const-string v9, "Decreased Ped Population"

    const-string v12, "peds density crowd"

    invoke-static/range {v7 .. v13}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v10, "Main > Misc Options > Decreased Vehicle Population"

    const-string v11, "Reduces ambient road traffic density."

    const-string v7, "misc_no_traffic"

    const-string v8, "misc_ops"

    const-string v9, "Decreased Vehicle Population"

    const-string v12, "traffic density cars"

    invoke-static/range {v7 .. v13}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v4, "Clear Area"

    const-string v5, "Main > Misc Options > Clear Area"

    const-string v2, "misc_clear_area"

    const-string v3, "misc_ops"

    const-string v6, "Removes nearby ambient vehicles, peds and objects."

    const-string v7, "clear area clean"

    invoke-static/range {v2 .. v7}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    sget-object v6, Le/j;->a:Le/j;

    const-string v5, "misc_hud"

    const-string v7, "Main > Misc Options > HUD Options"

    const-string v2, "misc_hud"

    const-string v3, "misc_ops"

    const-string v4, "HUD Options"

    const-string v8, "Live Android FPS/RAM overlay meter (Class A) & GTA HUD controls."

    const-string v9, "hud fps ram radar minimap"

    invoke-static/range {v2 .. v9}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v5, "Main > Misc Options > HUD Options > Display FPS & RAM"

    const-string v6, "Shows real-time own-process FPS & memory PSS overlay pill (stopped with 0 overhead when OFF)."

    const-string v2, "misc_hud_fps"

    const-string v3, "misc_hud"

    const-string v4, "Display FPS & RAM (Android)"

    const-string v7, "fps ram memory performance meter"

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v17, "Main > Misc Options > HUD Options > Hide Game HUD"

    const-string v18, "Hides GTA V native HUD and radar."

    const-string v14, "misc_hud_hide"

    const-string v15, "misc_hud"

    const-string v16, "Hide Game HUD"

    const-string v19, "hide hud radar"

    invoke-static/range {v14 .. v20}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v10, "Main > Misc Options > HUD Options > Display XYZH Coords"

    const-string v11, "Displays player world coordinates and heading."

    const-string v7, "misc_hud_coords"

    const-string v8, "misc_hud"

    const-string v9, "Display XYZH Coords"

    const-string v12, "coords xyz heading"

    invoke-static/range {v7 .. v13}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    new-instance v1, Le/b;

    const-string v2, "misc_ops"

    const-string v3, "Rectangle Draw Tool (Mouse) [DEV]"

    const-string v4, "misc_rect_mouse"

    const/4 v5, 0x3

    invoke-direct {v1, v4, v2, v3, v5}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v2, Le/j;->c:Le/j;

    invoke-virtual {v1, v2}, Le/b;->a(Le/j;)V

    const-string v2, "Main > Misc Options > Rectangle Draw Tool (Mouse) [DEV]"

    iput-object v2, v1, Le/b;->e:Ljava/lang/String;

    const-string v2, "PC Win32 mouse coordinate helper not applicable to Android touchscreen."

    iput-object v2, v1, Le/b;->h:Ljava/lang/String;

    const-string v2, "PC mouse-only developer tool (Class D)"

    iput-object v2, v1, Le/b;->j:Ljava/lang/String;

    const-string v2, "dev mouse rectangle"

    iput-object v2, v1, Le/b;->i:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v1}, Le/d;-><init>(Le/b;)V

    nop

    nop

    nop

    return-void
.end method

.method public static E(Le/i;)V
    .locals 9

    const-string v4, "Free-camera raycast entity placer and manipulator."

    const-string v5, "spooner camera place object"

    const-string v0, "spn_mode"

    const-string v1, "spooner_ops"

    const-string v2, "Spooner Mode"

    const-string v3, "Main > Object Spooner > Spooner Mode"

    const/4 v6, 0x3

    invoke-static/range {v0 .. v6}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v3, "Spawn Entity Into World"

    const-string v4, "Main > Object Spooner > Spawn Entity Into World"

    const-string v1, "spn_spawn"

    const-string v2, "spooner_ops"

    const-string v5, "Spawn props, peds, or vehicles into the Spooner database."

    const-string v6, "spawn prop object ped"

    invoke-static/range {v1 .. v6}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v3, "Manage Entity Database"

    const-string v4, "Main > Object Spooner > Manage Entity Database"

    const-string v1, "spn_db"

    const-string v2, "spooner_ops"

    const-string v5, "Move, rotate, freeze, attach, or delete spawned entities."

    const-string v6, "entity database freeze attach"

    invoke-static/range {v1 .. v6}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v3, "Legacy Spooner files"

    const-string v4, "Main > Object Spooner > Legacy Spooner files"

    const-string v1, "spn_files"

    const-string v2, "spooner_ops"

    const-string v5, "Save or load Spooner XML/JSON map placements."

    const-string v6, "save load map file"

    invoke-static/range {v1 .. v6}, La/i;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    sget-object v5, Le/j;->a:Le/j;

    const-string v4, "spooner_settings"

    const-string v6, "Main > Object Spooner > Settings"

    const-string v1, "spn_settings"

    const-string v2, "spooner_ops"

    const-string v3, "Settings"

    const-string v7, "Configure persistent default Object Spooner behavior (Class A)."

    const-string v8, "spooner settings defaults"

    invoke-static/range {v1 .. v8}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v4, "Main > Object Spooner > Settings > Spawn Dynamic Objects"

    const-string v5, "Persisted preference: enable physics on newly spawned objects."

    const-string v1, "spn_set_dyn"

    const-string v2, "spooner_settings"

    const-string v3, "Spawn Dynamic Objects"

    const-string v6, "dynamic objects physics"

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v4, "Main > Object Spooner > Settings > Freeze Entity When Moving"

    const-string v5, "Persisted preference: lock entity position during placement."

    const-string v1, "spn_set_freeze"

    const-string v2, "spooner_settings"

    const-string v3, "Freeze Entity When Moving"

    const-string v6, "freeze move"

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v4, "Main > Object Spooner > Settings > Spawn Invincible Entities"

    const-string v5, "Persisted preference: make newly spawned entities indestructible."

    const-string v1, "spn_set_invinc"

    const-string v2, "spooner_settings"

    const-string v3, "Spawn Invincible Entities"

    const-string v6, "invincible entities"

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    const-string v4, "Main > Object Spooner > Settings > Spawn Still Peds"

    const-string v5, "Persisted preference: prevent spawned NPCs from fleeing."

    const-string v1, "spn_set_still"

    const-string v2, "spooner_settings"

    const-string v3, "Spawn Still Peds (Block Fleeing)"

    const-string v6, "still peds block fleeing"

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Le/i;->h(Le/d;)V

    return-void
.end method

.method public static F(Le/i;)V
    .locals 22

    move-object/from16 v0, p0

    new-instance v1, Le/b;

    const-string v2, "Global Search [Android]"

    const-string v3, "set_global_search"

    const-string v4, "settings"

    const/4 v5, 0x3

    invoke-direct {v1, v3, v4, v2, v5}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v10, Le/j;->a:Le/j;

    invoke-virtual {v1, v10}, Le/b;->a(Le/j;)V

    const-string v2, "Main > Settings > Global Search"

    iput-object v2, v1, Le/b;->e:Ljava/lang/String;

    const-string v2, "Search across all menu options by title or keyword and jump straight to the feature."

    iput-object v2, v1, Le/b;->h:Ljava/lang/String;

    const-string v2, "search find filter jump"

    iput-object v2, v1, Le/b;->i:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v1}, Le/d;-><init>(Le/b;)V

    nop

    nop

    nop

    const-string v9, "settings_themes"

    const-string v11, "Main > Settings > Themes"

    const-string v6, "set_themes"

    const-string v7, "settings"

    const-string v8, "Themes"

    const-string v12, "8 Modern Themes: Midnight Cyan, Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Dark & Light."

    const-string v13, "theme preset midnight cyan obsidian arctic emerald violet pulse monochrome dark light"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v9, "settings_colours"

    const-string v11, "Main > Settings > Menu Colours"

    const-string v6, "set_colours"

    const-string v7, "settings"

    const-string v8, "Menu Colours"

    const-string v12, "Customize every surface & text color with RGB(A) sliders, Hex input & WCAG AA contrast guard."

    const-string v13, "color rgb hex contrast customize"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "set_bg_opacity"

    const-string v2, "Background Opacity"

    const/4 v3, 0x6

    invoke-static {v1, v4, v2, v3, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v11

    const-string v1, "Main > Settings > Background Opacity"

    iput-object v1, v11, Le/b;->e:Ljava/lang/String;

    const-string v1, "Adjust menu panel transparency (safe minimum 55%; text always stays 100% opaque)."

    iput-object v1, v11, Le/b;->h:Ljava/lang/String;

    const-string v1, "transparency opacity alpha"

    iput-object v1, v11, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const-wide v12, 0x404b800000000000L    # 55.0

    const/16 v18, 0x0

    const-wide v19, 0x4057800000000000L    # 94.0

    invoke-virtual/range {v11 .. v20}, Le/b;->c(DDDID)V

    const-string v1, "%"

    iput-object v1, v11, Le/b;->p:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v11}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v2, "UI Scale"

    const-string v6, "set_ui_scale"

    invoke-static {v6, v4, v2, v3, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v11

    const-string v2, "Main > Settings > UI Scale"

    iput-object v2, v11, Le/b;->e:Ljava/lang/String;

    const-string v2, "Uniformly scales menu width, row height (~56dp at 100%) and text size (16sp at 100%)."

    iput-object v2, v11, Le/b;->h:Ljava/lang/String;

    const-string v2, "scale size zoom font"

    iput-object v2, v11, Le/b;->i:Ljava/lang/String;

    const-wide v14, 0x4062c00000000000L    # 150.0

    const-wide/high16 v16, 0x4014000000000000L    # 5.0

    const-wide v12, 0x4051800000000000L    # 70.0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x4059000000000000L    # 100.0

    invoke-virtual/range {v11 .. v20}, Le/b;->c(DDDID)V

    iput-object v1, v11, Le/b;->p:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v11}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v9, "settings_button"

    const-string v11, "Main > Settings > Button Appearance"

    const-string v6, "set_button"

    const-string v7, "settings"

    const-string v8, "Button Appearance"

    const-string v12, "Corner radius (14dp minimalist default; 0..16dp), row highlight style & flat/gradient mode."

    const-string v13, "corner radius button style gradient"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v9, "settings_position"

    const-string v11, "Main > Settings > Menu Position"

    const-string v6, "set_pos"

    const-string v7, "settings"

    const-string v8, "Menu Position"

    const-string v12, "Landscape side (Left/Right, <=40% width), portrait mode (Bottom Sheet/Full Panel) & margins."

    const-string v13, "position left right portrait landscape"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v9, "settings_toggle"

    const-string v11, "Main > Settings > D4T Toggle Appearance"

    const-string v6, "set_toggle"

    const-string v7, "settings"

    const-string v8, "D4T Toggle Appearance"

    const-string v12, "Customize floating D4T opener size, shape, colors, opacity, border, edge snap & idle fade."

    const-string v13, "d4t button floating toggle snap fade"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v9, "settings_nav"

    const-string v11, "Main > Settings > Navigation & Layout"

    const-string v6, "set_nav"

    const-string v7, "settings"

    const-string v8, "Navigation & Layout"

    const-string v12, "Classic D-pad mode, Accordion list mode, Tap Outside To Close, Reduce Animations & Sounds."

    const-string v13, "classic pad accordion animation sound"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Haptic Feedback"

    const-string v15, "Subtle tactile vibration feedback on taps, switches, and steppers."

    const-string v11, "set_haptics"

    const-string v12, "settings"

    const-string v13, "Haptic Feedback"

    const-string v16, "haptics vibration tactile feedback"

    const/16 v17, 0x1

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Experimental features (not verified on a device)"

    const-string v15, "Reveals real native Class B game features that could not be verified in live 3D emulator gameplay. Marked UNVERIFIED; fail-closed."

    const-string v11, "set_experimental"

    const-string v12, "settings"

    const-string v13, "Experimental features (not verified on a device)"

    const-string v16, "experimental native class b unverified god mode spawn"

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v2

    nop

    nop

    nop

    const-string v14, "Main > Settings > Show Unavailable Features"

    const-string v15, "Reveals unsupported or locked options greyed out with a lock icon and 1-line reason."

    const-string v11, "set_show_unavail"

    const-string v12, "settings"

    const-string v13, "Show Unavailable Features"

    const-string v16, "show unavailable locked hidden"

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v2

    nop

    nop

    nop

    const-string v9, "settings_io"

    const-string v11, "Main > Settings > Theme Import / Export"

    const-string v6, "set_io"

    const-string v7, "settings"

    const-string v8, "Theme Import / Export [Android]"

    const-string v12, "Export or import theme JSON files via Android system file picker (no extra permissions)."

    const-string v13, "export import json backup theme"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v2, "set_reset_theme"

    const-string v6, "Reset Theme To Defaults"

    const/16 v7, 0x9

    invoke-static {v2, v4, v6, v7, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v2

    const-string v6, "Main > Settings > Reset Theme To Defaults"

    iput-object v6, v2, Le/b;->e:Ljava/lang/String;

    const-string v6, "Restores Midnight Cyan default theme, 18dp corners, 100% scale and default D4 badge."

    iput-object v6, v2, Le/b;->h:Ljava/lang/String;

    const-string v6, "Reset all colors, button styles, and D4 badge appearance to Midnight Cyan default?"

    iput-object v6, v2, Le/b;->k:Ljava/lang/String;

    const-string v6, "reset theme default"

    iput-object v6, v2, Le/b;->i:Ljava/lang/String;

    new-instance v6, Le/d;

    invoke-direct {v6, v2}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v6}, Le/i;->h(Le/d;)V

    const-string v2, "Reset All Settings & Toggles"

    const-string v6, "set_reset_all"

    invoke-static {v6, v4, v2, v7, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v2

    const-string v4, "Main > Settings > Reset All Settings & Toggles"

    iput-object v4, v2, Le/b;->e:Ljava/lang/String;

    const-string v4, "Resets all trainer toggles, layout preferences, and theme settings to defaults."

    iput-object v4, v2, Le/b;->h:Ljava/lang/String;

    const-string v4, "Reset all trainer settings, HUD toggles, and theme to factory defaults?"

    iput-object v4, v2, Le/b;->k:Ljava/lang/String;

    const-string v4, "reset all factory defaults"

    iput-object v4, v2, Le/b;->i:Ljava/lang/String;

    new-instance v4, Le/d;

    invoke-direct {v4, v2}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v4}, Le/i;->h(Le/d;)V

    const-string v9, "settings_about"

    const-string v11, "Main > Settings > About D4 TRAINER"

    const-string v6, "set_about"

    const-string v7, "settings"

    const-string v8, "About D4 TRAINER"

    const-string v12, "Version, target game fingerprint & online-guard status."

    const-string v13, "about version fingerprint"

    invoke-static/range {v6 .. v13}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    invoke-static {}, Lg/a;->d()Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x0

    move v6, v4

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg/a;

    new-instance v8, Le/b;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "theme_preset_"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v11, v7, Lg/a;->a:Ljava/lang/String;

    const-string v12, "settings_themes"

    invoke-direct {v8, v9, v12, v11, v5}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v8, v10}, Le/b;->a(Le/j;)V

    iget-object v9, v7, Lg/a;->a:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Main > Settings > Themes > "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Le/b;->e:Ljava/lang/String;

    iget-object v9, v7, Lg/a;->a:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Apply the "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " preset live without rebuilding views (WCAG AA verified)."

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Le/b;->h:Ljava/lang/String;

    iget-object v7, v7, Lg/a;->a:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "theme preset "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Le/b;->i:Ljava/lang/String;

    new-instance v7, Le/d;

    invoke-direct {v7, v8}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v7}, Le/i;->h(Le/d;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    const-string v13, "Header Banner (Start)"

    const-string v14, "Main > Settings > Menu Colours > Header Banner Start"

    const-string v11, "col_header_start"

    const-string v12, "settings_colours"

    const-string v15, "Primary header gradient color."

    const v16, -0xa4eb38

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Header Banner (End)"

    const-string v14, "Main > Settings > Menu Colours > Header Banner End"

    const-string v11, "col_header_end"

    const-string v12, "settings_colours"

    const-string v15, "Secondary header gradient color."

    const v16, -0x95e030

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Header Title Text"

    const-string v14, "Main > Settings > Menu Colours > Header Title Text"

    const-string v11, "col_header_text"

    const-string v12, "settings_colours"

    const-string v15, "Banner text color (forced 100% opaque)."

    const/16 v16, -0x1

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Panel Background"

    const-string v14, "Main > Settings > Menu Colours > Panel Background"

    const-string v11, "col_panel_bg"

    const-string v12, "settings_colours"

    const-string v15, "Main option list background color."

    const v16, -0x2bf5ede0

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Option Text"

    const-string v14, "Main > Settings > Menu Colours > Option Text"

    const-string v11, "col_option_text"

    const-string v12, "settings_colours"

    const-string v15, "Unselected row text color (forced 100% opaque)."

    const/16 v16, -0x1

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Selected Highlight (Start)"

    const-string v14, "Main > Settings > Menu Colours > Selected Highlight Start"

    const-string v11, "col_sel_start"

    const-string v12, "settings_colours"

    const-string v15, "Selected row left gradient color."

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Selected Highlight (End)"

    const-string v14, "Main > Settings > Menu Colours > Selected Highlight End"

    const-string v11, "col_sel_end"

    const-string v12, "settings_colours"

    const-string v15, "Selected row right gradient color."

    const v16, -0x373738

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Selected Row Text"

    const-string v14, "Main > Settings > Menu Colours > Selected Row Text"

    const-string v11, "col_sel_text"

    const-string v12, "settings_colours"

    const-string v15, "Text color on the selected row (forced 100% opaque)."

    const/high16 v16, -0x1000000

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Accent & Submenu Arrow"

    const-string v14, "Main > Settings > Menu Colours > Accent & Submenu Arrow"

    const-string v11, "col_accent"

    const-string v12, "settings_colours"

    const-string v15, "Submenu \'>\' arrow and active accent color."

    const v16, -0xa43f15

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Toggle ON Color"

    const-string v14, "Main > Settings > Menu Colours > Toggle ON Color"

    const-string v11, "col_toggle_on"

    const-string v12, "settings_colours"

    const-string v15, "Glossy ON badge fill color."

    const v16, -0xcb38a7

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Toggle OFF Color"

    const-string v14, "Main > Settings > Menu Colours > Toggle OFF Color"

    const-string v11, "col_toggle_off"

    const-string v12, "settings_colours"

    const-string v15, "Glossy OFF badge fill color."

    const v16, -0x179792

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v13, "Footer Bar"

    const-string v14, "Main > Settings > Menu Colours > Footer Bar"

    const-string v11, "col_footer_start"

    const-string v12, "settings_colours"

    const-string v15, "Footer gradient base color."

    const v16, -0xa4eb38

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v2, "col_autofix_contrast"

    const-string v6, "settings_colours"

    const-string v7, "Auto-Fix WCAG AA Contrast"

    invoke-static {v2, v6, v7, v5, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v2

    const-string v6, "Main > Settings > Menu Colours > Auto-Fix WCAG AA Contrast"

    iput-object v6, v2, Le/b;->e:Ljava/lang/String;

    const-string v6, "Automatically adjusts any low-contrast text or accent colors to meet WCAG AA (4.5:1 / 3:1)."

    iput-object v6, v2, Le/b;->h:Ljava/lang/String;

    const-string v6, "contrast wcag readability fix"

    iput-object v6, v2, Le/b;->i:Ljava/lang/String;

    new-instance v6, Le/d;

    invoke-direct {v6, v2}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v6}, Le/i;->h(Le/d;)V

    const-string v2, "btn_radius"

    const-string v6, "settings_button"

    const-string v7, "Corner Radius"

    invoke-static {v2, v6, v7, v3, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v11

    const-string v2, "Main > Settings > Button Appearance > Corner Radius"

    iput-object v2, v11, Le/b;->e:Ljava/lang/String;

    const-string v2, "14dp minimalist rounded default (0dp for sharp classic corners; up to 24dp)."

    iput-object v2, v11, Le/b;->h:Ljava/lang/String;

    const-string v2, "corner radius round flat"

    iput-object v2, v11, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v14, 0x4038000000000000L    # 24.0

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const-wide/16 v12, 0x0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x402c000000000000L    # 14.0

    invoke-virtual/range {v11 .. v20}, Le/b;->c(DDDID)V

    const-string v2, "dp"

    iput-object v2, v11, Le/b;->p:Ljava/lang/String;

    new-instance v7, Le/d;

    invoke-direct {v7, v11}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v7}, Le/i;->h(Le/d;)V

    const-string v7, "btn_style"

    const-string v8, "Row Highlight Style"

    const/4 v9, 0x5

    invoke-static {v7, v6, v8, v9, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v6

    const-string v7, "Main > Settings > Button Appearance > Row Highlight Style"

    iput-object v7, v6, Le/b;->e:Ljava/lang/String;

    const-string v7, "Choose Flat (minimalist default), Outlined, or Filled (classic)."

    iput-object v7, v6, Le/b;->h:Ljava/lang/String;

    const-string v7, "button style filled outlined flat"

    iput-object v7, v6, Le/b;->i:Ljava/lang/String;

    const-string v7, "Flat"

    const-string v8, "Filled"

    const-string v11, "Outlined"

    filled-new-array {v8, v11, v7}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    invoke-virtual {v6, v8, v7}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v7, Le/d;

    invoke-direct {v7, v6}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v7}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Button Appearance > Gradients"

    const-string v15, "Off by default for clean flat surfaces; enable for classic gradient bars."

    const-string v11, "btn_gradients"

    const-string v12, "settings_button"

    const-string v13, "Gradients"

    const-string v16, "gradient flat solid"

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v6

    invoke-virtual {v0, v6}, Le/i;->h(Le/d;)V

    const-string v6, "pos_land_anchor"

    const-string v7, "settings_position"

    const-string v8, "Landscape Side"

    invoke-static {v6, v7, v8, v9, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v6

    const-string v8, "Main > Settings > Menu Position > Landscape Side"

    iput-object v8, v6, Le/b;->e:Ljava/lang/String;

    const-string v8, "Anchor menu column to the Left (default) or Right edge in landscape."

    iput-object v8, v6, Le/b;->h:Ljava/lang/String;

    const-string v8, "left right side anchor"

    iput-object v8, v6, Le/b;->i:Ljava/lang/String;

    const-string v8, "Left"

    const-string v11, "Right"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v8, Le/d;

    invoke-direct {v8, v6}, Le/d;-><init>(Le/b;)V

    nop

    nop

    nop

    const-string v6, "Portrait Layout"

    const-string v8, "pos_port_mode"

    invoke-static {v8, v7, v6, v9, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v6

    const-string v8, "Main > Settings > Menu Position > Portrait Layout"

    iput-object v8, v6, Le/b;->e:Ljava/lang/String;

    const-string v8, "Display menu as a thumb-friendly Bottom Sheet or Full-Width Panel in portrait."

    iput-object v8, v6, Le/b;->h:Ljava/lang/String;

    const-string v8, "portrait bottom sheet full width"

    iput-object v8, v6, Le/b;->i:Ljava/lang/String;

    const-string v8, "Bottom Sheet"

    const-string v11, "Full Panel"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v8, Le/d;

    invoke-direct {v8, v6}, Le/d;-><init>(Le/b;)V

    nop

    nop

    nop

    const-string v6, "pos_offset_x"

    const-string v8, "Horizontal Margin"

    const/4 v11, 0x4

    invoke-static {v6, v7, v8, v11, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v12

    const-string v6, "Main > Settings > Menu Position > Horizontal Margin"

    iput-object v6, v12, Le/b;->e:Ljava/lang/String;

    const-string v6, "Horizontal inset offset from safe edge (dp). Tap value to type exact number."

    iput-object v6, v12, Le/b;->h:Ljava/lang/String;

    const-string v6, "offset x margin"

    iput-object v6, v12, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v15, 0x4054000000000000L    # 80.0

    const-wide/high16 v17, 0x4010000000000000L    # 4.0

    const-wide/16 v13, 0x0

    const/16 v19, 0x0

    const-wide/high16 v20, 0x4028000000000000L    # 12.0

    invoke-virtual/range {v12 .. v21}, Le/b;->c(DDDID)V

    iput-object v2, v12, Le/b;->p:Ljava/lang/String;

    new-instance v6, Le/d;

    invoke-direct {v6, v12}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v6}, Le/i;->h(Le/d;)V

    const-string v6, "Vertical Margin"

    const-string v8, "pos_offset_y"

    invoke-static {v8, v7, v6, v11, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v12

    const-string v6, "Main > Settings > Menu Position > Vertical Margin"

    iput-object v6, v12, Le/b;->e:Ljava/lang/String;

    const-string v6, "Vertical inset offset from safe edge (dp). Tap value to type exact number."

    iput-object v6, v12, Le/b;->h:Ljava/lang/String;

    const-string v6, "offset y margin"

    iput-object v6, v12, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v15, 0x4054000000000000L    # 80.0

    const-wide/high16 v17, 0x4010000000000000L    # 4.0

    const-wide/16 v13, 0x0

    const/16 v19, 0x0

    const-wide/high16 v20, 0x4028000000000000L    # 12.0

    invoke-virtual/range {v12 .. v21}, Le/b;->c(DDDID)V

    iput-object v2, v12, Le/b;->p:Ljava/lang/String;

    new-instance v6, Le/d;

    invoke-direct {v6, v12}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v6}, Le/i;->h(Le/d;)V

    const-string v6, "tog_size"

    const-string v7, "settings_toggle"

    const-string v8, "Button Size"

    invoke-static {v6, v7, v8, v3, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v12

    const-string v6, "Main > Settings > D4T Toggle Appearance > Button Size"

    iput-object v6, v12, Le/b;->e:Ljava/lang/String;

    const-string v6, "Diameter/height of the floating D4T button (default 48dp)."

    iput-object v6, v12, Le/b;->h:Ljava/lang/String;

    const-string v6, "toggle size dp"

    iput-object v6, v12, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v15, 0x4052000000000000L    # 72.0

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    const-wide/high16 v13, 0x4044000000000000L    # 40.0

    const/16 v19, 0x0

    const-wide/high16 v20, 0x4048000000000000L    # 48.0

    invoke-virtual/range {v12 .. v21}, Le/b;->c(DDDID)V

    iput-object v2, v12, Le/b;->p:Ljava/lang/String;

    new-instance v6, Le/d;

    invoke-direct {v6, v12}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v6}, Le/i;->h(Le/d;)V

    const-string v6, "Button Shape"

    const-string v8, "tog_shape"

    invoke-static {v8, v7, v6, v9, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v6

    const-string v8, "Main > Settings > D4T Toggle Appearance > Button Shape"

    iput-object v8, v6, Le/b;->e:Ljava/lang/String;

    const-string v8, "Shape of the floating D4T button."

    iput-object v8, v6, Le/b;->h:Ljava/lang/String;

    const-string v8, "circle rounded pill square shape"

    iput-object v8, v6, Le/b;->i:Ljava/lang/String;

    const-string v8, "Circle"

    const-string v12, "Rounded"

    const-string v13, "Pill"

    const-string v14, "Square"

    filled-new-array {v8, v12, v13, v14}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v8, Le/d;

    invoke-direct {v8, v6}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v8}, Le/i;->h(Le/d;)V

    const-string v6, "Button Opacity"

    const-string v8, "tog_opacity"

    invoke-static {v8, v7, v6, v3, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v12

    const-string v3, "Main > Settings > D4T Toggle Appearance > Button Opacity"

    iput-object v3, v12, Le/b;->e:Ljava/lang/String;

    const-string v3, "Background opacity of the floating D4T button (label remains opaque)."

    iput-object v3, v12, Le/b;->h:Ljava/lang/String;

    const-string v3, "toggle opacity alpha"

    iput-object v3, v12, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    const-wide/high16 v13, 0x4044000000000000L    # 40.0

    const/16 v19, 0x0

    const-wide/high16 v20, 0x4057000000000000L    # 92.0

    invoke-virtual/range {v12 .. v21}, Le/b;->c(DDDID)V

    iput-object v1, v12, Le/b;->p:Ljava/lang/String;

    new-instance v1, Le/d;

    invoke-direct {v1, v12}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "Border Thickness"

    const-string v3, "tog_border_w"

    invoke-static {v3, v7, v1, v11, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v12

    const-string v1, "Main > Settings > D4T Toggle Appearance > Border Thickness"

    iput-object v1, v12, Le/b;->e:Ljava/lang/String;

    const-string v1, "Outline stroke width around the D4T button (0-4dp)."

    iput-object v1, v12, Le/b;->h:Ljava/lang/String;

    const-string v1, "border stroke width"

    iput-object v1, v12, Le/b;->i:Ljava/lang/String;

    const-wide/high16 v15, 0x4010000000000000L    # 4.0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    const-wide/16 v13, 0x0

    const/16 v19, 0x0

    const-wide/high16 v20, 0x4000000000000000L    # 2.0

    invoke-virtual/range {v12 .. v21}, Le/b;->c(DDDID)V

    iput-object v2, v12, Le/b;->p:Ljava/lang/String;

    new-instance v1, Le/d;

    invoke-direct {v1, v12}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v15, "Button Fill Color"

    const-string v16, "Main > Settings > D4T Toggle Appearance > Button Fill Color"

    const-string v13, "tog_bg_col"

    const-string v14, "settings_toggle"

    const-string v17, "Fill color of the D4T toggle."

    const v18, -0x19a4eb38

    invoke-static/range {v13 .. v18}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Label Color (D4T)"

    const-string v14, "Main > Settings > D4T Toggle Appearance > Label Color"

    const-string v11, "tog_txt_col"

    const-string v12, "settings_toggle"

    const-string v15, "Text color of \'D4T\' (forced opaque)."

    const/16 v16, -0x1

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v13, "Border Color"

    const-string v14, "Main > Settings > D4T Toggle Appearance > Border Color"

    const-string v11, "tog_bdr_col"

    const-string v12, "settings_toggle"

    const-string v15, "Stroke border color of the D4T toggle."

    const v16, -0xa43f15

    invoke-static/range {v11 .. v16}, La/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > D4T Toggle Appearance > Snap To Screen Edge"

    const-string v15, "Off by default so the D4T button floats freely anywhere; enable to snap to any screen edge."

    const-string v11, "tog_edge_snap"

    const-string v12, "settings_toggle"

    const-string v13, "Snap To Screen Edge"

    const-string v16, "edge snap dock"

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > D4T Toggle Appearance > Idle Fade"

    const-string v15, "Dims D4T button after 4s idle (single delayed callback, cancelled on detach)."

    const-string v11, "tog_idle_fade"

    const-string v12, "settings_toggle"

    const-string v13, "Idle Fade (Single Shot)"

    const-string v16, "idle fade dim"

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Navigation & Layout > Classic Navigation Pad"

    const-string v15, "Shows a compact draggable D-pad (Up/Down/Left/Right/OK/Back) for classic cursor navigation."

    const-string v11, "nav_classic_pad"

    const-string v12, "settings_nav"

    const-string v13, "Classic Navigation Pad"

    const-string v16, "classic dpad controller pad"

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "nav_layout_mode"

    const-string v2, "settings_nav"

    const-string v3, "Menu Structure"

    invoke-static {v1, v2, v3, v9, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v1

    const-string v2, "Main > Settings > Navigation & Layout > Menu Structure"

    iput-object v2, v1, Le/b;->e:Ljava/lang/String;

    const-string v2, "Drill-Down (classic submenus) or expandable Accordion list."

    iput-object v2, v1, Le/b;->h:Ljava/lang/String;

    const-string v2, "drilldown accordion expandable list"

    iput-object v2, v1, Le/b;->i:Ljava/lang/String;

    const-string v2, "Drill-Down"

    const-string v3, "Accordion"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v2, Le/d;

    invoke-direct {v2, v1}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Navigation & Layout > Tap Outside To Close"

    const-string v15, "Closes the trainer menu when tapping the scrim outside the panel (off by default)."

    const-string v11, "nav_tap_outside"

    const-string v12, "settings_nav"

    const-string v13, "Tap Outside To Close"

    const-string v16, "tap outside scrim close"

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Navigation & Layout > Centre Header Title"

    const-string v15, "Centers header title text (default) or aligns it to the left."

    const-string v11, "nav_centre_title"

    const-string v12, "settings_nav"

    const-string v13, "Centre Header Title"

    const-string v16, "centre title align"

    const/16 v17, 0x1

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Navigation & Layout > Reduce Animations"

    const-string v15, "Disables open/close fade/scale transitions for instant response."

    const-string v11, "nav_reduce_anim"

    const-string v12, "settings_nav"

    const-string v13, "Reduce Animations"

    const-string v16, "reduce animations instant"

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v14, "Main > Settings > Navigation & Layout > Menu Sounds"

    const-string v15, "Plays subtle tactile audio click feedback on navigation and selection."

    const-string v11, "nav_sounds"

    const-string v12, "settings_nav"

    const-string v13, "Menu Sounds"

    const-string v16, "sounds audio click feedback"

    const/16 v17, 0x1

    invoke-static/range {v11 .. v17}, La/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "io_export_theme"

    const-string v2, "settings_io"

    const-string v3, "Export Theme JSON"

    invoke-static {v1, v2, v3, v5, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v1

    const-string v3, "Main > Settings > Theme Import / Export > Export Theme JSON"

    iput-object v3, v1, Le/b;->e:Ljava/lang/String;

    const-string v3, "Saves the current theme as a portable JSON file via the Android system file picker."

    iput-object v3, v1, Le/b;->h:Ljava/lang/String;

    const-string v3, "export save json theme"

    iput-object v3, v1, Le/b;->i:Ljava/lang/String;

    new-instance v3, Le/d;

    invoke-direct {v3, v1}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v3}, Le/i;->h(Le/d;)V

    const-string v1, "Import Theme JSON"

    const-string v3, "io_import_theme"

    invoke-static {v3, v2, v1, v5, v10}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v1

    const-string v2, "Main > Settings > Theme Import / Export > Import Theme JSON"

    iput-object v2, v1, Le/b;->e:Ljava/lang/String;

    const-string v2, "Loads and validates a JSON theme file via the Android system file picker."

    iput-object v2, v1, Le/b;->h:Ljava/lang/String;

    const-string v2, "import load json theme"

    iput-object v2, v1, Le/b;->i:Ljava/lang/String;

    new-instance v2, Le/d;

    invoke-direct {v2, v1}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v1, "Product"

    const-string v2, "Main > Settings > About D4 TRAINER > Product"

    const-string v3, "about_product"

    const-string v4, "D4 TRAINER V2.6 (Android Touchscreen & Gamepad Trainer)"

    const-string v5, "D4 TRAINER V2.6"

    invoke-static {v3, v1, v2, v4, v5}, La/i;->x(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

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

    const-string v1, "Target Build Fingerprint"

    const-string v2, "Main > Settings > About D4 TRAINER > Target Build Fingerprint"

    const-string v3, "about_build"

    const-string v4, "ARM64 game library compatibility for versions 1.73.0 and 1.61.1."

    const-string v5, "Checking..."

    invoke-static {v3, v1, v2, v4, v5}, La/i;->x(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "Session & Online Guard"

    const-string v2, "Main > Settings > About D4 TRAINER > Session & Online Guard"

    const-string v3, "about_session"

    const-string v4, "Live offline/online detection status from :game process."

    const-string v5, "Offline / Launcher"

    invoke-static {v3, v1, v2, v4, v5}, La/i;->x(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "Active Capabilities"

    const-string v2, "Main > Settings > About D4 TRAINER > Active Capabilities"

    const-string v3, "about_caps"

    const-string v4, "Class A active; Class B requires verified arm64 native bridge on offline Story mode."

    const-string v5, "Class A Active"

    invoke-static {v3, v1, v2, v4, v5}, La/i;->x(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "Network & Telemetry"

    const-string v2, "Main > Settings > About D4 TRAINER > Network & Telemetry"

    const-string v3, "about_privacy"

    const-string v4, "D4 TRAINER performs zero network calls, zero analytics, and zero data collection."

    const-string v5, "Zero Network / Local Only"

    invoke-static {v3, v1, v2, v4, v5}, La/i;->x(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    return-void
.end method

.method public static G(Le/i;)V
    .locals 17

    move-object/from16 v0, p0

    sget-object v5, Le/j;->a:Le/j;

    const-string v4, "time_clock"

    const-string v6, "Main > Time Options > Clock (System Time)"

    const-string v1, "time_clock_sub"

    const-string v2, "time_ops"

    const-string v3, "Clock (System Time)"

    const-string v7, "Real-time Android system clock overlay (Digital / Analogue) \u2014 Class A."

    const-string v8, "clock time overlay hud"

    invoke-static/range {v1 .. v8}, La/i;->K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v1, "time_clock"

    const-string v2, "Clock Display"

    const-string v3, "time_clock_mode"

    const/4 v4, 0x5

    invoke-static {v3, v1, v2, v4, v5}, Lc/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILe/j;)Le/b;

    move-result-object v1

    const-string v2, "Main > Time Options > Clock (System Time) > Clock Display"

    iput-object v2, v1, Le/b;->e:Ljava/lang/String;

    const-string v2, "Shows a lightweight live system clock pill (1 Hz update only while enabled; 0 work when Off)."

    iput-object v2, v1, Le/b;->h:Ljava/lang/String;

    const-string v2, "clock digital analogue hud time"

    iput-object v2, v1, Le/b;->i:Ljava/lang/String;

    const-string v2, "Analogue"

    const-string v3, "Off"

    const-string v4, "Digital"

    filled-new-array {v3, v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v2, Le/d;

    invoke-direct {v2, v1}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v2}, Le/i;->h(Le/d;)V

    const-string v7, "Freezes in-game time of day."

    const-string v8, "pause freeze time"

    const-string v3, "time_pause"

    const-string v4, "time_ops"

    const-string v5, "Pause Clock Time"

    const-string v6, "Main > Time Options > Pause Clock Time"

    const/4 v9, 0x2

    invoke-static/range {v3 .. v9}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-string v5, "Main > Time Options > Sync With System Time"

    const-string v6, "Matches GTA V clock to real Android local time."

    const-string v2, "time_sync"

    const-string v3, "time_ops"

    const-string v4, "Sync With System Time"

    const-string v7, "sync clock real time"

    const/4 v8, 0x3

    invoke-static/range {v2 .. v8}, La/i;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-wide/high16 v10, 0x4037000000000000L    # 23.0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    const-string v2, "time_hour"

    const-string v3, "time_ops"

    const-string v4, "Hour"

    const-string v5, "Main > Time Options > Hour"

    const-string v6, "Set in-game hour (0-23)."

    const-string v7, "hour noon midnight"

    const-wide/16 v8, 0x0

    const/4 v14, 0x0

    const-wide/high16 v15, 0x4028000000000000L    # 12.0

    invoke-static/range {v2 .. v16}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-wide v10, 0x404d800000000000L    # 59.0

    const-string v2, "time_minute"

    const-string v3, "time_ops"

    const-string v4, "Minute"

    const-string v5, "Main > Time Options > Minute"

    const-string v6, "Set in-game minute (0-59)."

    const-string v7, "minute clock"

    const-wide/16 v15, 0x0

    invoke-static/range {v2 .. v16}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const-wide v12, 0x3fb999999999999aL    # 0.1

    const-string v2, "time_scale"

    const-string v3, "time_ops"

    const-string v4, "World Speed"

    const-string v5, "Main > Time Options > World Speed"

    const-string v6, "Game time scale (0.0 slow-mo to 1.0 normal)."

    const-string v7, "slow motion world speed"

    const/4 v14, 0x1

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v2 .. v16}, La/i;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    return-void
.end method

.method public static H(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static I(I)D
    .locals 8

    invoke-static {p0}, La/i;->H(I)I

    move-result v0

    invoke-static {v0}, La/i;->A(I)D

    move-result-wide v0

    invoke-static {p0}, La/i;->v(I)I

    move-result v2

    invoke-static {v2}, La/i;->A(I)D

    move-result-wide v2

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, La/i;->A(I)D

    move-result-wide v4

    const-wide v6, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v0, v6

    const-wide v6, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v2, v6

    add-double/2addr v2, v0

    const-wide v0, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v4, v0

    add-double/2addr v4, v2

    return-wide v4
.end method

.method public static J(Landroid/content/Context;F)F
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method public static K(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;
    .locals 2

    new-instance v0, Le/b;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object p3, v0, Le/b;->f:Ljava/lang/String;

    invoke-virtual {v0, p4}, Le/b;->a(Le/j;)V

    iput-object p5, v0, Le/b;->e:Ljava/lang/String;

    iput-object p6, v0, Le/b;->h:Ljava/lang/String;

    iput-object p7, v0, Le/b;->i:Ljava/lang/String;

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static L(IID)I
    .locals 10

    invoke-static {p1}, La/i;->n(I)I

    move-result p1

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    invoke-static {p0, p1}, La/i;->o(II)D

    move-result-wide v1

    cmpl-double v1, v1, p2

    if-ltz v1, :cond_0

    return p0

    :cond_0
    invoke-static {p1}, La/i;->I(I)D

    move-result-wide v1

    const-wide v3, 0x3fd6666666666666L    # 0.35

    cmpg-double v1, v1, v3

    const/4 v2, -0x1

    if-gez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    const/4 v3, 0x1

    :goto_1
    const/16 v4, 0x14

    if-gt v3, v4, :cond_3

    int-to-float v4, v3

    const/high16 v5, 0x41a00000    # 20.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {p0}, La/i;->H(I)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v1}, La/i;->H(I)I

    move-result v6

    invoke-static {p0}, La/i;->H(I)I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {p0}, La/i;->v(I)I

    move-result v6

    int-to-float v6, v6

    invoke-static {v1}, La/i;->v(I)I

    move-result v7

    invoke-static {p0}, La/i;->v(I)I

    move-result v8

    sub-int/2addr v7, v8

    int-to-float v7, v7

    mul-float/2addr v7, v4

    add-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    and-int/lit16 v7, p0, 0xff

    int-to-float v8, v7

    and-int/lit16 v9, v1, 0xff

    sub-int/2addr v9, v7

    int-to-float v7, v9

    mul-float/2addr v7, v4

    add-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v7, 0xff

    invoke-static {v7, v5, v6, v4}, La/i;->c(IIII)I

    move-result v4

    invoke-static {v4, p1}, La/i;->o(II)D

    move-result-wide v5

    cmpl-double v5, v5, p2

    if-ltz v5, :cond_2

    return v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    invoke-static {v2, p1}, La/i;->o(II)D

    move-result-wide p2

    invoke-static {v0, p1}, La/i;->o(II)D

    move-result-wide p0

    cmpl-double p0, p2, p0

    if-ltz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public static M(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, La/i;->a:Z

    if-eqz v0, :cond_0

    const-string v0, "D4Trainer"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static N(II)I
    .locals 1

    invoke-static {p1}, La/i;->k(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static O(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;
    .locals 5

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p0, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p1}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    add-int/lit8 v3, v0, 0x1

    sub-int/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int/2addr v1, v0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v3, Ld/h;

    invoke-direct {v3, v0, v0, v2, v1}, Ld/h;-><init>(IIII)V

    return-object v3
.end method

.method public static P(IILd/h;II)Ld/f;
    .locals 10

    invoke-static/range {p0 .. p4}, La/i;->l(IILd/h;II)Ld/f;

    move-result-object v0

    iget v1, v0, Ld/f;->a:I

    iget v2, v0, Ld/f;->b:I

    const/4 v3, 0x1

    invoke-static {v3, p3}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget v6, p2, Ld/h;->a:I

    iget v7, p2, Ld/h;->c:I

    sub-int/2addr v7, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v8, p2, Ld/h;->b:I

    iget v9, p2, Ld/h;->d:I

    sub-int/2addr v9, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    sub-int v3, v1, v6

    move v4, v6

    move v5, v2

    sub-int v0, v7, v1

    if-ge v0, v3, :cond_0

    move v3, v0

    move v4, v7

    move v5, v2

    :cond_0
    sub-int v0, v2, v8

    if-ge v0, v3, :cond_1

    move v3, v0

    move v4, v1

    move v5, v8

    :cond_1
    sub-int v0, v9, v2

    if-ge v0, v3, :cond_2

    move v4, v1

    move v5, v9

    :cond_2
    new-instance v0, Ld/f;

    invoke-direct {v0, v4, v5}, Ld/f;-><init>(II)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;
    .locals 2

    new-instance v0, Le/b;

    const/16 v1, 0x8

    invoke-direct {v0, p0, p1, p2, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->a:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    const-string p0, "color rgb hex "

    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Le/b;->i:Ljava/lang/String;

    iput p5, v0, Le/b;->v:I

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Le/d;
    .locals 2

    new-instance v0, Le/b;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, p2, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->a:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    iput-boolean p6, v0, Le/b;->r:Z

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static c(IIII)I
    .locals 0

    invoke-static {p0}, La/i;->k(I)I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    invoke-static {p1}, La/i;->k(I)I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    invoke-static {p2}, La/i;->k(I)I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    invoke-static {p3}, La/i;->k(I)I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;
    .locals 2

    new-instance v0, Le/b;

    const/4 v1, 0x3

    invoke-direct {v0, p0, p1, p2, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->b:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static varargs e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Le/d;
    .locals 2

    new-instance v0, Le/b;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1, p2, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->b:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    const/4 p0, 0x0

    invoke-virtual {v0, p0, p6}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDID)Le/d;
    .locals 10

    new-instance v0, Le/b;

    const/4 v1, 0x4

    invoke-direct {v0, p0, p1, p2, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->b:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    move-wide/from16 v1, p6

    move-wide/from16 v3, p8

    move-wide/from16 v5, p10

    move/from16 v7, p12

    move-wide/from16 v8, p13

    invoke-virtual/range {v0 .. v9}, Le/b;->c(DDDID)V

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Le/d;
    .locals 1

    new-instance p6, Le/b;

    const/4 v0, 0x2

    invoke-direct {p6, p0, p1, p2, v0}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->b:Le/j;

    invoke-virtual {p6, p0}, Le/b;->a(Le/j;)V

    iput-object p3, p6, Le/b;->e:Ljava/lang/String;

    iput-object p4, p6, Le/b;->h:Ljava/lang/String;

    iput-object p5, p6, Le/b;->i:Ljava/lang/String;

    const/4 p0, 0x0

    iput-boolean p0, p6, Le/b;->r:Z

    new-instance p0, Le/d;

    invoke-direct {p0, p6}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static h(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget v2, p1, Lg/a;->h:I

    const/16 v3, 0xf8

    invoke-static {v2, v3}, La/i;->N(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v2, 0xc

    iget v3, p1, Lg/a;->w:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    iget p1, p1, Lg/a;->q:I

    invoke-virtual {v1, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public static i(Landroid/content/Context;Lg/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLc/u;)Landroid/widget/LinearLayout;
    .locals 6

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object p1

    :goto_0
    invoke-static {p0, p1}, La/i;->h(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "sans-serif"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v1, v4}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p2, p1, Lg/a;->i:I

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41880000    # 17.0f

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/high16 p2, 0x41400000    # 12.0f

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p3, p1, Lg/a;->v:I

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p3, 0x40800000    # 4.0f

    invoke-static {p0, p3}, La/i;->r(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v3, v4, p3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1
    new-instance p3, Landroid/widget/EditText;

    invoke-direct {p3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    if-eqz p5, :cond_2

    const/16 p5, 0x3002

    goto :goto_1

    :cond_2
    const p5, 0x80001

    :goto_1
    invoke-virtual {p3, p5}, Landroid/widget/TextView;->setInputType(I)V

    const p5, 0x12000006

    invoke-virtual {p3, p5}, Landroid/widget/TextView;->setImeOptions(I)V

    iget p5, p1, Lg/a;->i:I

    invoke-virtual {p3, p5}, Landroid/widget/TextView;->setTextColor(I)V

    iget p5, p1, Lg/a;->j:I

    invoke-virtual {p3, p5}, Landroid/widget/TextView;->setHintTextColor(I)V

    if-eqz p4, :cond_3

    goto :goto_2

    :cond_3
    const-string p4, ""

    :goto_2
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/EditText;->setSelection(I)V

    const/high16 p4, 0x41800000    # 16.0f

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p5, 0x42400000    # 48.0f

    invoke-static {p0, p5}, La/i;->r(Landroid/content/Context;F)I

    move-result p5

    invoke-virtual {p3, p5}, Landroid/view/View;->setMinimumHeight(I)V

    new-instance p5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1}, Lg/a;->i()Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, -0xe0a07

    goto :goto_3

    :cond_4
    const v1, -0xe5ded0

    :goto_3
    invoke-virtual {p5, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v1, p1, Lg/a;->w:I

    add-int/lit8 v1, v1, -0x2

    const/16 v2, 0xa

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p5, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iget v2, p1, Lg/a;->n:I

    invoke-virtual {p5, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p3, p5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p3, p2, p2, p2, p2}, Landroid/view/View;->setPadding(IIII)V

    new-instance p2, Lc/h;

    invoke-direct {p2, p0, p3, p6}, Lc/h;-><init>(Landroid/content/Context;Landroid/widget/EditText;Lc/u;)V

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p5, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x800005

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {p0, p4}, La/i;->r(Landroid/content/Context;F)I

    move-result p4

    invoke-virtual {p2, v4, p4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1}, Lg/a;->i()Z

    move-result p4

    if-eqz p4, :cond_5

    const p4, -0x1d1710

    goto :goto_4

    :cond_5
    const p4, -0xdcd4c5

    :goto_4
    iget v2, p1, Lg/a;->i:I

    iget v3, p1, Lg/a;->w:I

    const-string v4, "Cancel"
    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4

    invoke-static {p0, v4, p4, v2, v3}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p4

    new-instance v2, Lc/i;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p3, p6, v3}, Lc/i;-><init>(Landroid/content/Context;Landroid/widget/EditText;Lc/u;I)V

    invoke-virtual {p4, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p2, p4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget p4, p1, Lg/a;->n:I

    const-wide/high16 v1, 0x4012000000000000L    # 4.5

    invoke-static {p5, p4, v1, v2}, La/i;->L(IID)I

    move-result p4

    iget p5, p1, Lg/a;->n:I

    iget p1, p1, Lg/a;->w:I

    const-string v1, "Apply"
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1

    invoke-static {p0, v1, p5, p4, p1}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    new-instance p4, Lc/i;

    const/4 p5, 0x1

    invoke-direct {p4, p0, p3, p6, p5}, Lc/i;-><init>(Landroid/content/Context;Landroid/widget/EditText;Lc/u;I)V

    invoke-virtual {p1, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, Lc/j;

    const/4 p2, 0x0

    invoke-direct {p1, p3, p0, p2}, Lc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p3, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-object v0
.end method

.method public static j(F)F
    .locals 2

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    cmpg-float v0, p0, v1

    if-gez v0, :cond_1

    return v1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_2

    return v0

    :cond_2
    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public static k(I)I
    .locals 1

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    return v0

    :cond_1
    return p0
.end method

.method public static l(IILd/h;II)Ld/f;
    .locals 3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iget v1, p2, Ld/h;->c:I

    sub-int/2addr v1, p3

    iget p3, p2, Ld/h;->a:I

    invoke-static {p3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p2, Ld/h;->d:I

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    sub-int/2addr v2, p4

    iget p2, p2, Ld/h;->b:I

    invoke-static {p2, v2}, Ljava/lang/Math;->max(II)I

    move-result p4

    new-instance v0, Ld/f;

    if-ge v1, p3, :cond_0

    goto :goto_0

    :cond_0
    if-ge p0, p3, :cond_1

    :goto_0
    move p0, p3

    goto :goto_1

    :cond_1
    if-le p0, v1, :cond_2

    move p0, v1

    :cond_2
    :goto_1
    if-ge p4, p2, :cond_3

    goto :goto_2

    :cond_3
    if-ge p1, p2, :cond_4

    :goto_2
    move p1, p2

    goto :goto_3

    :cond_4
    if-le p1, p4, :cond_5

    move p1, p4

    :cond_5
    :goto_3
    invoke-direct {v0, p0, p1}, Ld/f;-><init>(II)V

    return-object v0
.end method

.method public static m(Ljava/lang/String;Ljava/lang/String;)La/c;
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    if-eqz p0, :cond_1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    const-string p0, ""

    :goto_1
    const-string v2, "-straightintofreemode"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "-roshost="

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "-fuzzybuild="

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz v2, :cond_2

    new-instance p0, La/c;

    const-string p1, "Online (Freemode)"

    invoke-direct {p0, p1, v1}, La/c;-><init>(Ljava/lang/String;Z)V

    return-object p0

    :cond_2
    if-nez p1, :cond_4

    if-nez v3, :cond_4

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    new-instance p0, La/c;

    const-string p1, "Story (Offline)"

    invoke-direct {p0, p1, v0}, La/c;-><init>(Ljava/lang/String;Z)V

    return-object p0

    :cond_4
    :goto_2
    new-instance p0, La/c;

    const-string p1, "GWSC Connected Session"

    invoke-direct {p0, p1, v1}, La/c;-><init>(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public static n(I)I
    .locals 6

    ushr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    if-lt v0, v1, :cond_0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0

    :cond_0
    const v2, -0xefeff0

    if-gtz v0, :cond_1

    return v2

    :cond_1
    int-to-float v0, v0

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v0, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v0

    invoke-static {p0}, La/i;->H(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    invoke-static {v2}, La/i;->H(I)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    add-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {p0}, La/i;->v(I)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v0

    invoke-static {v2}, La/i;->v(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v3

    add-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    and-int/2addr p0, v1

    int-to-float p0, p0

    mul-float/2addr p0, v0

    const/16 v0, 0x10

    int-to-float v0, v0

    mul-float/2addr v0, v3

    add-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v1, v4, v2, p0}, La/i;->c(IIII)I

    move-result p0

    return p0
.end method

.method public static o(II)D
    .locals 5

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    invoke-static {p0}, La/i;->I(I)D

    move-result-wide v1

    or-int p0, p1, v0

    invoke-static {p0}, La/i;->I(I)D

    move-result-wide p0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide v0, 0x3fa999999999999aL    # 0.05

    add-double/2addr v3, v0

    add-double/2addr p0, v0

    div-double/2addr v3, p0

    return-wide v3
.end method

.method public static p(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, La/i;->a:Z

    if-eqz v0, :cond_0

    const-string v0, "D4Trainer"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static q(FFLd/h;II)Ld/f;
    .locals 4

    invoke-virtual {p2}, Ld/h;->b()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p2}, Ld/h;->a()I

    move-result v2

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p0}, La/i;->j(F)F

    move-result p0

    int-to-float v0, v0

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iget v0, p2, Ld/h;->a:I

    add-int/2addr p0, v0

    invoke-static {p1}, La/i;->j(F)F

    move-result p1

    int-to-float v0, v1

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v0, p2, Ld/h;->b:I

    add-int/2addr p1, v0

    invoke-static {p0, p1, p2, p3, p4}, La/i;->l(IILd/h;II)Ld/f;

    move-result-object p0

    return-object p0
.end method

.method public static r(Landroid/content/Context;F)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static s(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-boolean v0, La/i;->a:Z

    if-eqz v0, :cond_0

    const-string v0, "D4Trainer"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method

.method public static t(Landroid/content/Context;Landroid/view/WindowManager;)[I
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    filled-new-array {v1, v0}, [I

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    if-eqz p1, :cond_1

    :try_start_1
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget p1, v0, Landroid/graphics/Point;->x:I

    if-lez p1, :cond_1

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-lez v0, :cond_1

    filled-new-array {p1, v0}, [I

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p1, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    filled-new-array {p1, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static u(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;
    .locals 8

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p0, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v3

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    iget v3, v1, Landroid/graphics/Insets;->left:I

    add-int/2addr v3, v0

    iget v4, v1, Landroid/graphics/Insets;->top:I

    add-int/2addr v4, v0

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v6

    iget v7, v1, Landroid/graphics/Insets;->right:I

    sub-int/2addr v6, v7

    sub-int/2addr v6, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v2, v1

    sub-int/2addr v2, v0

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v2, Ld/h;

    invoke-direct {v2, v3, v4, v5, v1}, Ld/h;-><init>(IIII)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p1, p0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    new-instance p1, Ld/h;

    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget p0, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr p0, v0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {p1, v0, v0, v2, p0}, Ld/h;-><init>(IIII)V

    return-object p1

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    new-instance p1, Ld/h;

    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr p0, v0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {p1, v0, v0, v2, p0}, Ld/h;-><init>(IIII)V

    return-object p1
.end method

.method public static v(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static w(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 1

    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public static x(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;
    .locals 3

    new-instance v0, Le/b;

    const/16 v1, 0xa

    const-string v2, "settings_about"

    invoke-direct {v0, p0, v2, p1, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object p0, Le/j;->a:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    iput-object p2, v0, Le/b;->e:Ljava/lang/String;

    iput-object p3, v0, Le/b;->h:Ljava/lang/String;

    const-string p0, "about info "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Le/b;->i:Ljava/lang/String;

    iput-object p4, v0, Le/b;->w:Ljava/lang/String;

    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method public static y(Landroid/content/ContextWrapper;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    sput-boolean p0, La/i;->a:Z

    return-void
.end method

.method public static z(Landroid/content/Context;Landroid/view/WindowManager;)Z
    .locals 3

    invoke-static {p0, p1}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object p1

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    aget p1, p1, v2

    if-eq v1, p1, :cond_1

    if-le v1, p1, :cond_0

    return v2

    :cond_0
    return v0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method
