.class public final Lcom/d4trainer/plus/LauncherText;
.super Ljava/lang/Object;
.source "LauncherText.java"


# static fields
.field private static final CODES:[Ljava/lang/String;

.field private static final PROFILES:[Ljava/lang/String;

.field private static language:I

.field private static overrides:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const-string v4, "zh"

    const-string v5, "vi"

    const-string v0, "en"

    const-string v1, "id"

    const-string v2, "es"

    const-string v3, "pt"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/LauncherText;->CODES:[Ljava/lang/String;

    const-string v8, "FIDELITY"

    const-string v9, "MAXIMUM"

    const-string v1, "CUSTOM"

    const-string v2, "AUTO"

    const-string v3, "ENDURANCE"

    const-string v4, "BATTERY SAVER"

    const-string v5, "PERFORMANCE"

    const-string v6, "BALANCED"

    const-string v7, "CLARITY"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/LauncherText;->PROFILES:[Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/LauncherText;->language:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyLanguage(Landroid/app/Activity;)V
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "launcherLanguage"

    const-string v2, "en"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherText;->index(Ljava/lang/String;)I

    move-result v0

    sget v1, Lcom/d4trainer/plus/LauncherText;->language:I

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static arrange(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/Map;Landroid/view/View;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    nop

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-interface {p2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const-string v9, "resolution"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    if-nez v1, :cond_0

    move-object v1, v7

    :cond_0
    const-string v9, "vsync"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    move-object v2, v7

    :cond_1
    const-string v9, "lowMemoryMode"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v5, v7

    :cond_2
    const-string v9, "quality"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    move-object v3, v7

    :cond_3
    const-string v9, "textureQuality"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move-object v4, v7

    :cond_4
    const-string v9, "graphicsPreset"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move-object v6, v7

    :cond_5
    goto :goto_0

    :cond_6
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-ltz p2, :cond_b

    if-le v0, p2, :cond_b

    if-eqz v3, :cond_b

    if-eqz v4, :cond_b

    if-eqz v5, :cond_b

    if-nez v6, :cond_7

    goto :goto_3

    :cond_7
    sub-int/2addr v0, p2

    :goto_1
    if-lez v0, :cond_8

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->removeViewAt(I)V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_8
    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p3, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, v5, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    new-instance p3, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {p0, p2, p3}, Lcom/d4trainer/plus/LauncherText;->collect(Landroid/view/ViewGroup;Ljava/util/Set;Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_a
    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_b
    :goto_3
    return-void
.end method

.method public static codes()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/LauncherText;->CODES:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static collect(Landroid/view/ViewGroup;Ljava/util/Set;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/Set<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1, p2}, Lcom/d4trainer/plus/LauncherText;->collect(Landroid/view/ViewGroup;Ljava/util/Set;Ljava/util/List;)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static has(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static help(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    const-string v0, "quality"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x4

    const-string v5, "fpsTarget"

    const/4 v6, 0x2

    const-string v7, "resolution"

    const-string v8, "textureQuality"

    const-string v9, "graphicsPreset"

    const/4 v10, 0x1

    if-nez v1, :cond_5

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v6

    goto :goto_1

    :cond_1
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v4

    goto :goto_1

    :cond_2
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_1

    :cond_3
    const-string v1, "vsync"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x10

    goto :goto_1

    :cond_4
    move v1, v3

    goto :goto_1

    :cond_5
    :goto_0
    move v1, v10

    :goto_1
    sget v11, Lcom/d4trainer/plus/LauncherText;->overrides:I

    and-int/2addr v1, v11

    if-eqz v1, :cond_6

    const-string p0, "An explicit launch command overrides this setting."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_7
    goto :goto_2

    :sswitch_0
    const-string v0, "launcherLanguage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    move v2, v6

    goto :goto_3

    :sswitch_1
    const-string v0, "modPoolLimit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_3

    :sswitch_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    move v2, v10

    goto :goto_3

    :sswitch_3
    const-string v0, "lowMemoryMode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 v2, 0x7

    goto :goto_3

    :sswitch_4
    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 v2, 0x6

    goto :goto_3

    :sswitch_5
    const-string v0, "launcherMusic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 v2, 0x3

    goto :goto_3

    :sswitch_6
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 v2, 0x5

    goto :goto_3

    :sswitch_7
    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    move v2, v3

    goto :goto_3

    :sswitch_8
    invoke-virtual {p0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    move v2, v4

    goto :goto_3

    :goto_2
    const/4 v2, -0x1

    :goto_3
    packed-switch v2, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    const-string p0, "Standard uses the original pools. High and Extreme reserve more room for mods and may use more RAM."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    const-string p0, "Reclaim idle memory independently of graphics quality. Off by default."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    const-string p0, "Choose a frame rate or Unlimited. Changing presets keeps your choice."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    const-string p0, "Higher textures use more RAM. Select the Custom preset to edit this setting."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    const-string p0, "Recommended follows the preset. Manual resolutions stay selected when switching presets."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    const-string p0, "Play music in the launcher. Game audio and button sounds are independent."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_6
    const-string p0, "Close Settings to apply the launcher language. Game and trainer languages stay unchanged."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_7
    const-string p0, "Choose Custom to edit graphics and textures. Presets leave FPS and V-Sync unchanged."

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x5f5e8754 -> :sswitch_8
        -0x4eaadab6 -> :sswitch_7
        -0x48fe609c -> :sswitch_6
        -0x42924d9b -> :sswitch_5
        -0x21e82826 -> :sswitch_4
        0x18bd68b8 -> :sswitch_3
        0x26d0c0ff -> :sswitch_2
        0x4f01b01d -> :sswitch_1
        0x6e126718 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static index(Ljava/lang/String;)I
    .locals 3

    const-string v0, "in"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/LauncherText;->CODES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    sget-object v2, Lcom/d4trainer/plus/LauncherText;->CODES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method static init(Landroid/content/SharedPreferences;)V
    .locals 3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "launcherLanguage"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherText;->index(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/d4trainer/plus/LauncherText;->language:I

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v0, Lcom/d4trainer/plus/LauncherText;->CODES:[Ljava/lang/String;

    sget v2, Lcom/d4trainer/plus/LauncherText;->language:I

    aget-object v0, v0, v2

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public static inspectCommands(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "(?m)#.*$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v0, "-androidQuality"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "-androidGfx"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "-globalLOD"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    sget v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    or-int/lit8 v0, v0, 0x1

    sput v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    :cond_3
    const-string v0, "-textureQuality"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    or-int/lit8 v0, v0, 0x2

    sput v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    :cond_4
    const-string v0, "-width"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "-height"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    sget v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    or-int/lit8 v0, v0, 0x4

    sput v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    :cond_6
    const-string v0, "-androidFpsTarget"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    or-int/lit8 v0, v0, 0x8

    sput v0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    :cond_7
    const-string v0, "-androidNoVSync"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherText;->has(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    sget p0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    or-int/lit8 p0, p0, 0x10

    sput p0, Lcom/d4trainer/plus/LauncherText;->overrides:I

    :cond_8
    return-void

    :cond_9
    :goto_1
    return-void
.end method

.method public static music()[Ljava/lang/String;
    .locals 2

    const-string v0, "ON"

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OFF"

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static names()[Ljava/lang/String;
    .locals 6

    const-string v4, "\u7b80\u4f53\u4e2d\u6587"

    const-string v5, "Ti\u1ebfng Vi\u1ec7t"

    const-string v0, "English"

    const-string v1, "Bahasa Indonesia"

    const-string v2, "Espa\u00f1ol"

    const-string v3, "Portugu\u00eas (Brasil)"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static play(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "launcherMusic"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static preset(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/LauncherText;->PROFILES:[Ljava/lang/String;

    aget-object p0, v0, p0

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static presetNames()[Ljava/lang/String;
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/LauncherText;->PROFILES:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherText;->preset(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static translate([Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    const/4 v1, 0x5

    const/4 v2, 0x0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    sget p1, Lcom/d4trainer/plus/LauncherText;->language:I

    const/4 v0, 0x2

    const/4 v3, 0x4

    if-ne p1, v0, :cond_1

    move p1, v3

    goto :goto_0

    :cond_1
    sget p1, Lcom/d4trainer/plus/LauncherText;->language:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    move p1, v1

    goto :goto_0

    :cond_2
    sget p1, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p1, v3, :cond_3

    const/16 p1, 0xc

    goto :goto_0

    :cond_3
    move p1, v2

    :goto_0
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    const/4 v3, 0x1

    if-eq v0, v3, :cond_6

    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v1, :cond_4

    goto :goto_1

    :cond_4
    if-ltz p1, :cond_5

    array-length v0, p0

    if-ge p1, v0, :cond_5

    move v2, p1

    :cond_5
    aget-object p0, p0, v2

    return-object p0

    :cond_6
    :goto_1
    aget-object p0, p0, v2

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static word(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-lez v0, :cond_118

    if-nez p0, :cond_0

    goto/16 :goto_78

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "TARGET FPS"

    const-string v2, "NORMAL"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v6, 0x5

    const/4 v7, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "Command line"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x49

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "Cancel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x5d

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "CUSTOM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v3

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "Close Settings to apply the launcher language. Game and trainer languages stay unchanged."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "Internal storage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x66

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "PAST RUNS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x41

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "DRAW DISTANCE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x35

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "GRAPHICS PRESET"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v4

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "LONG SHADOWS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2a

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "Game data version"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x5f

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "BENCHMARK RESULTS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x43

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "AGGRESSIVE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x6a

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "CLARITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "Game ready."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x51

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "MAXIMUM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "VERY HIGH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "Settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "LAUNCHER MUSIC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v7

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "Standard"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x61

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "POPULATION DENSITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3c

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "BATTERY SAVER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "Password"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x4b

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "MOTION BLUR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x32

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "ENDURANCE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v6

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "Friends"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x4e

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "AMBIENT OCCLUSION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2d

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "Benchmark Runs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3e

    goto/16 :goto_1

    :sswitch_1b
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "LOW MEMORY MODE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "ANISOTROPIC FILTERING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x34

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "Standard uses the original pools. High and Extreme reserve more room for mods and may use more RAM."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x69

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "REFLECTION QUALITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2c

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "GRAPHICS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "Specify your extracted game data location"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "PERFORMANCE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "Shader cache: %s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x52

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "Account"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x4f

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "Clear shader cache"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x57

    goto/16 :goto_1

    :sswitch_26
    const-string v0, "UNLIMITED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x46

    goto/16 :goto_1

    :sswitch_27
    const-string v0, "Sign out"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x50

    goto/16 :goto_1

    :sswitch_28
    const-string v0, "Play music in the launcher. Game audio and button sounds are independent."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_29
    const-string v0, "POST FX"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x31

    goto/16 :goto_1

    :sswitch_2a
    const-string v0, "empty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x53

    goto/16 :goto_1

    :sswitch_2b
    const-string v0, "TOOLS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x40

    goto/16 :goto_1

    :sswitch_2c
    const-string v0, "Saved"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x56

    goto/16 :goto_1

    :sswitch_2d
    const-string v0, "STORY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_2e
    const-string v0, "Close"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x5b

    goto/16 :goto_1

    :sswitch_2f
    const-string v0, "Clear"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x58

    goto/16 :goto_1

    :sswitch_30
    const-string v0, "POPULATION VARIETY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3d

    goto/16 :goto_1

    :sswitch_31
    const-string v0, "Save"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x5c

    goto/16 :goto_1

    :sswitch_32
    const-string v0, "PLAY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x48

    goto/16 :goto_1

    :sswitch_33
    const-string v0, "HIGH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_34
    const-string v0, "Back"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x5a

    goto/16 :goto_1

    :sswitch_35
    const-string v0, "AUTO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v5

    goto/16 :goto_1

    :sswitch_36
    const-string v0, "Run"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x55

    goto/16 :goto_1

    :sswitch_37
    const-string v0, "OFF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_38
    const-string v0, "LOW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x45

    goto/16 :goto_1

    :sswitch_39
    const-string v0, "ON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_3a
    const-string v0, "GRASS QUALITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2e

    goto/16 :goto_1

    :sswitch_3b
    const-string v0, "Remove a driver"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x44

    goto/16 :goto_1

    :sswitch_3c
    const-string v0, "Applied the next time the game starts."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x47

    goto/16 :goto_1

    :sswitch_3d
    const-string v0, "Extreme (12GB+ RAM)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x63

    goto/16 :goto_1

    :sswitch_3e
    const-string v0, "An explicit launch command overrides this setting."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x1b

    goto/16 :goto_1

    :sswitch_3f
    const-string v0, "High (8GB+ RAM)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x62

    goto/16 :goto_1

    :sswitch_40
    const-string v0, "FIDELITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_41
    const-string v0, "Import driver (.zip)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x39

    goto/16 :goto_1

    :sswitch_42
    const-string v0, "Game data location"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_43
    const-string v0, "SHADOW QUALITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_44
    const-string v0, "Use this folder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x64

    goto/16 :goto_1

    :sswitch_45
    const-string v0, "Higher textures use more RAM. Select the Custom preset to edit this setting."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_46
    const-string v0, "Reclaim idle memory independently of graphics quality. Off by default."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x68

    goto/16 :goto_1

    :sswitch_47
    const-string v0, "DISTANCE SCALING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3a

    goto/16 :goto_1

    :sswitch_48
    const-string v0, "VULKAN DRIVER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x37

    goto/16 :goto_1

    :sswitch_49
    const-string v0, "No benchmark runs yet."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x42

    goto/16 :goto_1

    :sswitch_4a
    const-string v0, "TEXTURE QUALITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x5e

    goto/16 :goto_1

    :sswitch_4b
    const-string v0, "PARTICLES QUALITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2f

    goto/16 :goto_1

    :sswitch_4c
    const-string v0, "LANGUAGE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_4d
    const-string v0, "PIN THREADS TO CORES"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x36

    goto/16 :goto_1

    :sswitch_4e
    const-string v0, "EXTENDED DISTANCE SCALING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3b

    goto/16 :goto_1

    :sswitch_4f
    const-string v0, "Application data"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_50
    const-string v0, "EXTENDED SHADOW DISTANCE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_51
    const-string v0, "RESOLUTION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_52
    const-string v0, "BALANCED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_53
    const-string v0, "Mod pool limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x60

    goto/16 :goto_1

    :sswitch_54
    const-string v0, "Recommended"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_55
    const-string v0, "Choose Custom to edit graphics and textures. Presets leave FPS and V-Sync unchanged."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_56
    const-string v0, "Choose storage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x65

    goto/16 :goto_1

    :sswitch_57
    const-string v0, "Create account"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x4d

    goto/16 :goto_1

    :sswitch_58
    const-string v0, "Clear cache"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x4a

    goto/16 :goto_1

    :sswitch_59
    const-string v0, "SIGN IN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x4c

    goto/16 :goto_1

    :sswitch_5a
    const-string v0, "Game data is unavailable or incomplete. Select a game data location."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_5b
    const-string v0, "Choose a frame rate or Unlimited. Changing presets keeps your choice."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x67

    goto/16 :goto_1

    :sswitch_5c
    const-string v0, "Run benchmark"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x54

    goto/16 :goto_1

    :sswitch_5d
    const-string v0, "Select"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x59

    goto/16 :goto_1

    :sswitch_5e
    const-string v0, "SYSTEM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x38

    goto/16 :goto_1

    :sswitch_5f
    const-string v0, "HIGH RESOLUTION SHADOWS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x29

    goto/16 :goto_1

    :sswitch_60
    const-string v0, "DISPLAY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3f

    goto/16 :goto_1

    :sswitch_61
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_62
    const-string v0, "NATIVE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x24

    goto :goto_1

    :sswitch_63
    const-string v0, "Recommended follows the preset. Manual resolutions stay selected when switching presets."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x19

    goto :goto_1

    :sswitch_64
    const-string v0, "DEFAULT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x13

    goto :goto_1

    :sswitch_65
    const-string v0, "LOWEST"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_66
    const-string v0, "CUSTOM RESOLUTION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xf

    goto :goto_1

    :sswitch_67
    const-string v0, "SOFT SHADOWS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x28

    goto :goto_1

    :sswitch_68
    const-string v0, "FOG VOLUMES"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x33

    goto :goto_1

    :sswitch_69
    const-string v0, "SETTINGS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x21

    goto :goto_1

    :sswitch_6a
    const-string v0, "WATER QUALITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x30

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    return-object p0

    :pswitch_0
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_2

    const-string p0, "AGRESIF"

    goto :goto_2

    :cond_2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_3

    const-string p0, "AGRESIVO"

    goto :goto_2

    :cond_3
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_4

    const-string p0, "AGRESSIVO"

    goto :goto_2

    :cond_4
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_5

    const-string p0, "\u6fc0\u8fdb"

    goto :goto_2

    :cond_5
    const-string p0, "M\u1ea0NH"

    :goto_2
    return-object p0

    :pswitch_1
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_6

    const-string p0, "Standar memakai kapasitas bawaan. Tinggi dan Ekstrem menyediakan lebih banyak ruang untuk mod dan bisa memakai lebih banyak RAM."

    goto :goto_3

    :cond_6
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_7

    const-string p0, "Est\u00e1ndar usa la capacidad original. Alto y Extremo pueden usar m\u00e1s RAM para mods."

    goto :goto_3

    :cond_7
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_8

    const-string p0, "Padr\u00e3o mant\u00e9m a capacidade original. Alto e Extremo podem usar mais RAM para mods."

    goto :goto_3

    :cond_8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_9

    const-string p0, "\u6807\u51c6\u4f7f\u7528\u539f\u59cb\u5bb9\u91cf\u3002\u9ad8\u548c\u6781\u9ad8\u53ef\u4e3a\u6a21\u7ec4\u63d0\u4f9b\u66f4\u591a\u7a7a\u95f4\uff0c\u4e5f\u53ef\u80fd\u6d88\u8017\u66f4\u591a\u5185\u5b58\u3002"

    goto :goto_3

    :cond_9
    const-string p0, "Ti\u00eau chu\u1ea9n d\u00f9ng dung l\u01b0\u1ee3ng g\u1ed1c. M\u1ee9c cao v\u00e0 c\u1ef1c cao cho ph\u00e9p nhi\u1ec1u mod h\u01a1n v\u00e0 c\u00f3 th\u1ec3 d\u00f9ng nhi\u1ec1u RAM h\u01a1n."

    :goto_3
    return-object p0

    :pswitch_2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_a

    const-string p0, "Lepaskan memori menganggur tanpa mengubah kualitas grafis. Bawaan nonaktif."

    goto :goto_4

    :cond_a
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_b

    const-string p0, "Libera memoria sin cambiar la calidad gr\u00e1fica. Desactivado por defecto."

    goto :goto_4

    :cond_b
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_c

    const-string p0, "Libera mem\u00f3ria sem alterar a qualidade gr\u00e1fica. Desativado por padr\u00e3o."

    goto :goto_4

    :cond_c
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_d

    const-string p0, "\u91ca\u653e\u95f2\u7f6e\u5185\u5b58\uff0c\u4e0d\u5f71\u54cd\u753b\u8d28\u3002\u9ed8\u8ba4\u5173\u95ed\u3002"

    goto :goto_4

    :cond_d
    const-string p0, "Gi\u1ea3i ph\u00f3ng b\u1ed9 nh\u1edb nh\u00e0n r\u1ed7i m\u00e0 kh\u00f4ng \u0111\u1ed5i \u0111\u1ed3 h\u1ecda. M\u1eb7c \u0111\u1ecbnh t\u1eaft."

    :goto_4
    return-object p0

    :pswitch_3
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_e

    const-string p0, "Pilih target FPS atau Tanpa Batas. Pilihan tetap saat preset berubah."

    goto :goto_5

    :cond_e
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_f

    const-string p0, "Elige los FPS o Sin l\u00edmite. Cambiar de perfil conserva tu elecci\u00f3n."

    goto :goto_5

    :cond_f
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_10

    const-string p0, "Escolha o FPS ou Sem limite. A escolha \u00e9 mantida ao trocar o perfil."

    goto :goto_5

    :cond_10
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_11

    const-string p0, "\u9009\u62e9\u5e27\u7387\u6216\u65e0\u9650\u5236\u3002\u5207\u6362\u9884\u8bbe\u4f1a\u4fdd\u7559\u4f60\u7684\u9009\u62e9\u3002"

    goto :goto_5

    :cond_11
    const-string p0, "Ch\u1ecdn FPS ho\u1eb7c Kh\u00f4ng gi\u1edbi h\u1ea1n. \u0110\u1ed5i c\u1ea5u h\u00ecnh v\u1eabn gi\u1eef l\u1ef1a ch\u1ecdn."

    :goto_5
    return-object p0

    :pswitch_4
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_12

    const-string p0, "Penyimpanan internal"

    goto :goto_6

    :cond_12
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_13

    const-string p0, "B\u1ed9 nh\u1edb trong"

    :cond_13
    :goto_6
    return-object p0

    :pswitch_5
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_14

    const-string p0, "Pilih penyimpanan"

    goto :goto_7

    :cond_14
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_15

    const-string p0, "Ch\u1ecdn b\u1ed9 nh\u1edb"

    :cond_15
    :goto_7
    return-object p0

    :pswitch_6
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_16

    const-string p0, "Gunakan folder ini"

    goto :goto_8

    :cond_16
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_17

    const-string p0, "D\u00f9ng th\u01b0 m\u1ee5c n\u00e0y"

    :cond_17
    :goto_8
    return-object p0

    :pswitch_7
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_18

    const-string p0, "Ekstrem (RAM 12GB+)"

    goto :goto_9

    :cond_18
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_19

    const-string p0, "C\u1ef1c cao (RAM 12GB+)"

    :cond_19
    :goto_9
    return-object p0

    :pswitch_8
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_1a

    const-string p0, "Tinggi (RAM 8GB+)"

    goto :goto_a

    :cond_1a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_1b

    const-string p0, "Cao (RAM 8GB+)"

    :cond_1b
    :goto_a
    return-object p0

    :pswitch_9
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_1c

    const-string p0, "Standar"

    goto :goto_b

    :cond_1c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_1d

    const-string p0, "Ti\u00eau chu\u1ea9n"

    :cond_1d
    :goto_b
    return-object p0

    :pswitch_a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_1e

    const-string p0, "Batas pool mod"

    goto :goto_c

    :cond_1e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_1f

    const-string p0, "Gi\u1edbi h\u1ea1n b\u1ed9 nh\u1edb mod"

    :cond_1f
    :goto_c
    return-object p0

    :pswitch_b
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_20

    const-string p0, "Versi data game"

    goto :goto_d

    :cond_20
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_21

    const-string p0, "Phi\u00ean b\u1ea3n d\u1eef li\u1ec7u"

    :cond_21
    :goto_d
    return-object p0

    :pswitch_c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_22

    const-string p0, "KUALITAS TEKSTUR"

    goto :goto_e

    :cond_22
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_23

    const-string p0, "CH\u1ea4T L\u01af\u1ee2NG K\u1ebeT C\u1ea4U"

    :cond_23
    :goto_e
    return-object p0

    :pswitch_d
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_24

    const-string p0, "Batal"

    goto :goto_f

    :cond_24
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_25

    const-string p0, "H\u1ee7y"

    :cond_25
    :goto_f
    return-object p0

    :pswitch_e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_26

    const-string p0, "Simpan"

    goto :goto_10

    :cond_26
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_27

    const-string p0, "L\u01b0u"

    :cond_27
    :goto_10
    return-object p0

    :pswitch_f
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_28

    const-string p0, "Tutup"

    goto :goto_11

    :cond_28
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_29

    const-string p0, "\u0110\u00f3ng"

    :cond_29
    :goto_11
    return-object p0

    :pswitch_10
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_2a

    const-string p0, "Kembali"

    goto :goto_12

    :cond_2a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_2b

    const-string p0, "Quay l\u1ea1i"

    :cond_2b
    :goto_12
    return-object p0

    :pswitch_11
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_2c

    const-string p0, "Pilih"

    goto :goto_13

    :cond_2c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_2d

    const-string p0, "Ch\u1ecdn"

    :cond_2d
    :goto_13
    return-object p0

    :pswitch_12
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_2e

    const-string p0, "Hapus"

    goto :goto_14

    :cond_2e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_2f

    const-string p0, "X\u00f3a"

    :cond_2f
    :goto_14
    return-object p0

    :pswitch_13
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_30

    const-string p0, "Hapus cache shader"

    goto :goto_15

    :cond_30
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_31

    const-string p0, "X\u00f3a b\u1ed9 nh\u1edb \u0111\u1ec7m shader"

    :cond_31
    :goto_15
    return-object p0

    :pswitch_14
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_32

    const-string p0, "Tersimpan"

    goto :goto_16

    :cond_32
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_33

    const-string p0, "\u0110\u00e3 l\u01b0u"

    :cond_33
    :goto_16
    return-object p0

    :pswitch_15
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_34

    const-string p0, "Mulai"

    goto :goto_17

    :cond_34
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_35

    const-string p0, "Ch\u1ea1y"

    :cond_35
    :goto_17
    return-object p0

    :pswitch_16
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_36

    const-string p0, "Mulai uji performa"

    goto :goto_18

    :cond_36
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_37

    const-string p0, "\u0110o hi\u1ec7u n\u0103ng"

    :cond_37
    :goto_18
    return-object p0

    :pswitch_17
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_38

    const-string p0, "kosong"

    goto :goto_19

    :cond_38
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_39

    const-string p0, "tr\u1ed1ng"

    :cond_39
    :goto_19
    return-object p0

    :pswitch_18
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_3a

    const-string p0, "Cache shader %s"

    goto :goto_1a

    :cond_3a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_3b

    const-string p0, "B\u1ed9 nh\u1edb \u0111\u1ec7m shader %s"

    :cond_3b
    :goto_1a
    return-object p0

    :pswitch_19
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_3c

    const-string p0, "Game siap."

    goto :goto_1b

    :cond_3c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_3d

    const-string p0, "Tr\u00f2 ch\u01a1i \u0111\u00e3 s\u1eb5n s\u00e0ng."

    :cond_3d
    :goto_1b
    return-object p0

    :pswitch_1a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_3e

    const-string p0, "Keluar akun"

    goto :goto_1c

    :cond_3e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_3f

    const-string p0, "\u0110\u0103ng xu\u1ea5t"

    :cond_3f
    :goto_1c
    return-object p0

    :pswitch_1b
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_40

    const-string p0, "Akun"

    goto :goto_1d

    :cond_40
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_41

    const-string p0, "T\u00e0i kho\u1ea3n"

    :cond_41
    :goto_1d
    return-object p0

    :pswitch_1c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_42

    const-string p0, "Teman"

    goto :goto_1e

    :cond_42
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_43

    const-string p0, "B\u1ea1n b\u00e8"

    :cond_43
    :goto_1e
    return-object p0

    :pswitch_1d
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_44

    const-string p0, "Buat akun"

    goto :goto_1f

    :cond_44
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_45

    const-string p0, "T\u1ea1o t\u00e0i kho\u1ea3n"

    :cond_45
    :goto_1f
    return-object p0

    :pswitch_1e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_46

    const-string p0, "MASUK"

    goto :goto_20

    :cond_46
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_47

    const-string p0, "\u0110\u0102NG NH\u1eacP"

    :cond_47
    :goto_20
    return-object p0

    :pswitch_1f
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_48

    const-string p0, "Kata sandi"

    goto :goto_21

    :cond_48
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_49

    const-string p0, "M\u1eadt kh\u1ea9u"

    :cond_49
    :goto_21
    return-object p0

    :pswitch_20
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_4a

    const-string p0, "Hapus cache"

    goto :goto_22

    :cond_4a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_4b

    const-string p0, "X\u00f3a b\u1ed9 nh\u1edb \u0111\u1ec7m"

    :cond_4b
    :goto_22
    return-object p0

    :pswitch_21
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_4c

    const-string p0, "Baris perintah"

    goto :goto_23

    :cond_4c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_4d

    const-string p0, "D\u00f2ng l\u1ec7nh"

    :cond_4d
    :goto_23
    return-object p0

    :pswitch_22
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_4e

    const-string p0, "MAIN"

    goto :goto_24

    :cond_4e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_4f

    const-string p0, "CH\u01a0I"

    :cond_4f
    :goto_24
    return-object p0

    :pswitch_23
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_50

    const-string p0, "Diterapkan saat game dimulai ulang."

    goto :goto_25

    :cond_50
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_51

    const-string p0, "\u00c1p d\u1ee5ng khi m\u1edf l\u1ea1i tr\u00f2 ch\u01a1i."

    :cond_51
    :goto_25
    return-object p0

    :pswitch_24
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_52

    const-string p0, "TANPA BATAS"

    goto :goto_26

    :cond_52
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_53

    const-string p0, "KH\u00d4NG GI\u1edaI H\u1ea0N"

    :cond_53
    :goto_26
    return-object p0

    :pswitch_25
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_54

    const-string p0, "RENDAH"

    goto :goto_27

    :cond_54
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_55

    const-string p0, "TH\u1ea4P"

    :cond_55
    :goto_27
    return-object p0

    :pswitch_26
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_56

    const-string p0, "Hapus driver"

    goto :goto_28

    :cond_56
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_57

    const-string p0, "X\u00f3a tr\u00ecnh \u0111i\u1ec1u khi\u1ec3n"

    :cond_57
    :goto_28
    return-object p0

    :pswitch_27
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_58

    const-string p0, "HASIL UJI PERFORMA"

    goto :goto_29

    :cond_58
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_59

    const-string p0, "K\u1ebeT QU\u1ea2 \u0110O HI\u1ec6U N\u0102NG"

    :cond_59
    :goto_29
    return-object p0

    :pswitch_28
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_5a

    const-string p0, "Belum ada hasil uji."

    goto :goto_2a

    :cond_5a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_5b

    const-string p0, "Ch\u01b0a c\u00f3 k\u1ebft qu\u1ea3."

    :cond_5b
    :goto_2a
    return-object p0

    :pswitch_29
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_5c

    const-string p0, "HASIL SEBELUMNYA"

    goto :goto_2b

    :cond_5c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_5d

    const-string p0, "C\u00c1C L\u1ea6N CH\u1ea0Y TR\u01af\u1edaC"

    :cond_5d
    :goto_2b
    return-object p0

    :pswitch_2a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_5e

    const-string p0, "ALAT"

    goto :goto_2c

    :cond_5e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_5f

    const-string p0, "C\u00d4NG C\u1ee4"

    :cond_5f
    :goto_2c
    return-object p0

    :pswitch_2b
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_60

    const-string p0, "TAMPILAN"

    goto :goto_2d

    :cond_60
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_61

    const-string p0, "HI\u1ec2N TH\u1eca"

    :cond_61
    :goto_2d
    return-object p0

    :pswitch_2c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_62

    const-string p0, "Hasil Uji Performa"

    goto :goto_2e

    :cond_62
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_63

    const-string p0, "K\u1ebft qu\u1ea3 \u0111o hi\u1ec7u n\u0103ng"

    :cond_63
    :goto_2e
    return-object p0

    :pswitch_2d
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_64

    const-string p0, "VARIASI POPULASI"

    goto :goto_2f

    :cond_64
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_65

    const-string p0, "\u0110A D\u1ea0NG D\u00c2N C\u01af"

    :cond_65
    :goto_2f
    return-object p0

    :pswitch_2e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_66

    const-string p0, "KEPADATAN POPULASI"

    goto :goto_30

    :cond_66
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_67

    const-string p0, "M\u1eacT \u0110\u1ed8 D\u00c2N C\u01af"

    :cond_67
    :goto_30
    return-object p0

    :pswitch_2f
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_68

    const-string p0, "SKALA JARAK TAMBAHAN"

    goto :goto_31

    :cond_68
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_69

    const-string p0, "T\u1ef6 L\u1ec6 KHO\u1ea2NG C\u00c1CH M\u1ede R\u1ed8NG"

    :cond_69
    :goto_31
    return-object p0

    :pswitch_30
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_6a

    const-string p0, "SKALA JARAK"

    goto :goto_32

    :cond_6a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_6b

    const-string p0, "T\u1ef6 L\u1ec6 KHO\u1ea2NG C\u00c1CH"

    :cond_6b
    :goto_32
    return-object p0

    :pswitch_31
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_6c

    const-string p0, "Impor driver (.zip)"

    goto :goto_33

    :cond_6c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_6d

    const-string p0, "Nh\u1eadp tr\u00ecnh \u0111i\u1ec1u khi\u1ec3n (.zip)"

    :cond_6d
    :goto_33
    return-object p0

    :pswitch_32
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_6e

    const-string p0, "SISTEM"

    goto :goto_34

    :cond_6e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_6f

    const-string p0, "H\u1ec6 TH\u1ed0NG"

    :cond_6f
    :goto_34
    return-object p0

    :pswitch_33
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_70

    const-string p0, "DRIVER VULKAN"

    goto :goto_35

    :cond_70
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_71

    const-string p0, "TR\u00ccNH \u0110I\u1ec0U KHI\u1ec2N VULKAN"

    :cond_71
    :goto_35
    return-object p0

    :pswitch_34
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_72

    const-string p0, "IKAT THREAD KE INTI CPU"

    goto :goto_36

    :cond_72
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_73

    const-string p0, "GHIM LU\u1ed2NG V\u00c0O L\u00d5I CPU"

    :cond_73
    :goto_36
    return-object p0

    :pswitch_35
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_74

    const-string p0, "JARAK PANDANG"

    goto :goto_37

    :cond_74
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_75

    const-string p0, "T\u1ea6M NH\u00ccN"

    :cond_75
    :goto_37
    return-object p0

    :pswitch_36
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_76

    const-string p0, "FILTER ANISOTROPIK"

    goto :goto_38

    :cond_76
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_77

    const-string p0, "L\u1eccC D\u1eca H\u01af\u1edaNG"

    :cond_77
    :goto_38
    return-object p0

    :pswitch_37
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_78

    const-string p0, "KABUT VOLUMETRIK"

    goto :goto_39

    :cond_78
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_79

    const-string p0, "S\u01af\u01a0NG M\u00d9 TH\u1ec2 T\u00cdCH"

    :cond_79
    :goto_39
    return-object p0

    :pswitch_38
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_7a

    const-string p0, "EFEK BURAM GERAK"

    goto :goto_3a

    :cond_7a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_7b

    const-string p0, "L\u00c0M M\u1edc CHUY\u1ec2N \u0110\u1ed8NG"

    :cond_7b
    :goto_3a
    return-object p0

    :pswitch_39
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_7c

    const-string p0, "EFEK PASCA-PROSES"

    goto :goto_3b

    :cond_7c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_7d

    const-string p0, "H\u1eacU K\u1ef2"

    :cond_7d
    :goto_3b
    return-object p0

    :pswitch_3a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_7e

    const-string p0, "KUALITAS AIR"

    goto :goto_3c

    :cond_7e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_7f

    const-string p0, "CH\u1ea4T L\u01af\u1ee2NG N\u01af\u1edaC"

    :cond_7f
    :goto_3c
    return-object p0

    :pswitch_3b
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_80

    const-string p0, "KUALITAS PARTIKEL"

    goto :goto_3d

    :cond_80
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_81

    const-string p0, "CH\u1ea4T L\u01af\u1ee2NG H\u1ea0T"

    :cond_81
    :goto_3d
    return-object p0

    :pswitch_3c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_82

    const-string p0, "KUALITAS RUMPUT"

    goto :goto_3e

    :cond_82
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_83

    const-string p0, "CH\u1ea4T L\u01af\u1ee2NG C\u1ece"

    :cond_83
    :goto_3e
    return-object p0

    :pswitch_3d
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_84

    const-string p0, "BAYANGAN AMBIEN"

    goto :goto_3f

    :cond_84
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_85

    const-string p0, "\u0110\u1ed4 B\u00d3NG M\u00d4I TR\u01af\u1edcNG"

    :cond_85
    :goto_3f
    return-object p0

    :pswitch_3e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_86

    const-string p0, "KUALITAS PANTULAN"

    goto :goto_40

    :cond_86
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_87

    const-string p0, "CH\u1ea4T L\u01af\u1ee2NG PH\u1ea2N CHI\u1ebeU"

    :cond_87
    :goto_40
    return-object p0

    :pswitch_3f
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_88

    const-string p0, "JARAK BAYANGAN TAMBAHAN"

    goto :goto_41

    :cond_88
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_89

    const-string p0, "KHO\u1ea2NG C\u00c1CH B\u00d3NG M\u1ede R\u1ed8NG"

    :cond_89
    :goto_41
    return-object p0

    :pswitch_40
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_8a

    const-string p0, "BAYANGAN PANJANG"

    goto :goto_42

    :cond_8a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_8b

    const-string p0, "B\u00d3NG D\u00c0I"

    :cond_8b
    :goto_42
    return-object p0

    :pswitch_41
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_8c

    const-string p0, "BAYANGAN RESOLUSI TINGGI"

    goto :goto_43

    :cond_8c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_8d

    const-string p0, "B\u00d3NG \u0110\u1ed8 PH\u00c2N GI\u1ea2I CAO"

    :cond_8d
    :goto_43
    return-object p0

    :pswitch_42
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_8e

    const-string p0, "BAYANGAN LEMBUT"

    goto :goto_44

    :cond_8e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_8f

    const-string p0, "B\u00d3NG M\u1ec0M"

    :cond_8f
    :goto_44
    return-object p0

    :pswitch_43
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_90

    const-string p0, "KUALITAS BAYANGAN"

    goto :goto_45

    :cond_90
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_91

    const-string p0, "CH\u1ea4T L\u01af\u1ee2NG B\u00d3NG"

    :cond_91
    :goto_45
    return-object p0

    :pswitch_44
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_92

    const-string p0, "GRAFIS"

    goto :goto_46

    :cond_92
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_93

    const-string p0, "\u0110\u1ed2 H\u1eccA"

    :cond_93
    :goto_46
    return-object p0

    :pswitch_45
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_94

    move-object p0, v1

    goto :goto_47

    :cond_94
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_95

    const-string p0, "FPS M\u1ee4C TI\u00caU"

    :cond_95
    :goto_47
    return-object p0

    :pswitch_46
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_96

    const-string p0, "ASLI"

    goto :goto_48

    :cond_96
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_97

    const-string p0, "G\u1ed0C"

    :cond_97
    :goto_48
    return-object p0

    :pswitch_47
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_98

    const-string p0, "RESOLUSI"

    goto :goto_49

    :cond_98
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_99

    const-string p0, "\u0110\u1ed8 PH\u00c2N GI\u1ea2I"

    :cond_99
    :goto_49
    return-object p0

    :pswitch_48
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_9a

    const-string p0, "Pengaturan"

    goto :goto_4a

    :cond_9a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_9b

    const-string p0, "C\u00e0i \u0111\u1eb7t"

    :cond_9b
    :goto_4a
    return-object p0

    :pswitch_49
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_9c

    const-string p0, "PENGATURAN"

    goto :goto_4b

    :cond_9c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_9d

    const-string p0, "C\u00c0I \u0110\u1eb6T"

    :cond_9d
    :goto_4b
    return-object p0

    :pswitch_4a
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_9e

    const-string p0, "CERITA"

    goto :goto_4c

    :cond_9e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_9f

    const-string p0, "C\u1ed0T TRUY\u1ec6N"

    :cond_9f
    :goto_4c
    return-object p0

    :pswitch_4b
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_a0

    const-string p0, "Data game tidak ada atau belum lengkap. Pilih lokasi data game."

    goto :goto_4d

    :cond_a0
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_a1

    const-string p0, "D\u1eef li\u1ec7u tr\u00f2 ch\u01a1i b\u1ecb thi\u1ebfu. H\u00e3y ch\u1ecdn th\u01b0 m\u1ee5c d\u1eef li\u1ec7u."

    :cond_a1
    :goto_4d
    return-object p0

    :pswitch_4c
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_a2

    const-string p0, "Pilih lokasi data game yang sudah diekstrak"

    goto :goto_4e

    :cond_a2
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_a3

    const-string p0, "Ch\u1ecdn th\u01b0 m\u1ee5c d\u1eef li\u1ec7u \u0111\u00e3 gi\u1ea3i n\u00e9n"

    :cond_a3
    :goto_4e
    return-object p0

    :pswitch_4d
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_a4

    const-string p0, "Data aplikasi"

    goto :goto_4f

    :cond_a4
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_a5

    const-string p0, "D\u1eef li\u1ec7u \u1ee9ng d\u1ee5ng"

    :cond_a5
    :goto_4f
    return-object p0

    :pswitch_4e
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v7, :cond_a6

    const-string p0, "Lokasi data game"

    goto :goto_50

    :cond_a6
    sget v0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne v0, v6, :cond_a7

    const-string p0, "V\u1ecb tr\u00ed d\u1eef li\u1ec7u tr\u00f2 ch\u01a1i"

    :cond_a7
    :goto_50
    return-object p0

    :pswitch_4f
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_a8

    const-string p0, "Perintah peluncuran manual mengesampingkan setelan ini."

    goto :goto_51

    :cond_a8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_a9

    const-string p0, "Un comando de inicio tiene prioridad."

    goto :goto_51

    :cond_a9
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_aa

    const-string p0, "Um comando de inicializa\u00e7\u00e3o tem prioridade."

    goto :goto_51

    :cond_aa
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_ab

    const-string p0, "\u542f\u52a8\u547d\u4ee4\u4f18\u5148\u4e8e\u6b64\u8bbe\u7f6e\u3002"

    goto :goto_51

    :cond_ab
    const-string p0, "L\u1ec7nh kh\u1edfi ch\u1ea1y \u0111\u01b0\u1ee3c \u01b0u ti\u00ean."

    :goto_51
    return-object p0

    :pswitch_50
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_ac

    const-string p0, "Tekstur lebih tinggi memakai lebih banyak RAM. Pilih preset Kustom untuk mengubahnya."

    goto :goto_52

    :cond_ac
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_ad

    const-string p0, "Mayor calidad usa m\u00e1s RAM. Elige Personalizado para cambiarla."

    goto :goto_52

    :cond_ad
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_ae

    const-string p0, "Maior qualidade usa mais RAM. Escolha Personalizado para editar."

    goto :goto_52

    :cond_ae
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_af

    const-string p0, "\u9ad8\u8d28\u91cf\u7eb9\u7406\u5360\u7528\u66f4\u591a\u5185\u5b58\u3002\u9009\u62e9\u81ea\u5b9a\u4e49\u9884\u8bbe\u6765\u66f4\u6539\u3002"

    goto :goto_52

    :cond_af
    const-string p0, "K\u1ebft c\u1ea5u cao d\u00f9ng nhi\u1ec1u RAM h\u01a1n. Ch\u1ecdn T\u00f9y ch\u1ec9nh \u0111\u1ec3 thay \u0111\u1ed5i."

    :goto_52
    return-object p0

    :pswitch_51
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_b0

    const-string p0, "Disarankan mengikuti preset. Resolusi manual tetap dipakai saat mengganti preset."

    goto :goto_53

    :cond_b0
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_b1

    const-string p0, "Recomendada sigue el perfil. Se conserva la resoluci\u00f3n manual al cambiar de perfil."

    goto :goto_53

    :cond_b1
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_b2

    const-string p0, "Recomendada segue o perfil. A resolu\u00e7\u00e3o manual \u00e9 mantida ao trocar de perfil."

    goto :goto_53

    :cond_b2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_b3

    const-string p0, "\u63a8\u8350\u5206\u8fa8\u7387\u8ddf\u968f\u9884\u8bbe\u3002\u624b\u52a8\u5206\u8fa8\u7387\u5728\u66f4\u6362\u9884\u8bbe\u540e\u4fdd\u7559\u3002"

    goto :goto_53

    :cond_b3
    const-string p0, "\u0110\u1ec1 xu\u1ea5t theo c\u1ea5u h\u00ecnh. \u0110\u1ed9 ph\u00e2n gi\u1ea3i th\u1ee7 c\u00f4ng \u0111\u01b0\u1ee3c gi\u1eef khi \u0111\u1ed5i c\u1ea5u h\u00ecnh."

    :goto_53
    return-object p0

    :pswitch_52
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_b4

    const-string p0, "Musik di launcher saja. Audio game dan suara tombol tidak terpengaruh."

    goto :goto_54

    :cond_b4
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_b5

    const-string p0, "Solo m\u00fasica del inicio. No afecta al juego ni a los botones."

    goto :goto_54

    :cond_b5
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_b6

    const-string p0, "Apenas m\u00fasica do menu. N\u00e3o afeta o jogo nem os bot\u00f5es."

    goto :goto_54

    :cond_b6
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_b7

    const-string p0, "\u4ec5\u63a7\u5236\u542f\u52a8\u5668\u97f3\u4e50\uff0c\u4e0d\u5f71\u54cd\u6e38\u620f\u548c\u6309\u952e\u97f3\u3002"

    goto :goto_54

    :cond_b7
    const-string p0, "Ch\u1ec9 b\u1eadt nh\u1ea1c tr\u00ecnh kh\u1edfi ch\u1ea1y. \u00c2m thanh tr\u00f2 ch\u01a1i v\u00e0 n\u00fat kh\u00f4ng \u0111\u1ed5i."

    :goto_54
    return-object p0

    :pswitch_53
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_b8

    const-string p0, "Tutup Pengaturan untuk menerapkan bahasa launcher. Bahasa game dan trainer tetap."

    goto :goto_55

    :cond_b8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_b9

    const-string p0, "Cierra Ajustes para aplicar el idioma del iniciador. El juego y el trainer no cambian."

    goto :goto_55

    :cond_b9
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_ba

    const-string p0, "Feche as configura\u00e7\u00f5es para aplicar o idioma do menu. O jogo e o trainer n\u00e3o mudam."

    goto :goto_55

    :cond_ba
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_bb

    const-string p0, "\u5173\u95ed\u8bbe\u7f6e\u540e\u5e94\u7528\u542f\u52a8\u5668\u8bed\u8a00\uff0c\u4e0d\u5f71\u54cd\u6e38\u620f\u548c\u4fee\u6539\u5668\u3002"

    goto :goto_55

    :cond_bb
    const-string p0, "\u0110\u00f3ng c\u00e0i \u0111\u1eb7t \u0111\u1ec3 \u00e1p d\u1ee5ng ng\u00f4n ng\u1eef tr\u00ecnh kh\u1edfi ch\u1ea1y. Tr\u00f2 ch\u01a1i v\u00e0 trainer kh\u00f4ng \u0111\u1ed5i."

    :goto_55
    return-object p0

    :pswitch_54
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_bc

    const-string p0, "Pilih Kustom untuk mengatur grafis dan tekstur. Preset tidak mengubah FPS atau V-Sync."

    goto :goto_56

    :cond_bc
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_bd

    const-string p0, "Elige Personalizado para editar gr\u00e1ficos y texturas. No se modifican los FPS ni V-Sync."

    goto :goto_56

    :cond_bd
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_be

    const-string p0, "Escolha Personalizado para editar gr\u00e1ficos e texturas. FPS e V-Sync n\u00e3o mudam."

    goto :goto_56

    :cond_be
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_bf

    const-string p0, "\u9009\u62e9\u81ea\u5b9a\u4e49\u53ef\u7f16\u8f91\u56fe\u5f62\u548c\u7eb9\u7406\u3002\u9884\u8bbe\u4e0d\u6539\u53d8\u5e27\u7387\u6216\u5782\u76f4\u540c\u6b65\u3002"

    goto :goto_56

    :cond_bf
    const-string p0, "Ch\u1ecdn T\u00f9y ch\u1ec9nh \u0111\u1ec3 s\u1eeda \u0111\u1ed3 h\u1ecda v\u00e0 k\u1ebft c\u1ea5u. FPS v\u00e0 V-Sync \u0111\u01b0\u1ee3c gi\u1eef nguy\u00ean."

    :goto_56
    return-object p0

    :pswitch_55
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_c0

    const-string p0, "NONAKTIF"

    goto :goto_57

    :cond_c0
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_c1

    const-string p0, "NO"

    goto :goto_57

    :cond_c1
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_c2

    const-string p0, "N\u00c3O"

    goto :goto_57

    :cond_c2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_c3

    const-string p0, "\u5173"

    goto :goto_57

    :cond_c3
    const-string p0, "T\u1eaeT"

    :goto_57
    return-object p0

    :pswitch_56
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_c4

    const-string p0, "AKTIF"

    goto :goto_58

    :cond_c4
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_c5

    const-string p0, "S\u00cd"

    goto :goto_58

    :cond_c5
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_c6

    const-string p0, "SIM"

    goto :goto_58

    :cond_c6
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_c7

    const-string p0, "\u5f00"

    goto :goto_58

    :cond_c7
    const-string p0, "B\u1eacT"

    :goto_58
    return-object p0

    :pswitch_57
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_c8

    const-string p0, "BAWAAN"

    goto :goto_59

    :cond_c8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_c9

    const-string p0, "PREDETERMINADO"

    goto :goto_59

    :cond_c9
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_ca

    const-string p0, "PADR\u00c3O"

    goto :goto_59

    :cond_ca
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_cb

    const-string p0, "\u9ed8\u8ba4"

    goto :goto_59

    :cond_cb
    const-string p0, "M\u1eb6C \u0110\u1ecaNH"

    :goto_59
    return-object p0

    :pswitch_58
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_cc

    const-string p0, "SANGAT TINGGI"

    goto :goto_5a

    :cond_cc
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_cd

    const-string p0, "MUY ALTA"

    goto :goto_5a

    :cond_cd
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_ce

    const-string p0, "MUITO ALTA"

    goto :goto_5a

    :cond_ce
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_cf

    const-string p0, "\u975e\u5e38\u9ad8"

    goto :goto_5a

    :cond_cf
    const-string p0, "R\u1ea4T CAO"

    :goto_5a
    return-object p0

    :pswitch_59
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_d0

    const-string p0, "TINGGI"

    goto :goto_5c

    :cond_d0
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "ALTA"

    if-ne p0, v4, :cond_d1

    :goto_5b
    move-object p0, v0

    goto :goto_5c

    :cond_d1
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_d2

    goto :goto_5b

    :cond_d2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_d3

    const-string p0, "\u9ad8"

    goto :goto_5c

    :cond_d3
    const-string p0, "CAO"

    :goto_5c
    return-object p0

    :pswitch_5a
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_d4

    :goto_5d
    goto :goto_5e

    :cond_d4
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_d5

    goto :goto_5d

    :cond_d5
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_d6

    goto :goto_5d

    :cond_d6
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_d7

    const-string v2, "\u666e\u901a"

    goto :goto_5e

    :cond_d7
    const-string v2, "B\u00ccNH TH\u01af\u1edcNG"

    :goto_5e
    return-object v2

    :pswitch_5b
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_d8

    const-string p0, "RESOLUSI KUSTOM"

    goto :goto_5f

    :cond_d8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_d9

    const-string p0, "RESOLUCI\u00d3N PERSONALIZADA"

    goto :goto_5f

    :cond_d9
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_da

    const-string p0, "RESOLU\u00c7\u00c3O PERSONALIZADA"

    goto :goto_5f

    :cond_da
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_db

    const-string p0, "\u81ea\u5b9a\u4e49\u5206\u8fa8\u7387"

    goto :goto_5f

    :cond_db
    const-string p0, "\u0110\u1ed8 PH\u00c2N GI\u1ea2I T\u00d9Y CH\u1ec8NH"

    :goto_5f
    return-object p0

    :pswitch_5c
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_dc

    const-string p0, "MODE HEMAT RAM"

    goto :goto_60

    :cond_dc
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_dd

    const-string p0, "MODO DE MEMORIA BAJA"

    goto :goto_60

    :cond_dd
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_de

    const-string p0, "MODO DE POUCA MEM\u00d3RIA"

    goto :goto_60

    :cond_de
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_df

    const-string p0, "\u4f4e\u5185\u5b58\u6a21\u5f0f"

    goto :goto_60

    :cond_df
    const-string p0, "CH\u1ebe \u0110\u1ed8 \u00cdT RAM"

    :goto_60
    return-object p0

    :pswitch_5d
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_e0

    const-string p0, "TERENDAH"

    goto :goto_62

    :cond_e0
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "M\u00cdNIMO"

    if-ne p0, v4, :cond_e1

    :goto_61
    move-object p0, v0

    goto :goto_62

    :cond_e1
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_e2

    goto :goto_61

    :cond_e2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_e3

    const-string p0, "\u6700\u4f4e"

    goto :goto_62

    :cond_e3
    const-string p0, "TH\u1ea4P NH\u1ea4T"

    :goto_62
    return-object p0

    :pswitch_5e
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_e4

    const-string p0, "Disarankan"

    goto :goto_64

    :cond_e4
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "Recomendada"

    if-ne p0, v4, :cond_e5

    :goto_63
    move-object p0, v0

    goto :goto_64

    :cond_e5
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_e6

    goto :goto_63

    :cond_e6
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_e7

    const-string p0, "\u63a8\u8350"

    goto :goto_64

    :cond_e7
    const-string p0, "\u0110\u1ec1 xu\u1ea5t"

    :goto_64
    return-object p0

    :pswitch_5f
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_e8

    const-string p0, "MAKSIMAL"

    goto :goto_66

    :cond_e8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "M\u00c1XIMO"

    if-ne p0, v4, :cond_e9

    :goto_65
    move-object p0, v0

    goto :goto_66

    :cond_e9
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_ea

    goto :goto_65

    :cond_ea
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_eb

    const-string p0, "\u6781\u81f4"

    goto :goto_66

    :cond_eb
    const-string p0, "T\u1ed0I \u0110A"

    :goto_66
    return-object p0

    :pswitch_60
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_ec

    const-string p0, "DETAIL TINGGI"

    goto :goto_67

    :cond_ec
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_ed

    const-string p0, "FIDELIDAD"

    goto :goto_67

    :cond_ed
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_ee

    const-string p0, "FIDELIDADE"

    goto :goto_67

    :cond_ee
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_ef

    const-string p0, "\u9ad8\u4fdd\u771f"

    goto :goto_67

    :cond_ef
    const-string p0, "CHI TI\u1ebeT CAO"

    :goto_67
    return-object p0

    :pswitch_61
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_f0

    const-string p0, "KETAJAMAN"

    goto :goto_69

    :cond_f0
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "NITIDEZ"

    if-ne p0, v4, :cond_f1

    :goto_68
    move-object p0, v0

    goto :goto_69

    :cond_f1
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_f2

    goto :goto_68

    :cond_f2
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_f3

    const-string p0, "\u6e05\u6670"

    goto :goto_69

    :cond_f3
    const-string p0, "S\u1eaeC N\u00c9T"

    :goto_69
    return-object p0

    :pswitch_62
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_f4

    const-string p0, "SEIMBANG"

    goto :goto_6b

    :cond_f4
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "EQUILIBRADO"

    if-ne p0, v4, :cond_f5

    :goto_6a
    move-object p0, v0

    goto :goto_6b

    :cond_f5
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_f6

    goto :goto_6a

    :cond_f6
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_f7

    const-string p0, "\u5747\u8861"

    goto :goto_6b

    :cond_f7
    const-string p0, "C\u00c2N B\u1eb0NG"

    :goto_6b
    return-object p0

    :pswitch_63
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_f8

    const-string p0, "PERFORMA"

    goto :goto_6c

    :cond_f8
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_f9

    const-string p0, "RENDIMIENTO"

    goto :goto_6c

    :cond_f9
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_fa

    const-string p0, "DESEMPENHO"

    goto :goto_6c

    :cond_fa
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_fb

    const-string p0, "\u6027\u80fd"

    goto :goto_6c

    :cond_fb
    const-string p0, "HI\u1ec6U N\u0102NG"

    :goto_6c
    return-object p0

    :pswitch_64
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_fc

    const-string p0, "HEMAT DAYA"

    goto :goto_6d

    :cond_fc
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_fd

    const-string p0, "AHORRO DE BATER\u00cdA"

    goto :goto_6d

    :cond_fd
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_fe

    const-string p0, "ECONOMIA DE BATERIA"

    goto :goto_6d

    :cond_fe
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_ff

    const-string p0, "\u7701\u7535"

    goto :goto_6d

    :cond_ff
    const-string p0, "TI\u1ebeT KI\u1ec6M PIN"

    :goto_6d
    return-object p0

    :pswitch_65
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_100

    const-string p0, "DAYA TAHAN"

    goto :goto_6e

    :cond_100
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_101

    const-string p0, "AUTONOM\u00cdA"

    goto :goto_6e

    :cond_101
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_102

    const-string p0, "AUTONOMIA"

    goto :goto_6e

    :cond_102
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_103

    const-string p0, "\u957f\u7eed\u822a"

    goto :goto_6e

    :cond_103
    const-string p0, "TI\u1ebeT KI\u1ec6M T\u1ed0I \u0110A"

    :goto_6e
    return-object p0

    :pswitch_66
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_104

    const-string p0, "OTOMATIS"

    goto :goto_70

    :cond_104
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "AUTOM\u00c1TICO"

    if-ne p0, v4, :cond_105

    :goto_6f
    move-object p0, v0

    goto :goto_70

    :cond_105
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_106

    goto :goto_6f

    :cond_106
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_107

    const-string p0, "\u81ea\u52a8"

    goto :goto_70

    :cond_107
    const-string p0, "T\u1ef0 \u0110\u1ed8NG"

    :goto_70
    return-object p0

    :pswitch_67
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_108

    const-string p0, "KUSTOM"

    goto :goto_72

    :cond_108
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "PERSONALIZADO"

    if-ne p0, v4, :cond_109

    :goto_71
    move-object p0, v0

    goto :goto_72

    :cond_109
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_10a

    goto :goto_71

    :cond_10a
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_10b

    const-string p0, "\u81ea\u5b9a\u4e49"

    goto :goto_72

    :cond_10b
    const-string p0, "T\u00d9Y CH\u1ec8NH"

    :goto_72
    return-object p0

    :pswitch_68
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_10c

    const-string p0, "PRESET GRAFIS"

    goto :goto_74

    :cond_10c
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "PERFIL GR\u00c1FICO"

    if-ne p0, v4, :cond_10d

    :goto_73
    move-object p0, v0

    goto :goto_74

    :cond_10d
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_10e

    goto :goto_73

    :cond_10e
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_10f

    const-string p0, "\u753b\u8d28\u9884\u8bbe"

    goto :goto_74

    :cond_10f
    const-string p0, "C\u1ea4U H\u00ccNH \u0110\u1ed2 H\u1eccA"

    :goto_74
    return-object p0

    :pswitch_69
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_110

    const-string p0, "MUSIK LAUNCHER"

    goto :goto_75

    :cond_110
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v4, :cond_111

    const-string p0, "M\u00daSICA DEL INICIO"

    goto :goto_75

    :cond_111
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_112

    const-string p0, "M\u00daSICA DO MENU"

    goto :goto_75

    :cond_112
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_113

    const-string p0, "\u542f\u52a8\u5668\u97f3\u4e50"

    goto :goto_75

    :cond_113
    const-string p0, "NH\u1ea0C TR\u00ccNH KH\u1edeI CH\u1ea0Y"

    :goto_75
    return-object p0

    :pswitch_6a
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v7, :cond_114

    const-string p0, "BAHASA"

    goto :goto_77

    :cond_114
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    const-string v0, "IDIOMA"

    if-ne p0, v4, :cond_115

    :goto_76
    move-object p0, v0

    goto :goto_77

    :cond_115
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v3, :cond_116

    goto :goto_76

    :cond_116
    sget p0, Lcom/d4trainer/plus/LauncherText;->language:I

    if-ne p0, v5, :cond_117

    const-string p0, "\u8bed\u8a00"

    goto :goto_77

    :cond_117
    const-string p0, "NG\u00d4N NG\u1eee"

    :goto_77
    return-object p0

    :cond_118
    :goto_78
    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7eda314a -> :sswitch_6a
        -0x7bd753dd -> :sswitch_69
        -0x7b2f4909 -> :sswitch_68
        -0x7aef0ac3 -> :sswitch_67
        -0x7a332345 -> :sswitch_66
        -0x79cdd64e -> :sswitch_65
        -0x79209ddf -> :sswitch_64
        -0x77ae97fc -> :sswitch_63
        -0x772abbe9 -> :sswitch_62
        -0x76664f19 -> :sswitch_61
        -0x718f5b5e -> :sswitch_60
        -0x6f704903 -> :sswitch_5f
        -0x6d5099d1 -> :sswitch_5e
        -0x6c9bdee4 -> :sswitch_5d
        -0x6a916278 -> :sswitch_5c
        -0x67e8194a -> :sswitch_5b
        -0x661ec7a3 -> :sswitch_5a
        -0x58bc8998 -> :sswitch_59
        -0x53158c31 -> :sswitch_58
        -0x529d28d7 -> :sswitch_57
        -0x50b5e66e -> :sswitch_56
        -0x4d0c8905 -> :sswitch_55
        -0x46e179c5 -> :sswitch_54
        -0x4530254b -> :sswitch_53
        -0x4414a2f8 -> :sswitch_52
        -0x42749b54 -> :sswitch_51
        -0x3747c5f2 -> :sswitch_50
        -0x35af0f66 -> :sswitch_4f
        -0x331ec9bd -> :sswitch_4e
        -0x31a30f4f -> :sswitch_4d
        -0x31877ca8 -> :sswitch_4c
        -0x2d5581b4 -> :sswitch_4b
        -0x2c3be146 -> :sswitch_4a
        -0x2be4e804 -> :sswitch_49
        -0x2b23e343 -> :sswitch_48
        -0x277e25c4 -> :sswitch_47
        -0x2613195d -> :sswitch_46
        -0x242a89e1 -> :sswitch_45
        -0x22c9c109 -> :sswitch_44
        -0x1bb5ca21 -> :sswitch_43
        -0x19f70423 -> :sswitch_42
        -0x18b7f6f5 -> :sswitch_41
        -0xacd4cba -> :sswitch_40
        -0xa4f0277 -> :sswitch_3f
        -0x774bbc2 -> :sswitch_3e
        -0x49daef0 -> :sswitch_3d
        -0x427342a -> :sswitch_3c
        -0x23f0b3d -> :sswitch_3b
        -0xef43ab -> :sswitch_3a
        0x9df -> :sswitch_39
        0x12734 -> :sswitch_38
        0x1314f -> :sswitch_37
        0x1426b -> :sswitch_36
        0x1ed5af -> :sswitch_35
        0x1f7907 -> :sswitch_34
        0x21d5a2 -> :sswitch_33
        0x258334 -> :sswitch_32
        0x27359d -> :sswitch_31
        0x2a18a55 -> :sswitch_30
        0x3e2c62d -> :sswitch_2f
        0x3e2edd8 -> :sswitch_2e
        0x4b900d5 -> :sswitch_2d
        0x4bf7e67 -> :sswitch_2c
        0x4c4d1bb -> :sswitch_2b
        0x5c2854d -> :sswitch_2a
        0x1379ac52 -> :sswitch_29
        0x13ef665a -> :sswitch_28
        0x1651568b -> :sswitch_27
        0x169f68c1 -> :sswitch_26
        0x1c8a369a -> :sswitch_25
        0x1d0c220d -> :sswitch_24
        0x22b5febb -> :sswitch_23
        0x2816a410 -> :sswitch_22
        0x2be89cab -> :sswitch_21
        0x34a69a8b -> :sswitch_20
        0x356265ea -> :sswitch_1f
        0x35a5e485 -> :sswitch_1e
        0x383c0d3b -> :sswitch_1d
        0x387d8e76 -> :sswitch_1c
        0x39e1d1ba -> :sswitch_1b
        0x39f7dccb -> :sswitch_1a
        0x3c4e61c5 -> :sswitch_19
        0x3f73e175 -> :sswitch_18
        0x3fe381e7 -> :sswitch_17
        0x4b264691 -> :sswitch_16
        0x4c641ebb -> :sswitch_15
        0x50eede82 -> :sswitch_14
        0x5110fef5 -> :sswitch_13
        0x521782dd -> :sswitch_12
        0x57aed185 -> :sswitch_11
        0x595d2043 -> :sswitch_10
        0x5a31724c -> :sswitch_f
        0x5d254200 -> :sswitch_e
        0x5d482ab9 -> :sswitch_d
        0x5dac2bf4 -> :sswitch_c
        0x6149c804 -> :sswitch_b
        0x614b4793 -> :sswitch_a
        0x630b9bb0 -> :sswitch_9
        0x6a07558f -> :sswitch_8
        0x6acac214 -> :sswitch_7
        0x6d20e351 -> :sswitch_6
        0x6d74de96 -> :sswitch_5
        0x70f9dc38 -> :sswitch_4
        0x724d7eec -> :sswitch_3
        0x77297f71 -> :sswitch_2
        0x77df1a9a -> :sswitch_1
        0x7ae9ebc9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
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
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
