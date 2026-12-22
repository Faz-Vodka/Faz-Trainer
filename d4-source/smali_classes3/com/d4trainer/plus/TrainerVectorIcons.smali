.class public final Lcom/d4trainer/plus/TrainerVectorIcons;
.super Ljava/lang/Object;
.source "TrainerVectorIcons.java"


# static fields
.field public static final ICON_BACK:I = 0x11

.field public static final ICON_BOLT:I = 0xb

.field public static final ICON_CAR:I = 0x0

.field public static final ICON_CAR_PLUS:I = 0xe

.field public static final ICON_CHECK_CIRCLE:I = 0x17

.field public static final ICON_CHEVRON_LEFT:I = 0x1a

.field public static final ICON_CHEVRON_RIGHT:I = 0x19

.field public static final ICON_CLOCK:I = 0x7

.field public static final ICON_CLOSE:I = 0x14

.field public static final ICON_CLOUDSUN:I = 0x3

.field public static final ICON_CROSSHAIR:I = 0x2

.field public static final ICON_CUBE:I = 0x4

.field public static final ICON_DOOR:I = 0x1e

.field public static final ICON_EXPAND:I = 0x13

.field public static final ICON_GAMEPAD:I = 0x1f

.field public static final ICON_GAUGE:I = 0xc

.field public static final ICON_GEAR:I = 0x5

.field public static final ICON_GLOBE:I = 0x8

.field public static final ICON_INFO_CIRCLE:I = 0x18

.field public static final ICON_LOCK:I = 0x20

.field public static final ICON_MENU_GRID:I = 0x21

.field public static final ICON_MINIMIZE:I = 0x12

.field public static final ICON_PALETTE:I = 0x1d

.field public static final ICON_PIN:I = 0x1

.field public static final ICON_PLAY:I = 0xf

.field public static final ICON_POWER:I = 0x22

.field public static final ICON_PUZZLE:I = 0xa

.field public static final ICON_SEARCH:I = 0x10

.field public static final ICON_SHIELD:I = 0x1b

.field public static final ICON_SLIDER:I = 0x1c

.field public static final ICON_STAR:I = 0x15

.field public static final ICON_STAR_FILLED:I = 0x16

.field public static final ICON_TRASH:I = 0xd

.field public static final ICON_USER:I = 0x6

.field public static final ICON_WRENCH:I = 0x9

.field private static final PATH:Landroid/graphics/Path;

.field private static final P_FILL:Landroid/graphics/Paint;

.field private static final P_STROKE:Landroid/graphics/Paint;

.field private static final RF:Landroid/graphics/RectF;

.field private static final RF2:Landroid/graphics/RectF;

.field public static final VEH_BOAT:I = 0x9

.field public static final VEH_EMERGENCY:I = 0xa

.field public static final VEH_HELI:I = 0x7

.field public static final VEH_MOTO:I = 0x5

.field public static final VEH_MUSCLE:I = 0x3

.field public static final VEH_OFFROAD:I = 0x6

.field public static final VEH_PLANE:I = 0x8

.field public static final VEH_SEDAN:I = 0x2

.field public static final VEH_SPORTS:I = 0x1

.field public static final VEH_SUPER:I = 0x0

.field public static final VEH_SUV:I = 0x4

.field public static final VEH_TRUCK:I = 0xb


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF2:Landroid/graphics/RectF;

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static classifyVehicle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    const-string v0, ""

    if-eqz p0, :cond_0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p1, :cond_1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string p1, "super"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1b

    const-string p1, "open wheel"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_b

    :cond_2
    const-string p1, "sport"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    const-string p1, "muscle"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p0, 0x3

    return p0

    :cond_4
    const-string p1, "moto"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v1, 0x5

    if-nez p1, :cond_1a

    const-string p1, "cycle"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1a

    const-string p1, "bike"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto/16 :goto_a

    :cond_5
    const-string p1, "off-road"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_19

    const-string p1, "offroad"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto/16 :goto_9

    :cond_6
    const-string p1, "heli"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v2, 0x7

    if-eqz p1, :cond_7

    return v2

    :cond_7
    const-string p1, "plane"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/16 v3, 0x8

    if-nez p1, :cond_18

    const-string p1, "jet"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto/16 :goto_8

    :cond_8
    const-string p1, "boat"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_9

    const/16 p0, 0x9

    return p0

    :cond_9
    const-string p1, "emerg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/16 v4, 0xa

    if-nez p1, :cond_17

    const-string p1, "police"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto/16 :goto_7

    :cond_a
    const-string v5, "suv"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_16

    const-string v5, "van"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_b

    goto/16 :goto_6

    :cond_b
    const-string v5, "comm"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    const-string v5, "indust"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    const-string v5, "mil"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    const-string v5, "serv"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    const-string v5, "util"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    const-string v5, "train"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_c

    goto/16 :goto_5

    :cond_c
    const-string p0, "bati"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_14

    const-string p0, "akuma"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_14

    const-string p0, "hakuchou"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_14

    const-string p0, "sanchez"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_14

    const-string p0, "faggio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_4

    :cond_d
    const-string p0, "buzzard"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_13

    const-string p0, "savage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_13

    const-string p0, "maverick"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_13

    const-string p0, "frogger"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_3

    :cond_e
    const-string p0, "hydra"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "lazer"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "luxor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "titan"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_2

    :cond_f
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_11

    const-string p0, "fbi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_11

    const-string p0, "sheriff"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_11

    const-string p0, "ambulance"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_1

    :cond_10
    const/4 p0, 0x2

    return p0

    :cond_11
    :goto_1
    return v4

    :cond_12
    :goto_2
    return v3

    :cond_13
    :goto_3
    return v2

    :cond_14
    :goto_4
    return v1

    :cond_15
    :goto_5
    const/16 p0, 0xb

    return p0

    :cond_16
    :goto_6
    const/4 p0, 0x4

    return p0

    :cond_17
    :goto_7
    return v4

    :cond_18
    :goto_8
    return v3

    :cond_19
    :goto_9
    const/4 p0, 0x6

    return p0

    :cond_1a
    :goto_a
    return v1

    :cond_1b
    :goto_b
    const/4 p0, 0x0

    return p0
.end method

.method private static drawBackArrow(Landroid/graphics/Canvas;FFFF)V
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3f147ae1    # 0.58f

    mul-float/2addr p4, p3

    sub-float v1, p1, p4

    const p4, 0x3f23d70a    # 0.64f

    mul-float/2addr p4, p3

    add-float v3, p1, p4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, p2

    move-object v0, p0

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const p2, 0x3d23d70a    # 0.04f

    mul-float/2addr p2, p3

    sub-float p2, p1, p2

    const p4, 0x3f0a3d71    # 0.54f

    mul-float/2addr p4, p3

    sub-float v1, v2, p4

    invoke-virtual {p0, p2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p3, v1

    sub-float/2addr p1, p3

    invoke-virtual {p0, p1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float p1, v2, p4

    invoke-virtual {p0, p2, p1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p0, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawBolt(Landroid/graphics/Canvas;FFF)V
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, p3

    sub-float v3, p2, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr v1, p3

    sub-float v3, p1, v1

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3ca3d70a    # 0.02f

    mul-float/2addr v3, p3

    sub-float v5, p1, v3

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, p3

    sub-float v4, p1, v4

    add-float/2addr v2, p2

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v1, p1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr p3, v2

    sub-float/2addr p2, p3

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr p1, v3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawCarFront(Landroid/graphics/Canvas;FFFIF)V
    .locals 7

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, p3

    sub-float v2, p1, v1

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, p3

    sub-float v4, p1, v2

    const v5, 0x3f1eb852    # 0.62f

    mul-float/2addr v5, p3

    sub-float v5, p2, v5

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float v4, p1, v2

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v1, p1

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, p3

    add-float v3, p1, v1

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v2, p2

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v1, p1, v1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v1, 0x3f428f5c    # 0.76f

    mul-float/2addr v1, p3

    sub-float v2, p1, v1

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, p3

    add-float/2addr v3, p2

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, p3

    sub-float v5, p1, v4

    const v6, 0x3f47ae14    # 0.78f

    mul-float/2addr v6, p3

    add-float/2addr v6, p2

    invoke-virtual {v0, v2, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr p5, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, p5, p5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    add-float/2addr v4, p1

    add-float/2addr v1, p1

    invoke-virtual {v0, v4, v3, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, p5, p5, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {p4}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result p5

    const/16 v0, 0x78

    if-le p5, v0, :cond_0

    const p5, -0x1ff1e9dc

    goto :goto_0

    :cond_0
    const p5, -0x2f000001

    :goto_0
    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3f051eb8    # 0.52f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    invoke-virtual {p5, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, p3

    sub-float v3, p1, v1

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, p3

    sub-float v4, p2, v4

    invoke-virtual {p5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v1, p1

    invoke-virtual {p5, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v0, p1

    invoke-virtual {p5, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const p5, 0x3f0a3d71    # 0.54f

    mul-float/2addr p5, p3

    sub-float v0, p1, p5

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p3

    add-float/2addr p2, v1

    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr p3, v1

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, p2, p3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr p1, p5

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p3, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private static drawCarPlus(Landroid/graphics/Canvas;FFFFF)V
    .locals 7

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, p3

    sub-float v2, p1, v0

    const v0, 0x3d23d70a    # 0.04f

    mul-float/2addr v0, p3

    add-float v3, p2, v0

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v4, p3, v0

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v5

    move-object v1, p0

    move v6, p5

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCarFront(Landroid/graphics/Canvas;FFFIF)V

    const p5, 0x3f19999a    # 0.6f

    mul-float/2addr p5, p3

    add-float v0, p1, p5

    const p1, 0x3f0a3d71    # 0.54f

    mul-float/2addr p1, p3

    sub-float/2addr p2, p1

    const p1, 0x3e8f5c29    # 0.28f

    mul-float v1, p3, p1

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p4, p3

    const p3, 0x3fcccccd    # 1.6f

    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sub-float p1, v0, v1

    add-float p3, v0, v1

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move p4, p2

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move p1, p2

    sub-float p2, p1, v1

    add-float p4, p1, v1

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move p3, v0

    move p1, v0

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawCheckCircle(Landroid/graphics/Canvas;FFFIF)V
    .locals 2

    const v0, 0x3f570a3d    # 0.84f

    mul-float/2addr v0, p3

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-static {p4}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result v0

    const/16 v1, 0x7d

    if-le v0, v1, :cond_0

    const v0, -0xf5ece2

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3f733333    # 0.95f

    mul-float/2addr p5, v1

    const v1, 0x3fe66666    # 1.8f

    invoke-static {v1, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    const v1, 0x3ca3d70a    # 0.02f

    mul-float/2addr v1, p3

    add-float/2addr v1, p2

    invoke-virtual {p5, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p3

    add-float/2addr v1, p2

    invoke-virtual {p5, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, p3

    add-float/2addr p1, v0

    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    invoke-virtual {p5, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private static drawClock(Landroid/graphics/Canvas;FFFF)V
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, p3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v0, 0x3ee66666    # 0.45f

    mul-float/2addr v0, p3

    sub-float v0, p2, v0

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, p1

    move v1, p1

    move v2, p2

    move v4, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, p3

    add-float v3, p1, v0

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, p3

    add-float v4, p2, v0

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawCloudSun(Landroid/graphics/Canvas;FFFF)V
    .locals 20

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3f666666    # 0.9f

    mul-float v1, v1, p4

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3e6147ae    # 0.22f

    mul-float v0, v0, p3

    add-float v2, p1, v0

    const v1, 0x3e8f5c29    # 0.28f

    mul-float v1, v1, p3

    sub-float v7, p2, v1

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v3, 0x3eae147b    # 0.34f

    mul-float v3, v3, p3

    sub-float v4, v2, v3

    sub-float v5, v7, v3

    add-float v6, v2, v3

    add-float/2addr v3, v7

    invoke-virtual {v1, v4, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v9, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/4 v12, 0x0

    sget-object v13, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const/high16 v10, 0x43520000    # 210.0f

    const/high16 v11, 0x43390000    # 185.0f

    move-object/from16 v8, p0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v1, 0x3f051eb8    # 0.52f

    mul-float v9, p3, v1

    sub-float v3, v7, v9

    const v1, 0x3f333333    # 0.7f

    mul-float v1, v1, p3

    sub-float v5, v7, v1

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float v1, v1, p3

    add-float v15, v2, v1

    const v1, 0x3ec28f5c    # 0.38f

    mul-float v1, v1, p3

    sub-float v16, v7, v1

    const v1, 0x3f0f5c29    # 0.56f

    mul-float v1, v1, p3

    add-float v17, v2, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v3, v3, p3

    sub-float v18, v7, v3

    sget-object v19, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object/from16 v14, p0

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v3, 0x3f0a3d71    # 0.54f

    mul-float v3, v3, p3

    add-float v4, v2, v3

    const v3, 0x3f3851ec    # 0.72f

    mul-float v3, v3, p3

    add-float v6, v2, v3

    sget-object v8, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v5, v7

    move-object/from16 v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, p3

    sub-float v15, v2, v3

    sub-float v17, v2, v9

    sget-object v19, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v1, p1, v1

    const v3, 0x3f28f5c3    # 0.66f

    mul-float v3, v3, p3

    add-float v3, p2, v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3ef5c28f    # 0.48f

    mul-float v2, v2, p3

    add-float v2, p1, v2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v2, 0x3e23d70a    # 0.16f

    mul-float v2, v2, p3

    add-float v2, p1, v2

    const v4, 0x3da3d70a    # 0.08f

    mul-float v4, v4, p3

    add-float v4, p2, v4

    const v5, 0x3f428f5c    # 0.76f

    mul-float v5, v5, p3

    add-float v5, p1, v5

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/high16 v4, 0x42b40000    # 90.0f

    const/high16 v5, -0x3ccc0000    # -180.0f

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF2:Landroid/graphics/RectF;

    const v2, 0x3ee147ae    # 0.44f

    mul-float v2, v2, p3

    sub-float v2, p1, v2

    sub-float v0, p2, v0

    const v4, 0x3ea3d70a    # 0.32f

    mul-float v4, v4, p3

    add-float v4, p1, v4

    add-float v9, p2, v9

    invoke-virtual {v1, v2, v0, v4, v9}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF2:Landroid/graphics/RectF;

    const/high16 v2, -0x3e600000    # -20.0f

    const/high16 v4, -0x3cdb0000    # -165.0f

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v1, 0x3f570a3d    # 0.84f

    mul-float v1, v1, p3

    sub-float v1, p1, v1

    const v2, 0x3d75c28f    # 0.06f

    mul-float v2, v2, p3

    add-float v2, p2, v2

    const v4, 0x3e75c28f    # 0.24f

    mul-float v4, v4, p3

    sub-float v4, p1, v4

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/high16 v2, 0x43700000    # 240.0f

    const/high16 v3, -0x3cea0000    # -150.0f

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v14, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawCrosshair(Landroid/graphics/Canvas;FFFF)V
    .locals 8

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v2, 0x3f28f5c3    # 0.66f

    mul-float/2addr v2, p3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v2, 0x3f75c28f    # 0.96f

    mul-float v6, p3, v2

    sub-float v2, p2, v6

    const v3, 0x3eae147b    # 0.34f

    mul-float v7, p3, v3

    sub-float v4, p2, v7

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, p1

    move-object v0, p0

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, p2, v7

    add-float v4, p2, v6

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v1, p1, v6

    sub-float v3, p1, v7

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, p2

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, p1, v7

    add-float v3, p1, v6

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3e051eb8    # 0.13f

    mul-float/2addr v1, p3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawCube(Landroid/graphics/Canvas;FFFF)V
    .locals 9

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, p3

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, p3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v4, 0x3f6147ae    # 0.88f

    mul-float/2addr v4, p3

    sub-float v5, p2, v4

    invoke-virtual {v3, p1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float v6, p1, v0

    sub-float v7, p2, v2

    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v2, p2

    invoke-virtual {v3, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v4, p2

    invoke-virtual {v3, p1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v8, p1, v0

    invoke-virtual {v3, v8, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, p1

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, v6

    move v4, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawDoor(Landroid/graphics/Canvas;FFFF)V
    .locals 10

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    const v1, 0x3f23d70a    # 0.64f

    mul-float/2addr v1, p3

    add-float v2, p2, v1

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, p3

    sub-float v4, p2, v3

    invoke-virtual {p4, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    const v4, 0x3f2e147b    # 0.68f

    mul-float/2addr v4, p3

    sub-float v4, p2, v4

    invoke-virtual {p4, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v1, p1

    invoke-virtual {p4, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p4, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->close()V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p4, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-float v5, p1, v3

    const p4, 0x3d75c28f    # 0.06f

    mul-float/2addr p4, p3

    add-float v6, p2, p4

    const p2, 0x3ed70a3d    # 0.42f

    mul-float/2addr p3, p2

    add-float v7, p1, p3

    sget-object v9, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v8, v6

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawGamepad(Landroid/graphics/Canvas;FFFF)V
    .locals 6

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, p3

    sub-float v3, p1, v2

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, p3

    sub-float v5, p2, v4

    add-float/2addr v2, p1

    add-float/2addr v4, p2

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, p3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v1, 0x3f051eb8    # 0.52f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, p3

    sub-float v3, p1, v2

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, p2

    move-object v0, p0

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, p3

    sub-float v2, p2, v0

    add-float v4, p2, v0

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, v1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, p3

    sub-float v3, p2, v2

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    add-float v3, p2, v2

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawGauge(Landroid/graphics/Canvas;FFFF)V
    .locals 7

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v1, 0x3f51eb85    # 0.82f

    mul-float/2addr v1, p3

    sub-float v2, p1, v1

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    add-float/2addr v1, p1

    const v4, 0x3f828f5c    # 1.02f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/4 v4, 0x0

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const/high16 v2, 0x433e0000    # 190.0f

    const/high16 v3, 0x43200000    # 160.0f

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, 0x3e851eb8    # 0.26f

    mul-float/2addr v0, p3

    add-float v2, p2, v0

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, p3

    add-float v3, p1, v1

    sub-float v4, p2, v0

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object v0, p0

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, p3

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, p3

    sub-float v3, p1, v2

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, p3

    sub-float v4, p2, v4

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, p3

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float v1, p1, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawGear(Landroid/graphics/Canvas;FFFI)V
    .locals 11

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v0, p3

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    int-to-double v1, v0

    const-wide v3, 0x3fe921fb54442d18L    # 0.7853981633974483

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v3, p3

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v4, v3, v2

    add-float v6, p1, v4

    mul-float/2addr v1, p3

    mul-float/2addr v2, v1

    add-float v7, p2, v2

    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v2

    add-float v8, p1, v3

    mul-float/2addr v1, v2

    add-float v9, p2, v1

    sget-object v10, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move-object v5, p0

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-static {p4}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result p0

    const/16 v0, 0x78

    if-le p0, v0, :cond_1

    const p0, -0x11f1e9dc

    goto :goto_1

    :cond_1
    const p0, -0x1f000001

    :goto_1
    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3e8f5c29    # 0.28f

    mul-float/2addr p3, p0

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, p2, p3, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private static drawGlobe(Landroid/graphics/Canvas;FFFF)V
    .locals 7

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr p4, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3f4ccccd    # 0.8f

    mul-float/2addr p4, p3

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, p3

    sub-float v2, p1, v0

    add-float v4, p1, v0

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v5, p2

    move-object v1, p0

    move v3, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const p2, 0x3ec28f5c    # 0.38f

    mul-float/2addr p3, p2

    sub-float p2, p1, p3

    sub-float v0, v3, p4

    add-float/2addr p1, p3

    add-float p3, v3, p4

    invoke-virtual {p0, p2, v0, p1, p3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, p0, p1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public static drawIcon(Landroid/graphics/Canvas;IFFFIF)V
    .locals 6

    if-eqz p0, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p4, v0

    const v0, 0x3fc66666    # 1.55f

    mul-float/2addr v0, p6

    const v1, 0x3fe66666    # 1.8f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3f1eb852    # 0.62f

    const v2, 0x3e8f5c29    # 0.28f

    const v3, 0x3eb851ec    # 0.36f

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, p6

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawMenuGrid(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_1
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawPower(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_2
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawLock(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_3
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawGamepad(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_4
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawDoor(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_5
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawPalette(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_6
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawSliders(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_7
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawShield(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_8
    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float/2addr v2, p4

    add-float/2addr v2, p2

    mul-float/2addr v1, p4

    sub-float p5, p3, v1

    invoke-virtual {p1, v2, p5}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float/2addr p4, v3

    sub-float/2addr p2, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr p3, v1

    invoke-virtual {p1, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    :pswitch_9
    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float/2addr v2, p4

    sub-float p5, p2, v2

    mul-float/2addr v1, p4

    sub-float p6, p3, v1

    invoke-virtual {p1, p5, p6}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float/2addr p4, v3

    add-float/2addr p2, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr p3, v1

    invoke-virtual {p1, p5, p3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    :pswitch_a
    invoke-static {p0, p2, p3, p4, v0}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawInfoCircle(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_b
    move p1, p2

    move p2, p3

    move p3, p4

    move p4, p5

    move p5, v0

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCheckCircle(Landroid/graphics/Canvas;FFFIF)V

    goto/16 :goto_0

    :pswitch_c
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    const/4 p4, 0x1

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawStar(Landroid/graphics/Canvas;FFFZF)V

    goto/16 :goto_0

    :pswitch_d
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    const/4 p4, 0x0

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawStar(Landroid/graphics/Canvas;FFFZF)V

    goto/16 :goto_0

    :pswitch_e
    move p1, p2

    move p2, p3

    move p3, p4

    const p4, 0x3f0ccccd    # 0.55f

    mul-float/2addr p4, p3

    sub-float v1, p1, p4

    sub-float v2, p2, p4

    add-float v3, p1, p4

    add-float v4, p2, p4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v0, v3

    move v3, v1

    move v1, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :pswitch_f
    move p1, p2

    move p2, p3

    move p3, p4

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const p5, 0x3f0f5c29    # 0.56f

    mul-float/2addr p5, p3

    sub-float p6, p1, p5

    const v0, 0x3e6147ae    # 0.22f

    mul-float/2addr v0, p3

    sub-float v0, p2, v0

    invoke-virtual {p4, p6, v0}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float/2addr p3, v3

    add-float/2addr p3, p2

    invoke-virtual {p4, p1, p3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr p1, p5

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    :pswitch_10
    move p1, p2

    move p2, p3

    move p3, p4

    const p4, 0x3f266666    # 0.65f

    mul-float/2addr p4, p3

    sub-float v1, p1, p4

    add-float v3, p1, p4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, p2

    move-object v0, p0

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :pswitch_11
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawBackArrow(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_12
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawSearch(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_13
    move p1, p2

    move p2, p3

    move p3, p4

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawPlay(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_0

    :pswitch_14
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    move p4, p5

    move p5, p6

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCarPlus(Landroid/graphics/Canvas;FFFFF)V

    goto/16 :goto_0

    :pswitch_15
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawTrash(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_16
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawGauge(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_17
    move p1, p2

    move p2, p3

    move p3, p4

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawBolt(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_0

    :pswitch_18
    move p1, p2

    move p2, p3

    move p3, p4

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawPuzzle(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_0

    :pswitch_19
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWrench(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_1a
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawGlobe(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_1b
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawClock(Landroid/graphics/Canvas;FFFF)V

    goto/16 :goto_0

    :pswitch_1c
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawUser(Landroid/graphics/Canvas;FFFF)V

    goto :goto_0

    :pswitch_1d
    move p1, p2

    move p2, p3

    move p3, p4

    move p4, p5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawGear(Landroid/graphics/Canvas;FFFI)V

    goto :goto_0

    :pswitch_1e
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCube(Landroid/graphics/Canvas;FFFF)V

    goto :goto_0

    :pswitch_1f
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCloudSun(Landroid/graphics/Canvas;FFFF)V

    goto :goto_0

    :pswitch_20
    move p1, p2

    move p2, p3

    move p3, p4

    move p5, v0

    invoke-static {p0, p1, p2, p3, p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCrosshair(Landroid/graphics/Canvas;FFFF)V

    goto :goto_0

    :pswitch_21
    move p1, p2

    move p2, p3

    move p3, p4

    move p4, p5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawPin(Landroid/graphics/Canvas;FFFI)V

    goto :goto_0

    :pswitch_22
    move p1, p2

    move p2, p3

    move p3, p4

    move p4, p5

    move p5, p6

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawCarFront(Landroid/graphics/Canvas;FFFIF)V

    nop

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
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
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static drawInfoCircle(Landroid/graphics/Canvas;FFFF)V
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr p4, v1

    const v1, 0x3fb33333    # 1.4f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3f51eb85    # 0.82f

    mul-float/2addr p4, p3

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const p4, 0x3eae147b    # 0.34f

    mul-float/2addr p4, p3

    sub-float p4, p2, p4

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, p3

    const v1, 0x3f99999a    # 1.2f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const p4, 0x3da3d70a    # 0.08f

    mul-float/2addr p4, p3

    sub-float v2, p2, p4

    const p4, 0x3ee147ae    # 0.44f

    mul-float/2addr p3, p4

    add-float v4, p2, p3

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, p1

    move-object v0, p0

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawLock(Landroid/graphics/Canvas;FFFF)V
    .locals 10

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    add-float/2addr v0, p1

    const v3, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    invoke-virtual {p4, v1, v2, v0, v3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/4 v8, 0x0

    sget-object v9, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const/high16 v6, 0x43340000    # 180.0f

    const/high16 v7, 0x43340000    # 180.0f

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const p4, 0x3f147ae1    # 0.58f

    mul-float/2addr p4, p3

    sub-float v0, p1, p4

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, p3

    sub-float v2, p2, v1

    add-float/2addr p1, p4

    const p4, 0x3f47ae14    # 0.78f

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    invoke-virtual {p0, v0, v2, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v4, p0, v1, v1, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawMenuGrid(Landroid/graphics/Canvas;FFFF)V
    .locals 7

    const v0, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, p3

    const v1, 0x3f051eb8    # 0.52f

    mul-float/2addr p3, v1

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr p4, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sub-float v2, p1, v0

    sub-float v3, v2, p3

    sub-float v4, p2, v0

    sub-float v5, v4, p3

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, p4, p4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    add-float/2addr p1, v0

    add-float v6, p1, p3

    invoke-virtual {v1, p1, v5, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, p4, p4, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    add-float/2addr p2, v0

    add-float/2addr p3, p2

    invoke-virtual {v1, v3, p2, v2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, p4, p4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2, v6, p3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p4, p4, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawPalette(Landroid/graphics/Canvas;FFFF)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3f428f5c    # 0.76f

    mul-float/2addr p4, p3

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const p4, 0x3e99999a    # 0.3f

    mul-float/2addr p4, p3

    sub-float p4, p1, p4

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, p3

    sub-float v0, p2, v0

    const v1, 0x3e051eb8    # 0.13f

    mul-float/2addr v1, p3

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p4, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const p4, 0x3df5c28f    # 0.12f

    mul-float/2addr p4, p3

    add-float/2addr p4, p1

    const v0, 0x3ea3d70a    # 0.32f

    mul-float/2addr v0, p3

    sub-float v0, p2, v0

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p4, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const p4, 0x3eae147b    # 0.34f

    mul-float/2addr p4, p3

    add-float/2addr p1, p4

    const p4, 0x3da3d70a    # 0.08f

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    sget-object p3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v1, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawPin(Landroid/graphics/Canvas;FFFI)V
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v1, 0x3f23d70a    # 0.64f

    mul-float/2addr v1, p3

    sub-float v2, p1, v1

    const v3, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    add-float/2addr v1, p1

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/high16 v2, 0x43660000    # 230.0f

    const/4 v3, 0x1

    const/high16 v4, 0x431b0000    # 155.0f

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3f70a3d7    # 0.94f

    mul-float/2addr v1, p3

    add-float/2addr v1, p2

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {p4}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_0

    const v0, -0x11f1e9dc

    goto :goto_0

    :cond_0
    const v0, -0x1f000001

    :goto_0
    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3e75c28f    # 0.24f

    mul-float/2addr v0, p3

    sub-float/2addr p2, v0

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p3, v0

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private static drawPlay(Landroid/graphics/Canvas;FFF)V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3ee147ae    # 0.44f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, p3

    sub-float v3, p2, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f23d70a    # 0.64f

    mul-float/2addr p3, v3

    add-float/2addr p1, p3

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr p2, v2

    invoke-virtual {p1, v1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawPower(Landroid/graphics/Canvas;FFFF)V
    .locals 11

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3f866666    # 1.05f

    mul-float/2addr p4, v1

    const v1, 0x3fe66666    # 1.8f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3f3851ec    # 0.72f

    mul-float/2addr p4, p3

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sub-float v1, p1, p4

    sub-float v2, p2, p4

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, p3

    add-float/2addr v2, v3

    add-float v4, p1, p4

    add-float/2addr p4, p2

    add-float/2addr p4, v3

    invoke-virtual {v0, v1, v2, v4, p4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/4 v9, 0x0

    sget-object v10, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const/high16 v7, -0x3db00000    # -52.0f

    const/high16 v8, 0x438e0000    # 284.0f

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    move-object v0, v5

    const p0, 0x3f5c28f6    # 0.86f

    mul-float/2addr p0, p3

    sub-float v2, p2, p0

    const p0, 0x3e0f5c29    # 0.14f

    mul-float/2addr p3, p0

    sub-float v4, p2, p3

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, p1

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawPuzzle(Landroid/graphics/Canvas;FFF)V
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, p3

    sub-float v2, p1, v1

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, p3

    add-float/2addr v4, p1

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, p3

    add-float/2addr v5, p2

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, p3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v0, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    sub-float v2, p2, v1

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v3, p3

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr p1, v1

    const v0, 0x3d75c28f    # 0.06f

    mul-float/2addr p3, v0

    add-float/2addr p2, p3

    sget-object p3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v3, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawSearch(Landroid/graphics/Canvas;FFFF)V
    .locals 8

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3f0a3d71    # 0.54f

    mul-float/2addr p4, p3

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    sub-float v0, p2, v0

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v0, p4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr p4, v2

    add-float v3, v1, p4

    add-float v4, v0, p4

    const p4, 0x3f47ae14    # 0.78f

    mul-float/2addr p3, p4

    add-float v5, p1, p3

    add-float v6, p2, p3

    sget-object v7, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawSedanBody(Landroid/graphics/Canvas;FFFFIIFIIF)V
    .locals 8

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3f75c28f    # 0.96f

    mul-float/2addr v2, p3

    sub-float v3, p1, v2

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v4, p4

    add-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v3, p3

    sub-float v3, p1, v3

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v5, p4

    sub-float v5, p2, v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, p3

    sub-float v3, p1, v3

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v5, p4

    sub-float v5, p2, v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, p3

    add-float/2addr v3, p1

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v3, p3

    move v5, v2

    add-float v2, p1, v3

    const v6, 0x3e0f5c29    # 0.14f

    mul-float/2addr v6, p4

    sub-float v6, p2, v6

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v5, p1

    const v7, 0x3d75c28f    # 0.06f

    mul-float/2addr v7, p4

    sub-float v7, p2, v7

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, p6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, p3

    sub-float v4, p1, v4

    const v5, 0x3f051eb8    # 0.52f

    mul-float/2addr v5, p4

    sub-float v5, p2, v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v4, p3

    add-float/2addr v4, p1

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, p3

    add-float/2addr v4, p1

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v3, p1, v3

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v1, 0x3f0a3d71    # 0.54f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v3, p4

    add-float/2addr v3, p2

    move-object v0, p0

    move v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWheels(Landroid/graphics/Canvas;FFFFII)V

    return-void
.end method

.method private static drawShield(Landroid/graphics/Canvas;FFFF)V
    .locals 8

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3f5c28f6    # 0.86f

    mul-float/2addr v0, p3

    sub-float v0, p2, v0

    invoke-virtual {p4, p1, v0}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v0, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, p3

    add-float v1, p1, v0

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    invoke-virtual {p4, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v1, 0x3f28f5c3    # 0.66f

    mul-float/2addr v1, p3

    add-float v3, p1, v1

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {p4, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, p3

    add-float v5, p1, v3

    const v6, 0x3f2e147b    # 0.68f

    mul-float/2addr v6, p3

    add-float/2addr v6, p2

    const v7, 0x3f666666    # 0.9f

    mul-float/2addr p3, v7

    add-float/2addr p2, p3

    invoke-virtual {p4, v5, v6, p1, p2}, Landroid/graphics/Path;->quadTo(FFFF)V

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float p3, p1, v3

    sub-float p4, p1, v1

    invoke-virtual {p2, p3, v6, p4, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float/2addr p1, v0

    invoke-virtual {p2, p1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawSliders(Landroid/graphics/Canvas;FFFF)V
    .locals 9

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr p4, v1

    const v1, 0x3fcccccd    # 1.6f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3ed70a3d    # 0.42f

    mul-float/2addr p4, p3

    sub-float v2, p2, p4

    add-float/2addr p2, p4

    const p4, 0x3f47ae14    # 0.78f

    mul-float/2addr p4, p3

    sub-float v1, p1, p4

    add-float v3, p1, p4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v8, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v7, p2

    move v5, p2

    move v4, v1

    move v6, v3

    move-object v3, v0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const p0, 0x3e75c28f    # 0.24f

    mul-float/2addr p0, p3

    add-float p2, p1, p0

    const p4, 0x3e6147ae    # 0.22f

    mul-float/2addr p3, p4

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p2, v2, p3, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float/2addr p1, p0

    sget-object p0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v5, p3, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawStar(Landroid/graphics/Canvas;FFFZF)V
    .locals 8

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, p3

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    const v3, 0x3f6147ae    # 0.88f

    if-ge v1, v2, :cond_2

    int-to-double v4, v1

    const-wide v6, 0x3fe41b2f769cf0e0L    # 0.6283185307179586

    mul-double/2addr v4, v6

    const-wide v6, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v4, v6

    and-int/lit8 v2, v1, 0x1

    if-nez v2, :cond_0

    mul-float/2addr v3, p3

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v2, v6

    mul-float/2addr v2, v3

    add-float/2addr v2, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, p2

    if-nez v1, :cond_1

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    :cond_1
    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    if-eqz p4, :cond_3

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_3
    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const/high16 p2, 0x3fc00000    # 1.5f

    mul-float/2addr p5, v3

    invoke-static {p2, p5}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_3
    return-void
.end method

.method private static drawTrash(Landroid/graphics/Canvas;FFFF)V
    .locals 14

    move/from16 v0, p4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3f3851ec    # 0.72f

    mul-float v1, v1, p3

    sub-float v3, p1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v2, v2, p3

    sub-float v4, p2, v2

    add-float v5, p1, v1

    sget-object v7, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v6, v4

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3e851eb8    # 0.26f

    mul-float v1, v1, p3

    sub-float v9, p1, v1

    const v2, 0x3f3d70a4    # 0.74f

    mul-float v2, v2, p3

    sub-float v10, p2, v2

    add-float v11, p1, v1

    sget-object v13, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v12, v10

    move-object v8, p0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3f0f5c29    # 0.56f

    mul-float v2, v2, p3

    sub-float v3, p1, v2

    const v4, 0x3ef5c28f    # 0.48f

    mul-float v4, v4, p3

    sub-float v4, p2, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3ee147ae    # 0.44f

    mul-float v3, v3, p3

    sub-float v5, p1, v3

    const v6, 0x3f47ae14    # 0.78f

    mul-float v7, p3, v6

    add-float v7, p2, v7

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v3, p1

    invoke-virtual {v1, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float/2addr v2, p1

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v6

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3e3851ec    # 0.18f

    mul-float v0, v0, p3

    sub-float v9, p1, v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v1, v1, p3

    sub-float v10, p2, v1

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v1, v1, p3

    sub-float v11, p1, v1

    const v2, 0x3f051eb8    # 0.52f

    mul-float v2, v2, p3

    add-float v12, p2, v2

    sget-object v13, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v9, p1, v0

    add-float v11, p1, v1

    sget-object v13, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawUser(Landroid/graphics/Canvas;FFFF)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3eb851ec    # 0.36f

    mul-float/2addr p4, p3

    sub-float p4, p2, p4

    const v0, 0x3eae147b    # 0.34f

    mul-float/2addr v0, p3

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p4, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v0, 0x3f3d70a4    # 0.74f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    add-float/2addr p1, v0

    const v0, 0x3f970a3d    # 1.18f

    mul-float/2addr p3, v0

    add-float/2addr p2, p3

    invoke-virtual {p4, v1, v2, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/high16 p3, 0x43340000    # 180.0f

    const/4 p4, 0x1

    invoke-virtual {p1, p2, p3, p3, p4}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object p2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public static drawVehicleSilhouette(Landroid/graphics/Canvas;IFFFFIIF)V
    .locals 34

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v11, p6

    move/from16 v6, p7

    if-eqz v0, :cond_4

    const/high16 v2, 0x40800000    # 4.0f

    cmpg-float v2, p4, v2

    if-lez v2, :cond_4

    const/high16 v2, 0x40800000    # 4.0f

    cmpg-float v2, p5, v2

    if-gtz v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const v7, 0x3ed70a3d    # 0.42f

    mul-float v3, p4, v7

    const v8, 0x3eb851ec    # 0.36f

    mul-float v4, p5, v8

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v2, v2, p8

    mul-float v9, v4, v7

    invoke-static {v2, v9}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v5, -0x1d1308

    const v10, 0x3eeb851f    # 0.46f

    invoke-static {v11, v5, v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v5

    const v12, -0xf5ede0

    const/16 v13, 0xcc

    invoke-static {v12, v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v12

    const v13, -0xf4eee4

    const v14, 0x3ee66666    # 0.45f

    invoke-static {v6, v13, v14}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v13

    const/16 v14, 0xd8

    invoke-static {v11, v14}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v14

    sget-object v15, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v15, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v15, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v15, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v15, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v16, 0x3fb33333    # 1.4f

    move/from16 p4, v13

    mul-float v13, p8, v16

    move/from16 v16, v7

    const v7, 0x3fcccccd    # 1.6f

    invoke-static {v7, v13}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v15, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v15, 0x3e23d70a    # 0.16f

    const v7, 0x3f75c28f    # 0.96f

    const v17, 0x3e99999a    # 0.3f

    const v18, 0x3e6147ae    # 0.22f

    const v19, 0x3f28f5c3    # 0.66f

    const v20, 0x3ea3d70a    # 0.32f

    const v21, 0x3f0a3d71    # 0.54f

    const v22, 0x3e3851ec    # 0.18f

    const v23, 0x3f1eb852    # 0.62f

    const v24, 0x3dcccccd    # 0.1f

    const v25, 0x3f6b851f    # 0.92f

    const v26, 0x3da3d70a    # 0.08f

    const v27, 0x3e75c28f    # 0.24f

    const v28, 0x3ec28f5c    # 0.38f

    const v29, 0x3e0f5c29    # 0.14f

    const v30, 0x3eae147b    # 0.34f

    const v31, 0x3ee147ae    # 0.44f

    const v32, 0x3f3851ec    # 0.72f

    const v33, 0x3f0f5c29    # 0.56f

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    move/from16 v8, p4

    move v0, v2

    move v7, v5

    move v13, v12

    move v9, v14

    move v12, v3

    move v14, v4

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v10, p8

    move v6, v13

    move v7, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawSedanBody(Landroid/graphics/Canvas;FFFFIIFIIF)V

    goto/16 :goto_3

    :pswitch_1
    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float/2addr v7, v3

    sub-float v5, p2, v7

    mul-float v32, v32, v4

    sub-float v6, p3, v32

    mul-float v27, v27, v3

    add-float v10, p2, v27

    mul-float v11, v4, v17

    add-float v11, p3, v11

    invoke-virtual {v1, v5, v6, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v5, v5, p8

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v17, v17, v3

    add-float v5, p2, v17

    invoke-virtual {v1, v5, v11}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v33, v33, v4

    sub-float v6, p3, v33

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v3

    add-float v5, p2, v5

    const v6, 0x3f051eb8    # 0.52f

    mul-float/2addr v6, v4

    sub-float v6, p3, v6

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float v7, p2, v7

    mul-float v26, v26, v4

    sub-float v5, p3, v26

    invoke-virtual {v1, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1, v7, v11}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float v31, v31, v3

    add-float v5, p2, v31

    sub-float v6, p3, v9

    const v7, 0x3f51eb85    # 0.82f

    mul-float/2addr v7, v3

    add-float v7, p2, v7

    mul-float v24, v24, v4

    sub-float v9, p3, v24

    invoke-virtual {v1, v5, v6, v7, v9}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v5, 0x3f99999a    # 1.2f

    mul-float v5, v5, p8

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v3

    sub-float v1, p2, v1

    mul-float v3, v3, v23

    add-float v3, p2, v3

    mul-float/2addr v4, v8

    add-float v4, p3, v4

    const v5, 0x3f851eb8    # 1.04f

    mul-float/2addr v2, v5

    move/from16 p6, p4

    move-object/from16 p1, v0

    move/from16 p2, v1

    move/from16 p5, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p7, v14

    invoke-static/range {p1 .. p7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWheels(Landroid/graphics/Canvas;FFFFII)V

    goto/16 :goto_3

    :pswitch_2
    move/from16 v8, p4

    move v9, v14

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v10, p8

    move v7, v2

    move v6, v12

    move/from16 v2, p3

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawSedanBody(Landroid/graphics/Canvas;FFFFIIFIIF)V

    move v12, v3

    move v14, v4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float v3, v12, v22

    sub-float v2, p2, v3

    const v3, 0x3f5c28f6    # 0.86f

    mul-float v4, v14, v3

    sub-float v3, p3, v4

    mul-float v4, v12, v15

    add-float v4, p2, v4

    mul-float v5, v14, v23

    sub-float v5, p3, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v13, v13, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_3
    move v12, v3

    move v14, v4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v25

    sub-float v2, p2, v3

    const v3, 0x3d75c28f    # 0.06f

    mul-float v4, v14, v3

    add-float v3, p3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v7

    add-float v3, p2, v3

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v14

    sub-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v23

    add-float v3, p2, v3

    mul-float v4, v14, v10

    add-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v12

    sub-float v3, p2, v3

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v20

    sub-float v3, p2, v3

    const v4, 0x3ca3d70a    # 0.02f

    mul-float/2addr v4, v14

    add-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v26

    add-float v3, p2, v3

    mul-float v4, v14, v31

    sub-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v16

    add-float v3, p2, v3

    const/4 v4, 0x0

    mul-float/2addr v4, v14

    add-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v4, v14, v19

    add-float v1, p3, v4

    const v3, 0x3f570a3d    # 0.84f

    mul-float/2addr v3, v12

    add-float v3, p2, v3

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v5, v1

    move-object/from16 p1, v0

    move/from16 p3, v1

    move/from16 p2, v2

    move/from16 p4, v3

    move-object/from16 p6, v4

    move/from16 p5, v5

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_4
    move v12, v3

    move v14, v4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v7

    sub-float v2, p2, v3

    const v3, 0x3d23d70a    # 0.04f

    mul-float v4, v14, v3

    add-float v3, p3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v3, v12, v2

    sub-float v2, p2, v3

    mul-float v4, v14, v19

    sub-float v3, p3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v31

    sub-float v2, p2, v3

    mul-float v3, v14, v15

    sub-float v3, p3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v32

    add-float v2, p2, v3

    mul-float v5, v14, v29

    sub-float v5, p3, v5

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float/2addr v5, v12

    add-float v5, p2, v5

    mul-float v6, v14, v26

    add-float v6, p3, v6

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v5, v14, v27

    add-float v5, p3, v5

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v2, p2, v3

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v15

    sub-float v2, p2, v3

    const v3, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v14

    add-float v3, p3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v2, v12, v8

    add-float v2, p2, v2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v26

    sub-float v2, p2, v3

    add-float v3, p3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v2, v12, v30

    sub-float v2, p2, v2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_5
    move v14, v4

    move v7, v5

    move v13, v12

    move v12, v3

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v3, v12, v25

    sub-float v1, p2, v3

    mul-float v4, v14, v32

    sub-float v2, p3, v4

    mul-float v3, v12, v32

    add-float v3, p2, v3

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v3, v12, v24

    sub-float v1, p2, v3

    sub-float v4, p3, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, v1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float v3, v12, v28

    sub-float v2, p2, v3

    mul-float v4, v14, v31

    sub-float v3, p3, v4

    const v4, 0x3f2e147b    # 0.68f

    mul-float/2addr v4, v12

    add-float v4, p2, v4

    mul-float v5, v14, v17

    add-float v5, p3, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v17

    sub-float v2, p2, v3

    mul-float v4, v14, v22

    sub-float v3, p3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v12

    sub-float v3, p2, v3

    const v4, 0x3e851eb8    # 0.26f

    mul-float/2addr v4, v14

    sub-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f7ae148    # 0.98f

    mul-float/2addr v3, v12

    sub-float v3, p2, v3

    mul-float v4, v14, v33

    sub-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v12

    sub-float v3, p2, v3

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v14

    sub-float v7, p3, v4

    invoke-virtual {v1, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v14

    add-float v3, p3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float v3, v12, v26

    add-float v2, p2, v3

    mul-float v7, v14, v20

    sub-float v7, p3, v7

    mul-float v8, v12, v33

    add-float v8, p2, v8

    add-float v4, p3, v4

    invoke-virtual {v1, v2, v7, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float v4, v14, v18

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v4, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v12

    sub-float v1, p2, v1

    mul-float v4, v14, v21

    add-float v2, p3, v4

    const v4, 0x3f23d70a    # 0.64f

    mul-float/2addr v4, v12

    add-float v4, p2, v4

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v7, v2

    move-object/from16 p3, v0

    move/from16 p4, v1

    move/from16 p5, v2

    move/from16 p6, v4

    move-object/from16 p8, v6

    move/from16 p7, v7

    invoke-virtual/range {p3 .. p8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v0, p5

    sub-float v1, p2, v3

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v3, v1

    move-object/from16 p3, p0

    move/from16 p7, v0

    move/from16 p4, v1

    move-object/from16 p8, v2

    move/from16 p6, v3

    move/from16 p5, v5

    invoke-virtual/range {p3 .. p8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v0, p5

    move/from16 v1, p7

    mul-float v3, v12, v30

    add-float v2, p2, v3

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 p1, p0

    move/from16 p3, v0

    move/from16 p5, v1

    move/from16 p2, v2

    move-object/from16 p6, v3

    move/from16 p4, v4

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_6
    move v0, v2

    move v12, v3

    move v7, v5

    move v9, v14

    move/from16 v5, p4

    move v14, v4

    const v1, 0x3f147ae1    # 0.58f

    mul-float v3, v12, v1

    sub-float v1, p2, v3

    add-float v2, p2, v3

    mul-float v4, v14, v30

    add-float v3, p3, v4

    const v4, 0x3f87ae14    # 1.06f

    mul-float/2addr v4, v0

    move-object/from16 v0, p0

    move v6, v9

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWheels(Landroid/graphics/Canvas;FFFFII)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v5, 0x40066666    # 2.1f

    mul-float v5, v5, p8

    const v6, 0x400ccccd    # 2.2f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v12

    sub-float v4, p2, v4

    mul-float v5, v14, v29

    sub-float v5, p3, v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v4, v12, v20

    add-float v4, p2, v4

    mul-float v5, v14, v8

    sub-float v5, p3, v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v3, v12, v19

    sub-float v1, p2, v3

    const v2, 0x3df5c28f    # 0.12f

    mul-float v4, v14, v2

    sub-float v2, p3, v4

    mul-float v3, v12, v18

    add-float v3, p2, v3

    const v4, 0x3e851eb8    # 0.26f

    mul-float/2addr v4, v14

    sub-float v4, p3, v4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v3, v12, v27

    add-float v0, p2, v3

    mul-float v4, v14, v33

    sub-float v1, p3, v4

    mul-float v3, v12, v16

    add-float v2, p2, v3

    mul-float v4, v14, v31

    sub-float v3, p3, v4

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object/from16 p1, p0

    move/from16 p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move-object/from16 p6, v4

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_7
    move v5, v2

    move-object v2, v0

    move v0, v5

    move/from16 v5, p4

    move v13, v12

    move v9, v14

    move v12, v3

    move v14, v4

    const/4 v3, 0x6

    if-ne v1, v3, :cond_1

    neg-float v3, v14

    mul-float v3, v3, v24

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v12

    sub-float v6, p2, v6

    mul-float v7, v14, v20

    add-float v7, p3, v7

    add-float/2addr v7, v3

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v6, 0x3f5c28f6    # 0.86f

    mul-float/2addr v6, v12

    sub-float v6, p2, v6

    mul-float v10, v14, v32

    sub-float v10, p3, v10

    add-float/2addr v10, v3

    invoke-virtual {v4, v6, v10}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v6, v12, v27

    add-float v6, p2, v6

    invoke-virtual {v4, v6, v10}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v6, 0x3ef5c28f    # 0.48f

    mul-float/2addr v6, v12

    add-float v6, p2, v6

    mul-float v10, v14, v18

    sub-float v10, p3, v10

    add-float/2addr v10, v3

    invoke-virtual {v4, v6, v10}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v6, 0x3f70a3d7    # 0.94f

    mul-float/2addr v6, v12

    add-float v6, p2, v6

    mul-float v10, v14, v29

    sub-float v10, p3, v10

    add-float/2addr v10, v3

    invoke-virtual {v4, v6, v10}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v4, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    mul-float v6, v12, v32

    sub-float v6, p2, v6

    mul-float v7, v14, v33

    sub-float v7, p3, v7

    add-float/2addr v7, v3

    mul-float v3, v12, v30

    add-float v3, p2, v3

    invoke-virtual {v4, v6, v7, v3, v10}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float v4, v4, p8

    sget-object v6, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v3, 0x6

    if-ne v1, v3, :cond_2

    const v1, 0x3f970a3d    # 1.18f

    goto :goto_1

    :cond_2
    const v1, 0x3f851eb8    # 1.04f

    :goto_1
    mul-float/2addr v0, v1

    const v1, 0x3f051eb8    # 0.52f

    mul-float v3, v12, v1

    sub-float v1, p2, v3

    mul-float v3, v12, v21

    add-float v3, p2, v3

    mul-float v4, v14, v8

    add-float v4, p3, v4

    move/from16 p5, v0

    move/from16 p2, v1

    move-object/from16 p1, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p6, v5

    move/from16 p7, v9

    invoke-static/range {p1 .. p7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWheels(Landroid/graphics/Canvas;FFFFII)V

    goto/16 :goto_3

    :pswitch_8
    move v8, v2

    move-object v2, v0

    move v0, v8

    move/from16 v8, p4

    move v13, v12

    move v9, v14

    move v12, v3

    move v14, v4

    const/4 v3, 0x3

    if-ne v1, v3, :cond_3

    neg-float v1, v14

    mul-float v1, v1, v27

    goto :goto_2

    :cond_3
    neg-float v1, v14

    mul-float v1, v1, v29

    :goto_2
    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v4, v12, v7

    sub-float v5, p2, v4

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v14

    add-float v6, p3, v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v5, v12, v25

    sub-float v5, p2, v5

    mul-float v7, v14, v15

    sub-float v7, p3, v7

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v5, v12, v31

    sub-float v5, p2, v5

    const v7, 0x3f2e147b    # 0.68f

    mul-float/2addr v7, v14

    sub-float v7, p3, v7

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v5, v12, v18

    add-float v5, p2, v5

    mul-float v7, v14, v19

    sub-float v7, p3, v7

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v5, 0x3f051eb8    # 0.52f

    mul-float/2addr v5, v12

    add-float v7, p2, v5

    add-float v1, p3, v1

    invoke-virtual {v3, v7, v1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float v4, p2, v4

    const v7, 0x3df5c28f    # 0.12f

    mul-float/2addr v7, v14

    add-float/2addr v1, v7

    invoke-virtual {v3, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3f7ae148    # 0.98f

    mul-float/2addr v3, v12

    add-float v3, p2, v3

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v28

    sub-float v3, p2, v3

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v14

    sub-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v22

    add-float v3, p2, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v14

    sub-float v4, p3, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v12

    add-float v3, p2, v3

    sub-float v4, p3, v7

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v3, p2, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v3, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v3, v12, v21

    sub-float v1, p2, v3

    mul-float v3, v12, v33

    add-float v3, p2, v3

    mul-float v4, v14, v28

    add-float v4, p3, v4

    move/from16 p5, v0

    move/from16 p2, v1

    move-object/from16 p1, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p6, v8

    move/from16 p7, v9

    invoke-static/range {p1 .. p7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWheels(Landroid/graphics/Canvas;FFFFII)V

    goto/16 :goto_3

    :pswitch_9
    move/from16 v6, p4

    move v7, v2

    move v13, v12

    move v11, v14

    move v12, v3

    move v14, v4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sub-float v2, p2, v12

    const v3, 0x3eb33333    # 0.35f

    mul-float v4, v14, v3

    add-float v3, p3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v2, v12, v25

    sub-float v2, p2, v2

    mul-float v4, v14, v24

    sub-float v15, p3, v4

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v2, v12, v8

    sub-float v2, p2, v2

    mul-float v4, v14, v23

    sub-float v4, p3, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v2, v12, v30

    add-float v2, p2, v2

    mul-float v4, v14, v33

    sub-float v4, p3, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v2, v12

    add-float v2, p2, v2

    mul-float v4, v14, v22

    sub-float v4, p3, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    add-float v2, p2, v12

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v3, v12, v1

    sub-float v1, p2, v3

    mul-float v4, v14, v29

    sub-float v2, p3, v4

    const v3, 0x3f7ae148    # 0.98f

    mul-float/2addr v3, v12

    sub-float v3, p2, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v14

    sub-float v4, p3, v4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v2, v4

    const v0, 0x3f851eb8    # 1.04f

    mul-float v3, v12, v0

    sub-float v1, p2, v3

    mul-float v3, v12, v32

    sub-float v3, p2, v3

    mul-float v4, v14, v10

    sub-float v4, p3, v4

    sget-object v5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v3, v12, v2

    sub-float v2, p2, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    const v2, 0x3e851eb8    # 0.26f

    mul-float v3, v12, v2

    add-float v2, p2, v3

    sub-float v3, p3, v9

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v10

    add-float v2, p2, v3

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    mul-float v3, v12, v28

    sub-float v2, p2, v3

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->PATH:Landroid/graphics/Path;

    sget-object v2, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v3, v12, v21

    sub-float v1, p2, v3

    mul-float v3, v12, v33

    add-float v2, p2, v3

    mul-float v4, v14, v28

    add-float v3, p3, v4

    move-object/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p6, v6

    move/from16 p5, v7

    move/from16 p7, v11

    invoke-static/range {p1 .. p7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawWheels(Landroid/graphics/Canvas;FFFFII)V

    nop

    :goto_3
    return-void

    :cond_4
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static drawWheels(Landroid/graphics/Canvas;FFFFII)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p5, 0x3eeb851f    # 0.46f

    mul-float/2addr p4, p5

    sget-object p5, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawWrench(Landroid/graphics/Canvas;FFFF)V
    .locals 14

    move/from16 v0, p4

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const v2, 0x3f933333    # 1.15f

    mul-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3f0f5c29    # 0.56f

    mul-float v1, v1, p3

    sub-float v3, p1, v1

    add-float v4, p2, v1

    const v1, 0x3e75c28f    # 0.24f

    mul-float v1, v1, p3

    add-float v5, p1, v1

    sub-float v6, p2, v1

    sget-object v7, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v1, v1, p3

    sub-float v2, p1, v1

    const v3, 0x3f51eb85    # 0.82f

    mul-float v3, v3, p3

    sub-float v4, p2, v3

    add-float/2addr p1, v3

    add-float v1, p2, v1

    invoke-virtual {v0, v2, v4, p1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v9, Lcom/d4trainer/plus/TrainerVectorIcons;->RF:Landroid/graphics/RectF;

    const/4 v12, 0x0

    sget-object v13, Lcom/d4trainer/plus/TrainerVectorIcons;->P_STROKE:Landroid/graphics/Paint;

    const/high16 v10, -0x3ee00000    # -10.0f

    const/high16 v11, 0x43820000    # 260.0f

    move-object v8, p0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method private static hasTok([Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static hasTokPrefix([Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static resolveIconForItem(Le/d;Ljava/lang/String;)I
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v0, :cond_0

    const/16 v0, 0x21

    return v0

    :cond_0
    iget-object v2, v0, Le/d;->a:Ljava/lang/String;

    const-string v3, ""

    if-eqz v2, :cond_1

    iget-object v2, v0, Le/d;->a:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object v2, v3

    :goto_0
    iget-object v4, v0, Le/d;->e:Ljava/lang/String;

    if-eqz v4, :cond_2

    iget-object v3, v0, Le/d;->e:Ljava/lang/String;

    :cond_2
    const-string v4, "main_player"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x6

    if-nez v4, :cond_3b

    const-string v4, "main_players"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_15

    :cond_3
    const-string v4, "main_vehicle"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_4

    return v6

    :cond_4
    const-string v4, "main_teleport"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_5

    return v7

    :cond_5
    const-string v4, "main_weapon"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v8, 0x2

    if-eqz v4, :cond_6

    return v8

    :cond_6
    const-string v4, "main_weather"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v9, 0x3

    if-eqz v4, :cond_7

    return v9

    :cond_7
    const-string v4, "main_time"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v10, 0x7

    if-eqz v4, :cond_8

    return v10

    :cond_8
    const-string v4, "main_spooner"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v11, 0x4

    if-eqz v4, :cond_9

    return v11

    :cond_9
    const-string v4, "main_misc"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/16 v12, 0x9

    if-eqz v4, :cond_a

    return v12

    :cond_a
    const-string v4, "ext_main_world"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    const/16 v0, 0x8

    return v0

    :cond_b
    const-string v4, "main_settings"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v13, 0x5

    if-eqz v4, :cond_c

    return v13

    :cond_c
    const-string v4, "ext_main_exit_game"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    const/16 v0, 0x22

    return v0

    :cond_d
    const-string v4, "_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const-string v14, "addon"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    move/from16 v16, v6

    const/16 v6, 0xa

    if-nez v15, :cond_3a

    invoke-virtual {v3, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_3a

    const-string v14, "mods"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_e

    goto/16 :goto_14

    :cond_e
    const-string v14, "model"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTok([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_39

    const-string v14, "ped"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTok([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_39

    const-string v14, "skin"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTok([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_f

    goto/16 :goto_13

    :cond_f
    const-string v14, "nos"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTok([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    const/16 v15, 0xc

    if-nez v14, :cond_36

    const-string v14, "nitro"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_36

    const-string v14, "boost"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_10

    goto/16 :goto_11

    :cond_10
    const-string v14, "speed"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_35

    const-string v14, "torque"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_35

    const-string v14, "mult"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_11

    goto/16 :goto_10

    :cond_11
    const-string v14, "del"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTokPrefix([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_34

    const-string v14, "delete"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTokPrefix([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_34

    const-string v14, "clear"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTokPrefix([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_34

    const-string v14, "rem"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTok([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_34

    const-string v14, "remove"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTokPrefix([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_34

    const-string v14, "reset"

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerVectorIcons;->hasTok([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_34

    const-string v4, "disable_all"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_12

    goto/16 :goto_f

    :cond_12
    const-string v4, "door"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_33

    const-string v4, "veh_doors"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto/16 :goto_e

    :cond_13
    const-string v4, "col_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    const-string v4, "theme"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    const-string v4, "neon"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    const-string v4, "rainbow"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    const-string v4, "custom"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_14

    goto/16 :goto_d

    :cond_14
    const-string v4, "gp_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_31

    const-string v4, "gamepad"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_31

    const-string v4, "classic_nav"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_15

    goto/16 :goto_c

    :cond_15
    const-string v4, "god"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    const-string v4, "armor"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    const-string v4, "proof"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    const-string v4, "seatbelt"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    const-string v4, "invinc"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_16

    goto/16 :goto_b

    :cond_16
    const-string v4, "tp_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2e

    const-string v4, "ext_tp"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2e

    const-string v4, "tp_closest"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_17

    goto/16 :goto_a

    :cond_17
    const-string v4, "veh_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2a

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    goto/16 :goto_8

    :cond_18
    const-string v3, "wpn_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_29

    const-string v3, "ext_wpn"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    goto/16 :goto_7

    :cond_19
    const-string v3, "wth_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_28

    const-string v3, "ext_wth"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto/16 :goto_6

    :cond_1a
    const-string v3, "time_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_27

    const-string v3, "ext_t_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_5

    :cond_1b
    const-string v3, "spn_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_26

    const-string v3, "ext_spn"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1c

    goto :goto_4

    :cond_1c
    const-string v3, "pl_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_25

    const-string v3, "ext_pl"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_3

    :cond_1d
    const-string v3, "set_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/16 v3, 0x1c

    if-nez v2, :cond_22

    if-eqz v1, :cond_1e

    const-string v2, "settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_2

    :cond_1e
    iget v1, v0, Le/d;->f:I

    if-eq v1, v11, :cond_21

    iget v1, v0, Le/d;->f:I

    if-ne v1, v5, :cond_1f

    goto :goto_1

    :cond_1f
    iget v0, v0, Le/d;->f:I

    if-ne v0, v6, :cond_20

    const/16 v0, 0x18

    return v0

    :cond_20
    return v12

    :cond_21
    :goto_1
    return v3

    :cond_22
    :goto_2
    iget v1, v0, Le/d;->f:I

    if-eq v1, v11, :cond_23

    iget v0, v0, Le/d;->f:I

    if-ne v0, v5, :cond_24

    :cond_23
    move v13, v3

    :cond_24
    return v13

    :cond_25
    :goto_3
    return v5

    :cond_26
    :goto_4
    return v11

    :cond_27
    :goto_5
    return v10

    :cond_28
    :goto_6
    return v9

    :cond_29
    :goto_7
    return v8

    :cond_2a
    :goto_8
    const-string v1, "spawn"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2b

    return v16

    :cond_2b
    iget v1, v0, Le/d;->f:I

    if-eq v1, v11, :cond_2d

    iget v0, v0, Le/d;->f:I

    if-ne v0, v5, :cond_2c

    goto :goto_9

    :cond_2c
    return v16

    :cond_2d
    :goto_9
    return v15

    :cond_2e
    :goto_a
    const-string v0, "veh"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const/16 v7, 0xe

    :cond_2f
    return v7

    :cond_30
    :goto_b
    const/16 v0, 0x1b

    return v0

    :cond_31
    :goto_c
    const/16 v0, 0x1f

    return v0

    :cond_32
    :goto_d
    const/16 v0, 0x1d

    return v0

    :cond_33
    :goto_e
    const/16 v0, 0x1e

    return v0

    :cond_34
    :goto_f
    const/16 v0, 0xd

    return v0

    :cond_35
    :goto_10
    return v15

    :cond_36
    :goto_11
    iget v1, v0, Le/d;->f:I

    if-eq v1, v11, :cond_38

    iget v0, v0, Le/d;->f:I

    if-ne v0, v5, :cond_37

    goto :goto_12

    :cond_37
    const/16 v15, 0xb

    :cond_38
    :goto_12
    return v15

    :cond_39
    :goto_13
    return v5

    :cond_3a
    :goto_14
    return v6

    :cond_3b
    :goto_15
    return v5
.end method
