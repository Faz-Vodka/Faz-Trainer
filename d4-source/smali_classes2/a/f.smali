.class public final synthetic La/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V
    .locals 0

    iput p4, p0, La/f;->a:I

    iput-object p1, p0, La/f;->c:Ljava/lang/Object;

    iput-object p2, p0, La/f;->d:Ljava/lang/Object;

    iput-boolean p3, p0, La/f;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, La/f;->a:I

    if-eqz v0, :cond_0

    iget-object v0, p0, La/f;->c:Ljava/lang/Object;

    check-cast v0, Lcom/d4trainer/overlay/ThemeTransferActivity;

    iget-object v1, p0, La/f;->d:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    iget-boolean v2, p0, La/f;->b:Z

    invoke-static {v0, v1, v2}, Lcom/d4trainer/overlay/ThemeTransferActivity;->a(Lcom/d4trainer/overlay/ThemeTransferActivity;Landroid/content/Context;Z)V

    return-void

    :cond_0
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->setBackgroundThreadPriority()V

    iget-object v0, p0, La/f;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, La/f;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-boolean v2, p0, La/f;->b:Z

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtBridge;->initAllWithRetry(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
