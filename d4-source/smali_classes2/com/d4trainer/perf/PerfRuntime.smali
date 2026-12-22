.class public final Lcom/d4trainer/perf/PerfRuntime;
.super Ljava/lang/Object;
.source "PerfRuntime.java"


# static fields
.field private static final EMPTY_STRINGS:[Ljava/lang/String;

.field private static final FM_CACHE_SIZE:I = 0xc

.field private static final INTERFACE_GAME_SESSION:Ljava/lang/String; = "com.d4trainer.IGameSession"

.field private static final KEY_FP_MATCH:Ljava/lang/String; = "fp_match_v3"

.field private static final KEY_FP_META:Ljava/lang/String; = "fp_meta_v3"

.field private static final KEY_FP_SUMMARY:Ljava/lang/String; = "fp_summary_v2"

.field private static final ONLINE_CACHE_TTL_MS:J = 0x7d0L

.field private static final PERF_PREFS_NAME:Ljava/lang/String; = "d4t_perf_cache"

.field private static final PREF_LOCK:Ljava/lang/Object;

.field private static final RAM_MONITOR_LOCK:Ljava/lang/Object;

.field private static final RECENTS_SAVE_DEBOUNCE_MS:J = 0x12cL

.field private static final THEME_SAVE_DEBOUNCE_MS:J = 0xfaL

.field private static final TOGGLE_LAYOUT_MIN_INTERVAL_MS:J = 0x10L

.field private static sCachedToggleSafeArea:Ld/h;

.field private static final sFlushRecentsRunnable:Ljava/lang/Runnable;

.field private static final sFlushThemeRunnable:Ljava/lang/Runnable;

.field private static final sFmCenters:[F

.field private static sFmNextSlot:I

.field private static final sFmPaints:[Landroid/graphics/Paint;

.field private static final sFmSizes:[F

.field private static volatile sGameFgSent:Z

.field private static sLastToggleLayoutMs:J

.field private static sLastToggleX:I

.field private static sLastToggleY:I

.field private static volatile sLauncherFgSent:Z

.field private static volatile sMainHandler:Landroid/os/Handler;

.field private static volatile sOnlineCacheTimeMs:J

.field private static volatile sOnlineCachedBinder:Landroid/os/IBinder;

.field private static volatile sOnlineCachedValue:Z

.field private static sPendingRecentsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sPendingRecentsSettings:Lf/a;

.field private static sPendingThemeSettings:Lf/a;

.field private static sPendingThemeValue:Lg/a;

.field private static final sScratchFm:Landroid/graphics/Paint$FontMetrics;

.field private static volatile sTfMedBold:Landroid/graphics/Typeface;

.field private static volatile sTfMedReg:Landroid/graphics/Typeface;

.field private static volatile sTfMonoBold:Landroid/graphics/Typeface;

.field private static volatile sTfMonoReg:Landroid/graphics/Typeface;

.field private static volatile sTfSansBold:Landroid/graphics/Typeface;

.field private static volatile sTfSansReg:Landroid/graphics/Typeface;

.field private static final sTypefaceCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sVehicleCategoryCache:[[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smflushRecentsInternal(Z)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->flushRecentsInternal(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smflushThemeInternal(Z)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->flushThemeInternal(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 49
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->EMPTY_STRINGS:[Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    .line 65
    new-instance v0, Lcom/d4trainer/perf/PerfRuntime$1;

    invoke-direct {v0}, Lcom/d4trainer/perf/PerfRuntime$1;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sFlushThemeRunnable:Ljava/lang/Runnable;

    .line 72
    new-instance v0, Lcom/d4trainer/perf/PerfRuntime$2;

    invoke-direct {v0}, Lcom/d4trainer/perf/PerfRuntime$2;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sFlushRecentsRunnable:Ljava/lang/Runnable;

    .line 81
    const/16 v0, 0xc

    new-array v1, v0, [Landroid/graphics/Paint;

    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sFmPaints:[Landroid/graphics/Paint;

    .line 82
    new-array v1, v0, [F

    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sFmSizes:[F

    .line 83
    new-array v0, v0, [F

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sFmCenters:[F

    .line 84
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sScratchFm:Landroid/graphics/Paint$FontMetrics;

    .line 90
    const/high16 v0, -0x80000000

    sput v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleX:I

    .line 91
    sput v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleY:I

    .line 94
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->RAM_MONITOR_LOCK:Ljava/lang/Object;

    .line 100
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sTypefaceCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    return-void
.end method

.method private static buildApkFingerprintMeta(Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    .line 473
    const-string v0, "|"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 474
    return-object v1

    .line 477
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 478
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 479
    if-eqz v3, :cond_4

    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-eqz v4, :cond_4

    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 482
    :cond_1
    new-instance v4, Ljava/io/File;

    iget-object v5, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 483
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    .line 484
    return-object v1

    .line 486
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 487
    nop

    .line 488
    if-eqz p0, :cond_3

    if-eqz v2, :cond_3

    .line 489
    const/4 v5, 0x0

    invoke-virtual {p0, v2, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 490
    if-eqz p0, :cond_3

    .line 491
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    goto :goto_0

    .line 494
    :cond_3
    const/4 p0, -0x1

    :goto_0
    iget-object v2, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 480
    :cond_4
    :goto_1
    return-object v1

    .line 495
    :catchall_0
    move-exception p0

    .line 496
    return-object v1
.end method

.method public static cancelPendingRecents()V
    .locals 2

    .line 273
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 274
    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsSettings:Lf/a;

    .line 275
    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    .line 276
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->sMainHandler:Landroid/os/Handler;

    .line 278
    if-eqz v0, :cond_0

    .line 279
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sFlushRecentsRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 281
    :cond_0
    return-void

    .line 276
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static flushPendingPrefs(Z)V
    .locals 0

    .line 288
    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->flushThemeInternal(Z)V

    .line 289
    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->flushRecentsInternal(Z)V

    .line 290
    return-void
.end method

.method public static flushRecentsIfPending()V
    .locals 1

    .line 284
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->flushRecentsInternal(Z)V

    .line 285
    return-void
.end method

.method private static flushRecentsInternal(Z)V
    .locals 4

    .line 318
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 319
    :try_start_0
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsSettings:Lf/a;

    .line 320
    sget-object v2, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    .line 321
    const/4 v3, 0x0

    sput-object v3, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsSettings:Lf/a;

    .line 322
    sput-object v3, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    .line 323
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->sMainHandler:Landroid/os/Handler;

    .line 325
    if-eqz v0, :cond_0

    .line 326
    sget-object v3, Lcom/d4trainer/perf/PerfRuntime;->sFlushRecentsRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 328
    :cond_0
    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    iget-object v0, v1, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_2

    .line 329
    iget-object v0, v1, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "recents_csv"

    invoke-static {v2}, Lf/a;->j(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 330
    if-eqz p0, :cond_1

    .line 331
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 333
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 336
    :cond_2
    :goto_0
    return-void

    .line 323
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static flushThemeInternal(Z)V
    .locals 4

    .line 295
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 296
    :try_start_0
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeSettings:Lf/a;

    .line 297
    sget-object v2, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeValue:Lg/a;

    .line 298
    const/4 v3, 0x0

    sput-object v3, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeSettings:Lf/a;

    .line 299
    sput-object v3, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeValue:Lg/a;

    .line 300
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->sMainHandler:Landroid/os/Handler;

    .line 302
    if-eqz v0, :cond_0

    .line 303
    sget-object v3, Lcom/d4trainer/perf/PerfRuntime;->sFlushThemeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 305
    :cond_0
    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    iget-object v0, v1, Lf/a;->b:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_2

    .line 306
    iget-object v0, v1, Lf/a;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme_json"

    invoke-virtual {v2}, Lg/a;->o()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 307
    if-eqz p0, :cond_1

    .line 308
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 310
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 313
    :cond_2
    :goto_0
    return-void

    .line 300
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getFontCenterOffset(Landroid/graphics/Paint;)F
    .locals 5

    .line 371
    if-nez p0, :cond_0

    .line 372
    const/4 p0, 0x0

    return p0

    .line 374
    :cond_0
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->isMainThread()Z

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    if-nez v0, :cond_1

    .line 375
    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    .line 376
    iget v0, p0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v0, p0

    mul-float/2addr v0, v1

    return v0

    .line 378
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    .line 379
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xc

    if-ge v2, v3, :cond_3

    .line 380
    sget-object v3, Lcom/d4trainer/perf/PerfRuntime;->sFmPaints:[Landroid/graphics/Paint;

    aget-object v3, v3, v2

    if-ne v3, p0, :cond_2

    sget-object v3, Lcom/d4trainer/perf/PerfRuntime;->sFmSizes:[F

    aget v3, v3, v2

    cmpl-float v3, v3, v0

    if-nez v3, :cond_2

    .line 381
    sget-object p0, Lcom/d4trainer/perf/PerfRuntime;->sFmCenters:[F

    aget p0, p0, v2

    return p0

    .line 379
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 384
    :cond_3
    sget-object v2, Lcom/d4trainer/perf/PerfRuntime;->sScratchFm:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {p0, v2}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 385
    sget-object v2, Lcom/d4trainer/perf/PerfRuntime;->sScratchFm:Landroid/graphics/Paint$FontMetrics;

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sget-object v4, Lcom/d4trainer/perf/PerfRuntime;->sScratchFm:Landroid/graphics/Paint$FontMetrics;

    iget v4, v4, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, v4

    mul-float/2addr v2, v1

    .line 386
    sget v1, Lcom/d4trainer/perf/PerfRuntime;->sFmNextSlot:I

    .line 387
    add-int/lit8 v4, v1, 0x1

    rem-int/2addr v4, v3

    sput v4, Lcom/d4trainer/perf/PerfRuntime;->sFmNextSlot:I

    .line 388
    sget-object v3, Lcom/d4trainer/perf/PerfRuntime;->sFmPaints:[Landroid/graphics/Paint;

    aput-object p0, v3, v1

    .line 389
    sget-object p0, Lcom/d4trainer/perf/PerfRuntime;->sFmSizes:[F

    aput v0, p0, v1

    .line 390
    sget-object p0, Lcom/d4trainer/perf/PerfRuntime;->sFmCenters:[F

    aput v2, p0, v1

    .line 391
    return v2
.end method

.method public static getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;
    .locals 4

    .line 579
    const-string v0, "monospace"

    const-string v1, "sans-serif-medium"

    const-string v2, "sans-serif"

    if-nez p1, :cond_5

    .line 580
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 581
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfSansReg:Landroid/graphics/Typeface;

    .line 582
    if-nez p1, :cond_0

    .line 583
    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 584
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfSansReg:Landroid/graphics/Typeface;

    .line 586
    :cond_0
    return-object p1

    .line 588
    :cond_1
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 589
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMedReg:Landroid/graphics/Typeface;

    .line 590
    if-nez p1, :cond_2

    .line 591
    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 592
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMedReg:Landroid/graphics/Typeface;

    .line 594
    :cond_2
    return-object p1

    .line 596
    :cond_3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 597
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMonoReg:Landroid/graphics/Typeface;

    .line 598
    if-nez p1, :cond_4

    .line 599
    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 600
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMonoReg:Landroid/graphics/Typeface;

    .line 602
    :cond_4
    return-object p1

    .line 604
    :cond_5
    const/4 v3, 0x1

    if-ne p1, v3, :cond_b

    .line 605
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 606
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfSansBold:Landroid/graphics/Typeface;

    .line 607
    if-nez p1, :cond_6

    .line 608
    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 609
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfSansBold:Landroid/graphics/Typeface;

    .line 611
    :cond_6
    return-object p1

    .line 613
    :cond_7
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 614
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMedBold:Landroid/graphics/Typeface;

    .line 615
    if-nez p1, :cond_8

    .line 616
    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 617
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMedBold:Landroid/graphics/Typeface;

    .line 619
    :cond_8
    return-object p1

    .line 621
    :cond_9
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 622
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMonoBold:Landroid/graphics/Typeface;

    .line 623
    if-nez p1, :cond_a

    .line 624
    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 625
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTfMonoBold:Landroid/graphics/Typeface;

    .line 627
    :cond_a
    return-object p1

    .line 630
    :cond_b
    if-nez p0, :cond_c

    const-string v0, ""

    goto :goto_0

    :cond_c
    move-object v0, p0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 631
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sTypefaceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    .line 632
    if-eqz v1, :cond_d

    .line 633
    return-object v1

    .line 635
    :cond_d
    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    .line 636
    if-eqz p0, :cond_e

    .line 637
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sTypefaceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;

    .line 638
    if-eqz p1, :cond_e

    .line 639
    return-object p1

    .line 642
    :cond_e
    return-object p0
.end method

.method public static getVehicleCategoryItemsCached(I)[Ljava/lang/String;
    .locals 4

    .line 549
    invoke-static {}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategories()[Ljava/lang/String;

    move-result-object v0

    .line 550
    if-eqz v0, :cond_7

    if-ltz p0, :cond_7

    array-length v1, v0

    if-lt p0, v1, :cond_0

    goto :goto_3

    .line 553
    :cond_0
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sVehicleCategoryCache:[[Ljava/lang/String;

    .line 554
    if-eqz v1, :cond_1

    array-length v2, v1

    array-length v3, v0

    if-eq v2, v3, :cond_2

    .line 555
    :cond_1
    array-length v1, v0

    new-array v1, v1, [[Ljava/lang/String;

    .line 556
    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sVehicleCategoryCache:[[Ljava/lang/String;

    .line 558
    :cond_2
    aget-object v2, v1, p0

    .line 559
    if-eqz v2, :cond_3

    .line 560
    return-object v2

    .line 562
    :cond_3
    aget-object v0, v0, p0

    .line 563
    if-eqz v0, :cond_4

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    goto :goto_0

    :cond_4
    const/4 v2, -0x1

    .line 564
    :goto_0
    if-ltz v2, :cond_6

    .line 565
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 566
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->EMPTY_STRINGS:[Ljava/lang/String;

    goto :goto_1

    :cond_5
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 567
    :goto_1
    goto :goto_2

    .line 568
    :cond_6
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->EMPTY_STRINGS:[Ljava/lang/String;

    .line 570
    :goto_2
    aput-object v0, v1, p0

    .line 571
    return-object v0

    .line 551
    :cond_7
    :goto_3
    sget-object p0, Lcom/d4trainer/perf/PerfRuntime;->EMPTY_STRINGS:[Ljava/lang/String;

    return-object p0
.end method

.method public static invalidateOnlineCache()V
    .locals 2

    .line 133
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCacheTimeMs:J

    .line 134
    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedBinder:Landroid/os/IBinder;

    .line 135
    return-void
.end method

.method public static isCachedOnlineBlocked(La/d;)Z
    .locals 7

    .line 145
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 146
    return v0

    .line 148
    :cond_0
    iget-boolean v1, p0, La/d;->h:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 149
    return v2

    .line 151
    :cond_1
    iget-object p0, p0, La/d;->f:Landroid/os/IBinder;

    .line 152
    if-nez p0, :cond_2

    .line 153
    return v0

    .line 155
    :cond_2
    sget-wide v3, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCacheTimeMs:J

    .line 156
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_4

    sget-boolean v1, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedValue:Z

    if-eqz v1, :cond_4

    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedBinder:Landroid/os/IBinder;

    if-eqz v1, :cond_3

    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedBinder:Landroid/os/IBinder;

    if-ne v1, p0, :cond_4

    .line 158
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x7d0

    cmp-long p0, v5, v3

    if-gez p0, :cond_4

    .line 159
    return v2

    .line 161
    :cond_4
    return v0
.end method

.method private static isMainThread()Z
    .locals 2

    .line 125
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isOnlineCached(La/d;)Z
    .locals 9

    .line 165
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 166
    return v0

    .line 168
    :cond_0
    iget-boolean v1, p0, La/d;->h:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 169
    return v2

    .line 171
    :cond_1
    iget-object p0, p0, La/d;->f:Landroid/os/IBinder;

    .line 172
    if-eqz p0, :cond_6

    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_1

    .line 176
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 177
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedBinder:Landroid/os/IBinder;

    if-ne p0, v1, :cond_3

    sget-wide v5, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCacheTimeMs:J

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-lez v1, :cond_3

    sget-wide v5, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCacheTimeMs:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x7d0

    cmp-long v1, v5, v7

    if-gez v1, :cond_3

    .line 179
    sget-boolean p0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedValue:Z

    return p0

    .line 181
    :cond_3
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 182
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 184
    :try_start_0
    const-string v6, "com.d4trainer.IGameSession"

    invoke-virtual {v1, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 185
    const/4 v6, 0x2

    invoke-interface {p0, v6, v1, v5, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v6
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v6, :cond_4

    .line 186
    nop

    .line 199
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 200
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 186
    return v0

    .line 188
    :cond_4
    :try_start_1
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V

    .line 189
    invoke-virtual {v5}, Landroid/os/Parcel;->readInt()I

    move-result v6

    if-eqz v6, :cond_5

    move v0, v2

    .line 190
    :cond_5
    sput-object p0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedBinder:Landroid/os/IBinder;

    .line 191
    sput-boolean v0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedValue:Z

    .line 192
    sput-wide v3, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCacheTimeMs:J
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 193
    nop

    .line 199
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 200
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 193
    return v0

    .line 199
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 194
    :catch_0
    move-exception p0

    .line 195
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binder online query failed (fail-closed): "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    .line 196
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->invalidateOnlineCache()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 197
    nop

    .line 199
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 200
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 197
    return v2

    .line 199
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 200
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 201
    throw p0

    .line 173
    :cond_6
    :goto_1
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->invalidateOnlineCache()V

    .line 174
    return v0
.end method

.method private static mainHandler()Landroid/os/Handler;
    .locals 2

    .line 116
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->sMainHandler:Landroid/os/Handler;

    .line 117
    if-nez v0, :cond_0

    .line 118
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 119
    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sMainHandler:Landroid/os/Handler;

    .line 121
    :cond_0
    return-object v0
.end method

.method public static markActivityBackground(Lb/b;)V
    .locals 1

    .line 690
    if-nez p0, :cond_0

    .line 691
    return-void

    .line 693
    :cond_0
    iget-boolean p0, p0, Lb/b;->b:Z

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 694
    sput-boolean v0, Lcom/d4trainer/perf/PerfRuntime;->sGameFgSent:Z

    goto :goto_0

    .line 696
    :cond_1
    sput-boolean v0, Lcom/d4trainer/perf/PerfRuntime;->sLauncherFgSent:Z

    .line 698
    :goto_0
    return-void
.end method

.method public static notifyRamMonitor()V
    .locals 2

    .line 463
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->RAM_MONITOR_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 464
    :try_start_0
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->RAM_MONITOR_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 465
    monitor-exit v0

    .line 466
    return-void

    .line 465
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static onActivityForeground(Lb/b;Landroid/app/Activity;)V
    .locals 1

    .line 668
    if-eqz p0, :cond_5

    iget-object v0, p0, Lb/b;->a:Landroid/app/Activity;

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 671
    :cond_0
    invoke-static {p1}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 672
    return-void

    .line 674
    :cond_1
    iget-boolean p0, p0, Lb/b;->b:Z

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    .line 675
    sget-boolean p0, Lcom/d4trainer/perf/PerfRuntime;->sGameFgSent:Z

    if-eqz p0, :cond_2

    .line 676
    return-void

    .line 678
    :cond_2
    sput-boolean v0, Lcom/d4trainer/perf/PerfRuntime;->sGameFgSent:Z

    .line 679
    const-string p0, "com.d4trainer.action.GAME_FG"

    invoke-static {p1, p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->sendAction(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 681
    :cond_3
    sget-boolean p0, Lcom/d4trainer/perf/PerfRuntime;->sLauncherFgSent:Z

    if-eqz p0, :cond_4

    .line 682
    return-void

    .line 684
    :cond_4
    sput-boolean v0, Lcom/d4trainer/perf/PerfRuntime;->sLauncherFgSent:Z

    .line 685
    const-string p0, "com.d4trainer.action.LAUNCHER_FG"

    invoke-static {p1, p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->sendAction(Landroid/content/Context;Ljava/lang/String;)V

    .line 687
    :goto_0
    return-void

    .line 669
    :cond_5
    :goto_1
    return-void
.end method

.method public static onCommandRawReply(Ljava/lang/String;)V
    .locals 2

    .line 138
    if-eqz p0, :cond_0

    const-string v0, "-3|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 139
    const/4 p0, 0x1

    sput-boolean p0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCachedValue:Z

    .line 140
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/d4trainer/perf/PerfRuntime;->sOnlineCacheTimeMs:J

    .line 142
    :cond_0
    return-void
.end method

.method public static onSliderTouch(Lc/t;ILe/h;F)V
    .locals 9

    .line 339
    if-eqz p0, :cond_6

    if-eqz p2, :cond_6

    iget-boolean v0, p2, Le/h;->b:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 342
    :cond_0
    iget-object v0, p2, Le/h;->a:Le/d;

    .line 343
    if-eqz v0, :cond_5

    iget v1, v0, Le/d;->f:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 346
    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v1, 0x0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 347
    iget-wide v1, v0, Le/d;->l:D

    .line 348
    iget-wide v3, v0, Le/d;->m:D

    .line 349
    sub-double/2addr v3, v1

    float-to-double v5, p3

    mul-double/2addr v3, v5

    add-double/2addr v3, v1

    .line 350
    iget-wide v5, v0, Le/d;->n:D

    .line 351
    const-wide/16 v7, 0x0

    cmpl-double p3, v5, v7

    if-lez p3, :cond_2

    .line 352
    sub-double/2addr v3, v1

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-double v3, v3

    mul-double/2addr v3, v5

    add-double/2addr v3, v1

    .line 354
    :cond_2
    iget-wide v1, v0, Le/d;->s:D

    .line 355
    const/4 p3, 0x1

    invoke-virtual {v0, v3, v4, p3}, Le/d;->e(DZ)V

    .line 356
    iget-wide v3, v0, Le/d;->s:D

    sub-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    const-wide v3, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double p3, v1, v3

    if-gez p3, :cond_3

    .line 357
    return-void

    .line 359
    :cond_3
    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    .line 360
    if-eqz p0, :cond_4

    .line 361
    iget-object p3, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Le/d;->a:Ljava/lang/String;

    invoke-virtual {p3, v0}, Lf/a;->l(Ljava/lang/String;)V

    .line 362
    invoke-virtual {p0, p1, p2}, Lc/v;->y(ILe/h;)V

    .line 364
    :cond_4
    return-void

    .line 344
    :cond_5
    :goto_0
    return-void

    .line 340
    :cond_6
    :goto_1
    return-void
.end method

.method public static onToggleDragEnd()V
    .locals 1

    .line 406
    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sCachedToggleSafeArea:Ld/h;

    .line 407
    const/high16 v0, -0x80000000

    sput v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleX:I

    .line 408
    sput v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleY:I

    .line 409
    return-void
.end method

.method public static onToggleDragMove(Lcom/d4trainer/overlay/TrainerOverlayService;II)V
    .locals 6

    .line 412
    if-nez p0, :cond_0

    .line 413
    return-void

    .line 415
    :cond_0
    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->h(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/a;

    move-result-object v0

    .line 416
    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->g(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 417
    if-eqz v0, :cond_5

    if-nez v1, :cond_1

    goto :goto_0

    .line 420
    :cond_1
    sget-object v2, Lcom/d4trainer/perf/PerfRuntime;->sCachedToggleSafeArea:Ld/h;

    .line 421
    if-nez v2, :cond_2

    .line 422
    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->i(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager;

    move-result-object v2

    invoke-static {p0, v2}, La/i;->O(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object v2

    .line 423
    sput-object v2, Lcom/d4trainer/perf/PerfRuntime;->sCachedToggleSafeArea:Ld/h;

    .line 425
    :cond_2
    invoke-virtual {v0}, Ld/a;->b()I

    move-result v3

    iget v4, v0, Ld/a;->i:I

    invoke-static {p1, p2, v2, v3, v4}, La/i;->l(IILd/h;II)Ld/f;

    move-result-object p1

    .line 426
    iget p2, p1, Ld/f;->a:I

    .line 427
    iget p1, p1, Ld/f;->b:I

    .line 428
    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 429
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 430
    iput p2, v0, Ld/a;->r:I

    .line 431
    iput p1, v0, Ld/a;->s:I

    .line 433
    sget v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleX:I

    if-ne p2, v0, :cond_3

    sget v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleY:I

    if-ne p1, v0, :cond_3

    .line 434
    return-void

    .line 436
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 437
    sget-wide v2, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleLayoutMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4

    sget-wide v2, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleLayoutMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x10

    cmp-long v2, v2, v4

    if-gez v2, :cond_4

    .line 438
    return-void

    .line 440
    :cond_4
    sput p2, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleX:I

    .line 441
    sput p1, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleY:I

    .line 442
    sput-wide v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleLayoutMs:J

    .line 443
    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->l(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    .line 444
    return-void

    .line 418
    :cond_5
    :goto_0
    return-void
.end method

.method public static onToggleDragStart(Ld/a;)V
    .locals 2

    .line 399
    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/perf/PerfRuntime;->sCachedToggleSafeArea:Ld/h;

    .line 400
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleLayoutMs:J

    .line 401
    const/high16 p0, -0x80000000

    sput p0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleX:I

    .line 402
    sput p0, Lcom/d4trainer/perf/PerfRuntime;->sLastToggleY:I

    .line 403
    return-void
.end method

.method public static clearVehicleCache()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/perf/PerfRuntime;->sVehicleCategoryCache:[[Ljava/lang/String;

    return-void
.end method

.method public static onTrimMemory(I)V
    .locals 2

    .line 712
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->flushPendingPrefs(Z)V

    .line 713
    const/16 v1, 0xa

    if-lt p0, v1, :cond_0

    .line 714
    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/perf/PerfRuntime;->sVehicleCategoryCache:[[Ljava/lang/String;

    .line 715
    sput-object p0, Lcom/d4trainer/perf/PerfRuntime;->sCachedToggleSafeArea:Ld/h;

    .line 716
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sFmPaints:[Landroid/graphics/Paint;

    invoke-static {v1, p0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 717
    sput v0, Lcom/d4trainer/perf/PerfRuntime;->sFmNextSlot:I

    .line 719
    :cond_0
    return-void
.end method

.method public static recordRecentDebounced(Lf/a;Ljava/lang/String;)V
    .locals 5

    .line 237
    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 240
    :cond_0
    nop

    .line 241
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 243
    :try_start_0
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsSettings:Lf/a;

    if-ne v1, p0, :cond_2

    .line 244
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 245
    monitor-exit v0

    return-void

    .line 247
    :cond_1
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    goto :goto_0

    .line 249
    :cond_2
    const-string v1, "recents_csv"

    const-string v3, ""

    invoke-virtual {p0, v1, v3}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 250
    if-eqz v1, :cond_4

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 251
    :cond_3
    monitor-exit v0

    return-void

    .line 253
    :cond_4
    invoke-static {v1}, Lf/a;->k(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 254
    if-eqz v1, :cond_5

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v1, v3

    goto :goto_0

    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 256
    :goto_0
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 257
    invoke-virtual {v1, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 258
    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v2, 0xf

    if-le p1, v2, :cond_6

    .line 259
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    .line 261
    :cond_6
    sput-object p0, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsSettings:Lf/a;

    .line 262
    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingRecentsList:Ljava/util/ArrayList;

    .line 263
    nop

    .line 264
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    nop

    .line 266
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->mainHandler()Landroid/os/Handler;

    move-result-object p0

    .line 267
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sFlushRecentsRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 268
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sFlushRecentsRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 270
    return-void

    .line 264
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 238
    :cond_7
    :goto_2
    return-void
.end method

.method public static reuseGradientDrawable(Landroid/view/View;IFII)V
    .locals 2

    .line 647
    if-nez p0, :cond_0

    .line 648
    return-void

    .line 650
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 652
    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_1

    .line 653
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    .line 655
    :cond_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 656
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 658
    :goto_0
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 659
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 660
    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 661
    return-void
.end method

.method public static saveCachedFingerprint(La/d;)V
    .locals 4

    .line 528
    if-eqz p0, :cond_3

    iget-object v0, p0, La/d;->a:Landroid/content/Context;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, La/d;->b:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, La/d;->c:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, La/d;->d:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_1

    .line 531
    :cond_0
    iget-object v0, p0, La/d;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->buildApkFingerprintMeta(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 532
    if-nez v0, :cond_1

    .line 533
    return-void

    .line 536
    :cond_1
    :try_start_0
    iget-object v1, p0, La/d;->a:Landroid/content/Context;

    const-string v2, "d4t_perf_cache"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 537
    if-eqz v1, :cond_2

    .line 538
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fp_meta_v3"

    .line 539
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fp_match_v3"

    iget-boolean v2, p0, La/d;->c:Z

    .line 540
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fp_summary_v2"

    iget-object p0, p0, La/d;->d:Ljava/lang/String;

    .line 541
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 542
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 545
    :cond_2
    goto :goto_0

    .line 544
    :catchall_0
    move-exception p0

    .line 546
    :goto_0
    return-void

    .line 529
    :cond_3
    :goto_1
    return-void
.end method

.method public static saveThemeDebounced(Lf/a;Lg/a;)V
    .locals 2

    .line 209
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 212
    :cond_0
    invoke-virtual {p1}, Lg/a;->f()Lg/a;

    move-result-object p1

    .line 213
    invoke-virtual {p1}, Lg/a;->m()V

    .line 214
    iput-object p1, p0, Lf/a;->c:Lg/a;

    .line 216
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_2

    .line 217
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 218
    :try_start_0
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeSettings:Lf/a;

    if-ne v1, p0, :cond_1

    .line 219
    const/4 v1, 0x0

    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeSettings:Lf/a;

    .line 220
    sput-object v1, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeValue:Lg/a;

    .line 222
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 223
    iget-object p0, p0, Lf/a;->b:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "theme_json"

    invoke-virtual {p1}, Lg/a;->o()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 224
    return-void

    .line 222
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 227
    :cond_2
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->PREF_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_2
    sput-object p0, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeSettings:Lf/a;

    .line 229
    sput-object p1, Lcom/d4trainer/perf/PerfRuntime;->sPendingThemeValue:Lg/a;

    .line 230
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 231
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->mainHandler()Landroid/os/Handler;

    move-result-object p0

    .line 232
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sFlushThemeRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 233
    sget-object p1, Lcom/d4trainer/perf/PerfRuntime;->sFlushThemeRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0xfa

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 234
    return-void

    .line 230
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    .line 210
    :cond_3
    :goto_0
    return-void
.end method

.method public static setBackgroundThreadPriority()V
    .locals 1

    .line 706
    const/16 v0, 0xa

    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 708
    goto :goto_0

    .line 707
    :catchall_0
    move-exception v0

    .line 709
    :goto_0
    return-void
.end method

.method public static tryLoadCachedFingerprint(La/d;)Z
    .locals 5

    .line 501
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object v1, p0, La/d;->a:Landroid/content/Context;

    if-nez v1, :cond_0

    goto :goto_2

    .line 504
    :cond_0
    iget-object v1, p0, La/d;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/d4trainer/perf/PerfRuntime;->buildApkFingerprintMeta(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 505
    if-nez v1, :cond_1

    .line 506
    return v0

    .line 509
    :cond_1
    :try_start_0
    iget-object v2, p0, La/d;->a:Landroid/content/Context;

    const-string v3, "d4t_perf_cache"

    invoke-virtual {v2, v3, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 510
    if-eqz v2, :cond_5

    const-string v3, "fp_meta_v3"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 513
    :cond_2
    const-string v1, "fp_summary_v2"

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 514
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    .line 517
    :cond_3
    const-string v3, "fp_match_v3"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_fp_match

    return v0

    :cond_fp_match
    iput-boolean v2, p0, La/d;->c:Z

    .line 518
    iput-object v1, p0, La/d;->d:Ljava/lang/String;

    .line 519
    const/4 v2, 0x1

    iput-boolean v2, p0, La/d;->b:Z

    .line 520
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Game fingerprint (cached): "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 521
    return v2

    .line 515
    :cond_4
    :goto_0
    return v0

    .line 511
    :cond_5
    :goto_1
    return v0

    .line 522
    :catchall_0
    move-exception p0

    .line 523
    return v0

    .line 502
    :cond_6
    :goto_2
    return v0
.end method

.method public static waitForRamHudEnabled(Ljava/nio/MappedByteBuffer;)V
    .locals 2

    .line 451
    sget-object v0, Lcom/d4trainer/perf/PerfRuntime;->RAM_MONITOR_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 452
    :goto_0
    :try_start_0
    sget-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    const/16 v1, 0x20

    invoke-virtual {p0, v1}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 454
    :try_start_1
    sget-object v1, Lcom/d4trainer/perf/PerfRuntime;->RAM_MONITOR_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 457
    goto :goto_0

    .line 455
    :catch_0
    move-exception p0

    .line 456
    :try_start_2
    monitor-exit v0

    return-void

    .line 459
    :cond_0
    monitor-exit v0

    .line 460
    return-void

    .line 459
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
