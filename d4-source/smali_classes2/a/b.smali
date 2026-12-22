.class public final synthetic La/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic a:La/d;

.field public final synthetic b:Lc/p;


# direct methods
.method public synthetic constructor <init>(La/d;Lc/p;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/b;->a:La/d;

    iput-object p2, p0, La/b;->b:Lc/p;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .locals 2

    iget-object v0, p0, La/b;->a:La/d;

    iget-object v1, v0, La/d;->f:Landroid/os/IBinder;

    if-eqz v1, :cond_dead

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_dead

    return-void

    :cond_dead
    iget-object p0, p0, La/b;->b:Lc/p;

    const-string v0, ":game process Binder died"

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/p;->run()V

    return-void
.end method
