.class public final Lb/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final b:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb/b;->a:Landroid/app/Activity;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lb/b;->b:Z

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb/b;->a:Landroid/app/Activity;

    iput-boolean p2, p0, Lb/b;->b:Z

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 2

    iget-object v0, p0, Lb/b;->a:Landroid/app/Activity;

    if-ne p1, v0, :cond_3

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->markActivityBackground(Lb/b;)V

    iget-boolean v0, p0, Lb/b;->b:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v1, "com.d4trainer.action.GAME_BG"

    invoke-static {p1, v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->sendAction(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Ld/e;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    sget-object v0, Ld/e;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    :cond_2
    invoke-static {p1}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v1, "com.d4trainer.action.LAUNCHER_DESTROYED"

    invoke-static {p1, v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->sendAction(Landroid/content/Context;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/perf/PerfRuntime;->onActivityForeground(Lb/b;Landroid/app/Activity;)V

    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/perf/PerfRuntime;->onActivityForeground(Lb/b;Landroid/app/Activity;)V

    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 2

    iget-object v0, p0, Lb/b;->a:Landroid/app/Activity;

    if-ne p1, v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->markActivityBackground(Lb/b;)V

    invoke-static {p1}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lb/b;->b:Z

    if-eqz v0, :cond_0

    const-string v1, "com.d4trainer.action.GAME_BG"

    goto :goto_0

    :cond_0
    const-string v1, "com.d4trainer.action.LAUNCHER_BG"

    :goto_0
    invoke-static {p1, v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->sendAction(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
