.class public final Lcom/d4trainer/plus/DisplayLaunchHelper;
.super Ljava/lang/Object;
.source "DisplayLaunchHelper.java"


# static fields
.field public static final CUSTOM_MIN_H:I = 0xb4

.field public static final CUSTOM_MIN_W:I = 0x140

.field private static final PAT_HEIGHT:Ljava/util/regex/Pattern;

.field private static final PAT_WIDTH:Ljava/util/regex/Pattern;

.field private static final PREF_CUSTOM_RES_ENABLED:Ljava/lang/String; = "custom_res_enabled"

.field private static final PREF_CUSTOM_RES_HEIGHT:Ljava/lang/String; = "custom_res_height"

.field private static final PREF_CUSTOM_RES_WIDTH:Ljava/lang/String; = "custom_res_width"

.field public static final SURFACE_MAX_H:I = 0x1000

.field public static final SURFACE_MAX_W:I = 0x1000

.field public static final SURFACE_MIN_H:I = 0xb4

.field public static final SURFACE_MIN_W:I = 0x140

.field private static final TAG:Ljava/lang/String; = "D4Display"

.field private static volatile sLastLoggedH:I

.field private static volatile sLastLoggedW:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "(?i)(?:^|\\s)-width=(\\d+)(?=$|\\s)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/DisplayLaunchHelper;->PAT_WIDTH:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(?:^|\\s)-height=(\\d+)(?=$|\\s)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/DisplayLaunchHelper;->PAT_HEIGHT:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/DisplayLaunchHelper;->sLastLoggedW:I

    sput v0, Lcom/d4trainer/plus/DisplayLaunchHelper;->sLastLoggedH:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachDoneAction(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance v0, Lcom/d4trainer/plus/DisplayLaunchHelper$1;

    invoke-direct {v0, p1}, Lcom/d4trainer/plus/DisplayLaunchHelper$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method public static getResolutionConflictWarning(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/io/File;)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/DisplayLaunchHelper;->isCustomRatioActive(Landroid/content/Context;Landroid/content/SharedPreferences;)Z

    move-result p1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->resolveCommandLineFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p2

    :goto_0
    nop

    const/4 p0, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2, p0}, Lcom/d4trainer/plus/CustomGraphicsHelper;->combineUserCommandLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/d4trainer/plus/DisplayLaunchHelper;->hasResolutionOverrideInCli(Ljava/lang/String;)Z

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-nez p1, :cond_2

    if-nez p2, :cond_2

    return-object p0

    :cond_2
    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    const-string p0, "Custom Ratio is active & commandline.txt sets -width/-height \u2014 both override Custom Resolution."

    const-string p1, "Custom Ratio aktif & commandline.txt berisi -width/-height \u2014 menimpa Custom Resolution."

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    if-eqz p1, :cond_4

    const-string p0, "Custom Ratio is active \u2014 it will adjust/override Custom Resolution."

    const-string p1, "Custom Ratio aktif \u2014 akan menyesuaikan/menimpa Custom Resolution."

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const-string p0, "commandline.txt contains -width/-height \u2014 it overrides Custom Resolution."

    const-string p1, "commandline.txt berisi -width/-height \u2014 menimpa Custom Resolution."

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hasLiveGameProcess(Landroid/app/ActivityManager;Ljava/lang/String;I)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v2, :cond_1

    iget-object v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    iget v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {v3, p1, v2, p2}, Lcom/d4trainer/plus/DisplayLaunchHelper;->isOwnGameProcess(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_2
    nop

    return v0
.end method

.method public static hasResolutionOverrideInCli(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "-width"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "-height"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static isCustomRatioActive(Landroid/content/Context;Landroid/content/SharedPreferences;)Z
    .locals 8

    const/high16 v0, 0x40900000    # 4.5f

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/high16 v3, 0x3f000000    # 0.5f

    if-eqz p1, :cond_1

    :try_start_0
    const-string v4, "custom_ratio_enabled"

    invoke-interface {p1, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "custom_ratio_w"

    const/high16 v5, 0x41800000    # 16.0f

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    const-string v5, "custom_ratio_h"

    const/high16 v6, 0x41100000    # 9.0f

    invoke-interface {p1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    cmpl-float v7, v4, v6

    if-lez v7, :cond_0

    cmpl-float v6, v5, v6

    if-lez v6, :cond_0

    div-float/2addr v4, v5

    cmpl-float v5, v4, v3

    if-ltz v5, :cond_0

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_0

    return v2

    :catchall_0
    move-exception v4

    :cond_0
    nop

    :cond_1
    if-eqz p0, :cond_4

    :try_start_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/CustomRatio;->readRatioFile(Landroid/content/Context;)F

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    cmpl-float v5, v4, v3

    if-ltz v5, :cond_2

    cmpg-float v0, v4, v0

    if-gtz v0, :cond_2

    return v2

    :catchall_1
    move-exception v0

    :cond_2
    nop

    if-nez p1, :cond_4

    :try_start_2
    invoke-static {p0}, Lcom/thegwchr/fuzzy/CustomRatio;->load(Landroid/content/Context;)Lcom/thegwchr/fuzzy/CustomRatio;

    move-result-object p0

    if-eqz p0, :cond_3

    iget-boolean p1, p0, Lcom/thegwchr/fuzzy/CustomRatio;->enabled:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/CustomRatio;->aspectValue()F

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    cmpl-float p0, p0, v3

    if-ltz p0, :cond_3

    return v2

    :catchall_2
    move-exception p0

    :cond_3
    nop

    :cond_4
    return v1
.end method

.method static isOwnGameProcess(Ljava/lang/String;Ljava/lang/String;II)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-lez p2, :cond_3

    if-ne p2, p3, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, ":game"

    invoke-virtual {p0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    return v0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method public static killStaleGameProcess(Landroid/content/Context;)V
    .locals 10

    const-string v0, "D4Display"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    nop

    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    move v5, v4

    move v6, v5

    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_4

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v7, :cond_2

    iget-object v8, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    iget v9, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {v8, p0, v9, v2}, Lcom/d4trainer/plus/DisplayLaunchHelper;->isOwnGameProcess(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v8

    if-eqz v8, :cond_2

    iget v6, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {v6}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    nop

    :try_start_1
    iget v6, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    iget-object v7, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Killed stale :game process pid="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " ("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v6

    :goto_1
    nop

    const/4 v6, 0x1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    move v6, v4

    :cond_4
    if-nez v6, :cond_5

    return-void

    :cond_5
    nop

    :goto_2
    const/16 v3, 0xc

    if-ge v4, v3, :cond_7

    :try_start_2
    invoke-static {v1, p0, v2}, Lcom/d4trainer/plus/DisplayLaunchHelper;->hasLiveGameProcess(Landroid/app/ActivityManager;Ljava/lang/String;I)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    const-wide/16 v5, 0xa

    :try_start_3
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    nop

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :catch_0
    move-exception p0

    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    nop

    :cond_7
    :goto_3
    goto :goto_5

    :catchall_1
    move-exception p0

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "killStaleGameProcess error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception p0

    :goto_4
    nop

    :goto_5
    return-void
.end method

.method public static onSurfaceCreated(Landroid/app/Activity;Landroid/view/SurfaceHolder;)V
    .locals 7

    const-string v0, "D4Display"

    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_5

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatio;->isFramedActive()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->resolveRequestedSurfaceSize(Landroid/app/Activity;)[I

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v4, 0x1

    aget v1, v1, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    nop

    :try_start_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/CustomRatio;->getPhysicalLandscapeSize(Landroid/content/Context;)[I

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_4

    :try_start_2
    array-length v5, p0

    const/4 v6, 0x2

    if-lt v5, v6, :cond_4

    aget v5, p0, v2

    const/16 v6, 0x140

    if-lt v5, v6, :cond_4

    aget v5, p0, v4

    const/16 v6, 0xb4

    if-lt v5, v6, :cond_4

    aget v5, p0, v2

    if-ne v3, v5, :cond_3

    aget v5, p0, v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-ne v1, v5, :cond_3

    return-void

    :cond_3
    :try_start_3
    aget v2, p0, v2

    aget p0, p0, v4

    const/4 v4, 0x0

    invoke-static {v4, v4, v2, p0}, Lcom/d4trainer/plus/D4ExtBridge;->setTouchViewport(FFII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    nop

    :cond_4
    :try_start_4
    invoke-interface {p1, v3, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    sget p0, Lcom/d4trainer/plus/DisplayLaunchHelper;->sLastLoggedW:I

    if-ne p0, v3, :cond_5

    sget p0, Lcom/d4trainer/plus/DisplayLaunchHelper;->sLastLoggedH:I

    if-eq p0, v1, :cond_6

    :cond_5
    sput v3, Lcom/d4trainer/plus/DisplayLaunchHelper;->sLastLoggedW:I

    sput v1, Lcom/d4trainer/plus/DisplayLaunchHelper;->sLastLoggedH:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "SurfaceHolder.setFixedSize("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :goto_2
    nop

    :cond_6
    goto :goto_4

    :catchall_3
    move-exception p0

    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSurfaceCreated skipped: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p0

    :goto_3
    nop

    :goto_4
    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method private static parseLastIntFlag(Ljava/util/regex/Pattern;Ljava/lang/String;)I
    .locals 1

    nop

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const/4 p1, -0x1

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_0

    move p1, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_0
    :goto_1
    goto :goto_0

    :cond_1
    return p1
.end method

.method public static parseResolutionArgs(Ljava/lang/String;)[I
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v1, Lcom/d4trainer/plus/DisplayLaunchHelper;->PAT_WIDTH:Ljava/util/regex/Pattern;

    invoke-static {v1, p0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->parseLastIntFlag(Ljava/util/regex/Pattern;Ljava/lang/String;)I

    move-result v1

    sget-object v2, Lcom/d4trainer/plus/DisplayLaunchHelper;->PAT_HEIGHT:Ljava/util/regex/Pattern;

    invoke-static {v2, p0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->parseLastIntFlag(Ljava/util/regex/Pattern;Ljava/lang/String;)I

    move-result p0

    const/16 v2, 0x140

    if-lt v1, v2, :cond_2

    const/16 v2, 0xb4

    if-lt p0, v2, :cond_2

    const/16 v2, 0x1000

    if-gt v1, v2, :cond_2

    if-le p0, v2, :cond_1

    goto :goto_0

    :cond_1
    and-int/lit8 v0, v1, -0x2

    and-int/lit8 p0, p0, -0x2

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    return-object v0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private static readEnv(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    invoke-static {p0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    return-object v0

    :catchall_0
    move-exception v0

    :cond_0
    nop

    :try_start_1
    invoke-static {p0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v0, :cond_1

    return-object p0

    :catchall_1
    move-exception p0

    :cond_1
    nop

    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveCommandLineFile(Landroid/content/Context;)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "commandLineFile"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/io/File;

    if-eqz v3, :cond_1

    check-cast v2, Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v2

    :cond_1
    nop

    :try_start_1
    const-string v2, "com.thegwchr.fuzzy.GameFolders"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "user"

    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/io/File;

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    check-cast p0, Ljava/io/File;

    const-string v2, "commandline.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v1

    :catchall_1
    move-exception p0

    :cond_2
    nop

    return-object v0
.end method

.method public static resolveCustomResolutionSafe(Landroid/content/Context;Landroid/content/SharedPreferences;II)[I
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const-string v4, "x"

    const/4 v5, 0x0

    if-nez v0, :cond_0

    return-object v5

    :cond_0
    :try_start_0
    const-string v6, "custom_res_enabled"

    const/4 v7, 0x0

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v8, "custom_res_width"

    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    const-string v9, "custom_res_height"

    invoke-interface {v0, v9, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    nop

    if-eqz v6, :cond_c

    if-lez v8, :cond_c

    if-gtz v0, :cond_1

    goto/16 :goto_9

    :cond_1
    const/16 v5, 0x140

    const/16 v6, 0x1000

    if-lez v2, :cond_2

    and-int/lit8 v7, v2, -0x2

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_0

    :cond_2
    move v7, v6

    :goto_0
    const/16 v9, 0xb4

    if-lez v3, :cond_3

    and-int/lit8 v10, v3, -0x2

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_1

    :cond_3
    nop

    :goto_1
    nop

    nop

    if-gt v8, v7, :cond_5

    if-le v0, v6, :cond_4

    goto :goto_2

    :cond_4
    and-int/lit8 v10, v8, -0x2

    and-int/lit8 v11, v0, -0x2

    move/from16 v16, v6

    goto :goto_3

    :cond_5
    :goto_2
    int-to-double v10, v7

    int-to-double v12, v8

    div-double/2addr v10, v12

    int-to-double v14, v6

    move/from16 v16, v6

    int-to-double v5, v0

    div-double/2addr v14, v5

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    mul-double/2addr v12, v10

    invoke-static {v12, v13}, Lcom/d4trainer/plus/DisplayLaunchHelper;->roundToEven(D)I

    move-result v12

    mul-double/2addr v5, v10

    invoke-static {v5, v6}, Lcom/d4trainer/plus/DisplayLaunchHelper;->roundToEven(D)I

    move-result v11

    move v10, v12

    :goto_3
    const/16 v5, 0x140

    if-ge v10, v5, :cond_6

    goto :goto_4

    :cond_6
    move v5, v10

    :goto_4
    if-ge v11, v9, :cond_7

    goto :goto_5

    :cond_7
    move v9, v11

    :goto_5
    if-le v5, v7, :cond_8

    goto :goto_6

    :cond_8
    move v7, v5

    :goto_6
    move/from16 v6, v16

    if-le v9, v6, :cond_9

    goto :goto_7

    :cond_9
    move v6, v9

    :goto_7
    and-int/lit8 v5, v7, -0x2

    and-int/lit8 v6, v6, -0x2

    if-ne v5, v8, :cond_a

    if-eq v6, v0, :cond_b

    :cond_a
    :try_start_1
    const-string v7, "D4Display"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Custom resolution adjusted "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " -> "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " (display "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception v0

    :goto_8
    nop

    if-eqz v1, :cond_b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Custom Resolution adjusted to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u00d7"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Custom Resolution disesuaikan ke "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->showShortToast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_b
    filled-new-array {v5, v6}, [I

    move-result-object v0

    return-object v0

    :cond_c
    :goto_9
    return-object v5

    :catchall_1
    move-exception v0

    return-object v5
.end method

.method public static resolveRequestedSurfaceSize(Landroid/app/Activity;)[I
    .locals 5

    const-string v0, "GTAV_EXTRA_ARGS"

    invoke-static {v0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->readEnv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    nop

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "args"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v2

    :cond_1
    move-object v2, v1

    :goto_1
    nop

    const-string v3, "GTAV_USER_DIR"

    invoke-static {v3}, Lcom/d4trainer/plus/DisplayLaunchHelper;->readEnv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v1, Ljava/io/File;

    const-string p0, "commandline.txt"

    invoke-direct {v1, v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    if-eqz p0, :cond_3

    invoke-static {p0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->resolveCommandLineFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/DisplayLaunchHelper;->resolveRequestedSurfaceSize(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)[I

    move-result-object p0

    return-object p0
.end method

.method public static resolveRequestedSurfaceSize(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)[I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/DisplayLaunchHelper;->parseResolutionArgs(Ljava/lang/String;)[I

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/DisplayLaunchHelper;->parseResolutionArgs(Ljava/lang/String;)[I

    move-result-object p0

    if-eqz p0, :cond_1

    return-object p0

    :cond_1
    const/4 p0, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_2

    :try_start_0
    invoke-static {p2, p0}, Lcom/d4trainer/plus/CustomGraphicsHelper;->combineUserCommandLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/d4trainer/plus/DisplayLaunchHelper;->parseResolutionArgs(Ljava/lang/String;)[I

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p1

    :cond_2
    return-object p0
.end method

.method private static roundToEven(D)I
    .locals 4

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    const-wide/16 v2, 0x0

    cmpg-double v0, p0, v2

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide v2, 0x412e848000000000L    # 1000000.0

    cmpl-double v0, p0, v2

    if-ltz v0, :cond_1

    const p0, 0xf4240

    return p0

    :cond_1
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    shl-int/lit8 p0, p0, 0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method private static showShortToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/d4trainer/plus/DisplayLaunchHelper$2;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/DisplayLaunchHelper$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void

    :cond_3
    :goto_1
    return-void
.end method
