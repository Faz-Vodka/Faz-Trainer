.class public final Lcom/d4trainer/plus/LauncherLowMem;
.super Ljava/lang/Object;
.source "LauncherLowMem.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyLaunchArgs(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/d4trainer/plus/LauncherLowMem;->applyLaunchArgs(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method public static applyLaunchArgs(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/LowMemoryManager;->applyLaunchArgs(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    const-string p2, "modPoolLimit"

    const-string p3, ""

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4ExtBridge;->onModPoolOptionChanged(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    :cond_0
    return-void
.end method

.method public static getLowMemoryMode(Landroid/content/Context;)I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/LowMemoryManager;->getMode(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static isLowMemoryEnabled(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/LowMemoryManager;->isEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static isUnder10GbRam(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/LowMemoryManager;->isUnder10GbRam(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method
