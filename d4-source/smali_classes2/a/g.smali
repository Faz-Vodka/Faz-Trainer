.class public final La/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    const-string p0, ":game bound to TrainerOverlayService (:trainer)"

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->onServiceConnectedReRegister()V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const-string p0, ":game disconnected from TrainerOverlayService (:trainer)"

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->onServiceDisconnected()V

    return-void
.end method

.method public final onBindingDied(Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, ":game binding died for TrainerOverlayService (:trainer); scheduling auto-recovery"

    invoke-static {v0}, La/i;->M(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->onBindingDied(Landroid/content/ServiceConnection;)V

    return-void
.end method

.method public final onNullBinding(Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, ":game received null binding for TrainerOverlayService (:trainer); scheduling auto-recovery"

    invoke-static {v0}, La/i;->M(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->onBindingDied(Landroid/content/ServiceConnection;)V

    return-void
.end method
