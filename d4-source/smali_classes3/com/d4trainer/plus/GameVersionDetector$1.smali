.class Lcom/d4trainer/plus/GameVersionDetector$1;
.super Ljava/lang/Object;
.source "GameVersionDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/GameVersionDetector;->onLauncherResumeAsync(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/GameVersionDetector$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->-$$Nest$sfgetsCachedVersion()I

    move-result v0

    iget-object v1, p0, Lcom/d4trainer/plus/GameVersionDetector$1;->val$appCtx:Landroid/content/Context;

    iget-object v2, p0, Lcom/d4trainer/plus/GameVersionDetector$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v2}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/d4trainer/plus/GameVersionDetector;->detectAndPersist(Landroid/content/Context;Ljava/io/File;Z)I

    move-result v1

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/PedCatalog;->resetVersionCache()V

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/GameVersionDetector$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->refreshDataVersionBadge(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    return-void
.end method
