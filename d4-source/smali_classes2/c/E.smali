.class public final synthetic Lc/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le/a;
.implements Le/c;


# instance fields
.field public final synthetic a:Lc/G;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lc/G;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lc/E;->a:Lc/G;

    iput-object p2, p0, Lc/E;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    iget-object v0, p0, Lc/E;->a:Lc/G;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lc/E;->b:Ljava/lang/Object;

    check-cast p0, Lg/a;

    invoke-virtual {p0}, Lg/a;->f()Lg/a;

    move-result-object v1

    iget-object v2, v0, Lc/G;->b:Lf/a;

    invoke-virtual {v2}, Lf/a;->g()Lg/a;

    move-result-object v3

    iget v4, v3, Lg/a;->y:I

    iput v4, v1, Lg/a;->y:I

    iget v4, v3, Lg/a;->A:I

    iput v4, v1, Lg/a;->A:I

    iget v3, v3, Lg/a;->H:I

    iput v3, v1, Lg/a;->H:I

    invoke-virtual {v2, v1}, Lf/a;->m(Lg/a;)V

    iget-object v1, v0, Lc/G;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    iget-object v0, v0, Lc/G;->e:Lc/v;

    iget-object p0, p0, Lg/a;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Applied preset: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method

.method public final b(Le/d;)V
    .locals 5

    iget-object v0, p0, Lc/E;->a:Lc/G;

    iget-object v1, p0, Lc/E;->b:Ljava/lang/Object;

    const-string v2, "hud_fps_pos"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget v2, p1, Le/d;->t:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_5

    const-string v2, "TOP_LEFT"

    goto :goto_2

    :cond_5
    const/4 v3, 0x2

    if-ne v2, v3, :cond_6

    const-string v2, "BOTTOM_LEFT"

    goto :goto_2

    :cond_6
    const/4 v3, 0x3

    if-ne v2, v3, :cond_7

    const-string v2, "BOTTOM_RIGHT"

    goto :goto_2

    :cond_7
    const-string v2, "TOP_RIGHT"

    :goto_2
    iget-object v3, v0, Lc/G;->b:Lf/a;

    iget-object v4, v3, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v1, "hud_fps_pos"

    invoke-interface {v4, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, v0, Lc/G;->e:Lc/v;

    iget-object v0, v0, Lc/v;->g:Lc/g;

    invoke-virtual {v0, v3}, Lc/g;->b(Lf/a;)V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->onFpsHudChanged()V

    return-void

    :cond_8
    iget-boolean v2, p1, Le/d;->r:Z

    iget-object v0, v0, Lc/G;->b:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
