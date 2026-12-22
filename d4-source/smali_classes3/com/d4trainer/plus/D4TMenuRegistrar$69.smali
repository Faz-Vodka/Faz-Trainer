.class Lcom/d4trainer/plus/D4TMenuRegistrar$69;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$origResetAll:Le/a;

.field final synthetic val$resetExtendedUi:Ljava/lang/Runnable;

.field final synthetic val$spAtPlayerItem:Le/d;

.field final synthetic val$spPersistItem:Le/d;


# direct methods
.method constructor <init>(Lc/v;Le/a;Ljava/lang/Runnable;Le/d;Le/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$origResetAll:Le/a;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$resetExtendedUi:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$spAtPlayerItem:Le/d;

    iput-object p5, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$spPersistItem:Le/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 10

    nop

    nop

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    const-string v1, "saved_positions_v1"

    const-string v2, "addon_weapons_v1"

    const-string v3, "addon_cars_v1"

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v5, v5, Lc/v;->c:Lf/a;

    iget-object v5, v5, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v5, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v6, v6, Lc/v;->c:Lf/a;

    iget-object v6, v6, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v6, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v0, v4

    move-object v5, v0

    move-object v6, v5

    :goto_0
    iget-object v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$origResetAll:Le/a;

    if-eqz v7, :cond_1

    iget-object v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$origResetAll:Le/a;

    invoke-interface {v7}, Le/a;->a()V

    :cond_1
    iget-object v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v7, v7, Lc/v;->c:Lf/a;

    const/4 v8, 0x1

    if-eqz v7, :cond_5

    iget-object v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v7, v7, Lc/v;->c:Lf/a;

    iget-object v7, v7, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v7, :cond_5

    iget-object v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v7, v7, Lc/v;->c:Lf/a;

    iget-object v7, v7, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v9, "d4t_hybrid_grid_v9"

    invoke-interface {v7, v9, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    invoke-interface {v7, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {v7, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_3
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-interface {v7, v1, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_4
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->f:Lc/G;

    invoke-virtual {v0}, Lc/G;->j()V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    const/4 v1, 0x0

    iput v1, v0, Lc/v;->z:I

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iput v1, v0, Lc/v;->A:I

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->resetCustomSize(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smsyncSizeSliders(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$resetExtendedUi:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->e:Le/i;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->e:Le/i;

    iget-object v2, v2, Le/i;->b:Ljava/util/LinkedHashMap;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->e:Le/i;

    iget-object v2, v2, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_6

    iget v5, v3, Le/d;->f:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_6

    iget-object v5, v3, Le/d;->g:Le/j;

    sget-object v6, Le/j;->b:Le/j;

    if-ne v5, v6, :cond_6

    iget-boolean v5, v3, Le/d;->r:Z

    if-eqz v5, :cond_6

    invoke-virtual {v3, v1, v1}, Le/d;->b(ZZ)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    goto :goto_1

    :cond_7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->d:La/d;

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->d:La/d;

    new-instance v3, Ljava/lang/Thread;

    new-instance v5, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;

    invoke-direct {v5, p0, v0, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar$69$1;-><init>(Lcom/d4trainer/plus/D4TMenuRegistrar$69;Ljava/util/List;La/d;)V

    const-string v0, "d4t-reset-base"

    invoke-direct {v3, v5, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    :cond_8
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$spAtPlayerItem:Le/d;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$spAtPlayerItem:Le/d;

    invoke-virtual {v0, v8, v1}, Le/d;->b(ZZ)V

    :cond_9
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$spPersistItem:Le/d;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$spPersistItem:Le/d;

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    :cond_a
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->resetDefaults(Lc/v;)V

    invoke-static {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->resetDefaults(Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateGuideOpenComboLabel(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateGuideNitroBtnLabel(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSpawnSettingsToNative(Lc/v;)V

    const-string v0, "ext_misc_reset_all"

    invoke-static {v0, v1, v4}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->l()V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    :cond_b
    return-void
.end method
