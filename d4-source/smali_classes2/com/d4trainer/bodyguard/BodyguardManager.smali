.class public final Lcom/d4trainer/bodyguard/BodyguardManager;
.super Ljava/lang/Object;
.source "BodyguardManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;
    }
.end annotation


# static fields
.field public static final APPLY_ALL:I = 0x3f

.field public static final APPLY_APPEARANCE:I = 0x10

.field public static final APPLY_COMBAT_REL:I = 0x4

.field public static final APPLY_FORMATION:I = 0x8

.field public static final APPLY_OUTFIT:I = 0x20

.field public static final APPLY_PHYSICAL:I = 0x2

.field public static final APPLY_WEAPON:I = 0x1

.field private static final CMD_CONFIG:Le/d;

.field private static final CMD_DISMISS_ALL:Le/d;

.field private static final CMD_DISMISS_ONE:Le/d;

.field private static final CMD_QUICK:Le/d;

.field private static final CMD_SLOT_CFG:Le/d;

.field private static final CMD_SLOT_GET:Le/d;

.field private static final CMD_SLOT_HEAL:Le/d;

.field private static final CMD_SLOT_REVERT:Le/d;

.field private static final CMD_SPAWN:Le/d;

.field private static final CMD_STATUS:Le/d;

.field private static final POLL_FAST_MS:J = 0x12cL

.field private static final POLL_VISIBLE_MS:J = 0x3e8L

.field public static final QCMD_ATTACK_TARGET:I = 0x3

.field public static final QCMD_CEASE_FIRE:I = 0x4

.field public static final QCMD_FOLLOW:I = 0x1

.field public static final QCMD_HEAL_ALL:I = 0x6

.field public static final QCMD_HOLD:I = 0x2

.field public static final QCMD_REARM_ALL:I = 0x7

.field public static final QCMD_REVIVE_DEAD:I = 0x8

.field public static final QCMD_TELEPORT_ALL:I = 0x5

.field private static volatile instance:Lcom/d4trainer/bodyguard/BodyguardManager;


# instance fields
.field private aliveCount:I

.field private final bridge:La/d;

.field private final config:Lcom/d4trainer/bodyguard/BodyguardConfig;

.field private deadCount:I

.field private final entries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/bodyguard/BodyguardEntry;",
            ">;"
        }
    .end annotation
.end field

.field private everSpawnedInSession:Z

.field private gameConnected:Z

.field private initialConfigSynced:Z

.field private lastNativeError:Ljava/lang/String;

.field private listener:Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;

.field private final mainHandler:Landroid/os/Handler;

.field private maxBodyguards:I

.field private missingCount:I

.field private orderMode:I

.field private panelVisible:Z

.field private pendingCount:I

.field private final pollTask:Ljava/lang/Runnable;

.field private pollingScheduled:Z

.field private final profileStore:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

.field private final settings:Lf/a;


# direct methods
.method static bridge synthetic -$$Nest$fputpollingScheduled(Lcom/d4trainer/bodyguard/BodyguardManager;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollingScheduled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleNextPollIfNeeded(Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleNextPollIfNeeded()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 53
    const-string v0, "pl_bg_spawn"

    const-string v1, "Spawn Bodyguard"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SPAWN:Le/d;

    .line 54
    const-string v0, "pl_bg_config"

    const-string v1, "Bodyguard Config"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_CONFIG:Le/d;

    .line 55
    const-string v0, "pl_bg_slot_cfg"

    const-string v1, "Bodyguard Slot Override"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_CFG:Le/d;

    .line 56
    const-string v0, "pl_bg_slot_get"

    const-string v1, "Bodyguard Slot Inspect"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_GET:Le/d;

    .line 57
    const-string v0, "pl_bg_slot_revert"

    const-string v1, "Bodyguard Slot Revert"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_REVERT:Le/d;

    .line 58
    const-string v0, "pl_bg_slot_heal"

    const-string v1, "Bodyguard Slot Heal"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_HEAL:Le/d;

    .line 59
    const-string v0, "pl_bg_cmd"

    const-string v1, "Bodyguard Quick Command"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_QUICK:Le/d;

    .line 60
    const-string v0, "pl_bg_dismiss_one"

    const-string v1, "Dismiss Bodyguard"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_DISMISS_ONE:Le/d;

    .line 61
    const-string v0, "pl_bg_dismiss_all"

    const-string v1, "Dismiss All Bodyguards"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_DISMISS_ALL:Le/d;

    .line 62
    const-string v0, "pl_bg_status"

    const-string v1, "Bodyguard Status"

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_STATUS:Le/d;

    return-void
.end method

.method private constructor <init>(Lf/a;La/d;)V
    .locals 2

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->mainHandler:Landroid/os/Handler;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    .line 74
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->deadCount:I

    .line 75
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->missingCount:I

    .line 76
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    .line 77
    const/4 v1, 0x7

    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->maxBodyguards:I

    .line 78
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->orderMode:I

    .line 79
    const-string v1, ""

    iput-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->lastNativeError:Ljava/lang/String;

    .line 80
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    .line 81
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    .line 82
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    .line 84
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->panelVisible:Z

    .line 85
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollingScheduled:Z

    .line 88
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardManager$1;

    invoke-direct {v0, p0}, Lcom/d4trainer/bodyguard/BodyguardManager$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;)V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollTask:Ljava/lang/Runnable;

    .line 107
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->settings:Lf/a;

    .line 108
    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    .line 109
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->load(Lf/a;)Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object p2

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 110
    new-instance p2, Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    invoke-direct {p2, p1}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;-><init>(Lf/a;)V

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->profileStore:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    .line 111
    return-void
.end method

.method private clearLocalState()V
    .locals 1

    .line 396
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 397
    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    .line 398
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->deadCount:I

    .line 399
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->missingCount:I

    .line 400
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    .line 401
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->orderMode:I

    .line 402
    const-string v0, ""

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->lastNativeError:Ljava/lang/String;

    .line 403
    return-void
.end method

.method public static declared-synchronized getInstance(Lc/v;)Lcom/d4trainer/bodyguard/BodyguardManager;
    .locals 3

    const-class v0, Lcom/d4trainer/bodyguard/BodyguardManager;

    monitor-enter v0

    .line 114
    if-nez p0, :cond_0

    .line 115
    :try_start_0
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 117
    :cond_0
    :try_start_1
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    iget-object v2, p0, Lc/v;->d:La/d;

    if-ne v1, v2, :cond_1

    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardManager;->settings:Lf/a;

    iget-object v2, p0, Lc/v;->c:Lf/a;

    if-eq v1, v2, :cond_3

    .line 118
    :cond_1
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;

    if-eqz v1, :cond_2

    .line 119
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->stopPolling()V

    .line 121
    :cond_2
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v2, p0, Lc/v;->c:Lf/a;

    iget-object p0, p0, Lc/v;->d:La/d;

    invoke-direct {v1, v2, p0}, Lcom/d4trainer/bodyguard/BodyguardManager;-><init>(Lf/a;La/d;)V

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;

    .line 123
    :cond_3
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 113
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private isBinderAlive()Z
    .locals 2

    .line 390
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 391
    :cond_0
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    iget-object v0, v0, La/d;->f:Landroid/os/IBinder;

    .line 392
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static makeCmd(Ljava/lang/String;Ljava/lang/String;)Le/d;
    .locals 3

    .line 98
    new-instance v0, Le/b;

    const-string v1, "player_bodyguard"

    const/4 v2, 0x3

    invoke-direct {v0, p0, v1, p1, v2}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 99
    sget-object p0, Le/j;->b:Le/j;

    invoke-virtual {v0, p0}, Le/b;->a(Le/j;)V

    .line 100
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Main > Player Options > Bodyguard > "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Le/b;->e:Ljava/lang/String;

    .line 101
    iput-object p1, v0, Le/b;->h:Ljava/lang/String;

    .line 102
    const-string p0, "bodyguard"

    iput-object p0, v0, Le/b;->i:Ljava/lang/String;

    .line 103
    new-instance p0, Le/d;

    invoke-direct {p0, v0}, Le/d;-><init>(Le/b;)V

    return-object p0
.end method

.method private notifyListener()V
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->listener:Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;

    .line 492
    if-eqz v0, :cond_0

    .line 493
    invoke-interface {v0, p0}, Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;->onBodyguardStatusUpdated(Lcom/d4trainer/bodyguard/BodyguardManager;)V

    .line 495
    :cond_0
    return-void
.end method

.method private static parseHexSafe(Ljava/lang/String;I)I
    .locals 1

    .line 467
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 468
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    long-to-int p0, p0

    return p0

    :catch_0
    move-exception p0

    return p1

    .line 467
    :cond_1
    :goto_0
    return p1
.end method

.method private static parseIntSafe(Ljava/lang/String;I)I
    .locals 1

    .line 462
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 463
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return p1

    .line 462
    :cond_1
    :goto_0
    return p1
.end method

.method private parseStatusPayload(Ljava/lang/String;)V
    .locals 24

    .line 406
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 407
    const/4 v2, 0x0

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_6

    .line 414
    :cond_0
    const/16 v3, 0x7c

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 415
    if-ltz v3, :cond_1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_1
    move-object v4, v1

    .line 416
    :goto_0
    const-string v5, ""

    const/4 v6, 0x1

    if-ltz v3, :cond_2

    add-int/2addr v3, v6

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v5

    .line 418
    :goto_1
    const-string v3, ","

    const/4 v7, 0x7

    invoke-virtual {v4, v3, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 419
    array-length v4, v3

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x6

    if-lt v4, v12, :cond_5

    .line 420
    aget-object v4, v3, v2

    invoke-static {v4, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    .line 421
    aget-object v4, v3, v6

    invoke-static {v4, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->deadCount:I

    .line 422
    aget-object v4, v3, v11

    invoke-static {v4, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->missingCount:I

    .line 423
    aget-object v4, v3, v10

    invoke-static {v4, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    .line 424
    aget-object v4, v3, v9

    invoke-static {v4, v7}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    .line 425
    if-lez v4, :cond_3

    goto :goto_2

    :cond_3
    move v4, v7

    :goto_2
    iput v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->maxBodyguards:I

    .line 426
    aget-object v4, v3, v8

    invoke-static {v4, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->orderMode:I

    .line 427
    array-length v4, v3

    if-lt v4, v7, :cond_4

    aget-object v3, v3, v12

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    :cond_4
    iput-object v5, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->lastNativeError:Ljava/lang/String;

    .line 430
    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    .line 431
    const-string v3, ";"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 432
    move v3, v2

    :goto_3
    array-length v4, v1

    if-ge v3, v4, :cond_a

    .line 433
    aget-object v4, v1, v3

    .line 434
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_5

    .line 435
    :cond_6
    const-string v5, ":"

    const/16 v13, 0xa

    invoke-virtual {v4, v5, v13}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 436
    array-length v5, v4

    if-lt v5, v13, :cond_7

    .line 437
    aget-object v5, v4, v2

    invoke-static {v5, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v14

    .line 438
    aget-object v5, v4, v6

    invoke-static {v5, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v15

    .line 439
    aget-object v5, v4, v11

    invoke-static {v5}, Lcom/d4trainer/bodyguard/BodyguardEntry;->parseState(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    move-result-object v23

    .line 440
    aget-object v16, v4, v10

    .line 441
    aget-object v17, v4, v9

    .line 442
    aget-object v5, v4, v8

    invoke-static {v5, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v18

    .line 443
    aget-object v5, v4, v12

    const/16 v13, 0xfa

    invoke-static {v5, v13}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v19

    .line 444
    aget-object v5, v4, v7

    invoke-static {v5, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v20

    .line 445
    const/16 v5, 0x8

    aget-object v5, v4, v5

    invoke-static {v5, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseHexSafe(Ljava/lang/String;I)I

    move-result v21

    .line 446
    const/16 v5, 0x9

    aget-object v22, v4, v5

    .line 447
    if-lez v14, :cond_8

    .line 448
    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    new-instance v13, Lcom/d4trainer/bodyguard/BodyguardEntry;

    invoke-direct/range {v13 .. v23}, Lcom/d4trainer/bodyguard/BodyguardEntry;-><init>(IILjava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Lcom/d4trainer/bodyguard/BodyguardEntry$State;)V

    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 450
    :cond_7
    array-length v5, v4

    if-lt v5, v9, :cond_8

    .line 451
    aget-object v5, v4, v2

    invoke-static {v5, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v5

    .line 452
    aget-object v13, v4, v6

    invoke-static {v13, v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseIntSafe(Ljava/lang/String;I)I

    move-result v13

    .line 453
    if-lez v5, :cond_9

    .line 454
    iget-object v14, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    new-instance v15, Lcom/d4trainer/bodyguard/BodyguardEntry;

    aget-object v6, v4, v10

    aget-object v4, v4, v11

    invoke-static {v4}, Lcom/d4trainer/bodyguard/BodyguardEntry;->parseState(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    move-result-object v4

    invoke-direct {v15, v5, v13, v6, v4}, Lcom/d4trainer/bodyguard/BodyguardEntry;-><init>(IILjava/lang/String;Lcom/d4trainer/bodyguard/BodyguardEntry$State;)V

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 450
    :cond_8
    :goto_4
    nop

    .line 432
    :cond_9
    :goto_5
    add-int/lit8 v3, v3, 0x1

    const/4 v6, 0x1

    goto/16 :goto_3

    .line 459
    :cond_a
    return-void

    .line 408
    :cond_b
    :goto_6
    iput v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    .line 409
    iput v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->deadCount:I

    .line 410
    iput v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->missingCount:I

    .line 411
    iput v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    .line 412
    return-void
.end method

.method public static declared-synchronized peekInstance()Lcom/d4trainer/bodyguard/BodyguardManager;
    .locals 2

    const-class v0, Lcom/d4trainer/bodyguard/BodyguardManager;

    monitor-enter v0

    .line 127
    :try_start_0
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardManager;->instance:Lcom/d4trainer/bodyguard/BodyguardManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 127
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private scheduleFastFollowUps()V
    .locals 4

    .line 472
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->stopPolling()V

    .line 473
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollingScheduled:Z

    .line 474
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 475
    return-void
.end method

.method private scheduleNextPollIfNeeded()V
    .locals 4

    .line 478
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollingScheduled:Z

    if-eqz v0, :cond_0

    return-void

    .line 479
    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->panelVisible:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    if-gtz v0, :cond_1

    return-void

    .line 480
    :cond_1
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    if-lez v0, :cond_2

    const-wide/16 v0, 0x12c

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x3e8

    .line 481
    :goto_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollingScheduled:Z

    .line 482
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 483
    return-void
.end method

.method private stopPolling()V
    .locals 2

    .line 486
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollingScheduled:Z

    .line 487
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 488
    return-void
.end method


# virtual methods
.method public applyGlobalConfig(I)La/c;
    .locals 9

    .line 174
    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->saveConfig()V

    .line 175
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 179
    :cond_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_CONFIG:Le/d;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->toNativeKvString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 180
    if-eqz p1, :cond_1

    iget-boolean v0, p1, La/c;->a:Z

    if-eqz v0, :cond_1

    .line 181
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    .line 182
    invoke-virtual {p0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 184
    :cond_1
    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, La/c;

    const/4 v0, -0x5

    const-string v1, "No reply from game"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    :goto_0
    return-object p1

    .line 176
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 177
    new-instance p1, La/c;

    const-string v0, "Saved (applies when Story mode runs)"

    invoke-direct {p1, v1, v0}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1
.end method

.method public applySlotOverride(ILjava/lang/String;)La/c;
    .locals 8

    .line 292
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-nez v0, :cond_0

    .line 293
    new-instance p1, La/c;

    const/4 p2, -0x1

    const-string v0, "Game bridge unavailable"

    invoke-direct {p1, p2, v0}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1

    .line 295
    :cond_0
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_CFG:Le/d;

    if-eqz p2, :cond_1

    move-object v6, p2

    goto :goto_0

    :cond_1
    const-string v0, ""

    move-object v6, v0

    :goto_0
    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, p1

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 296
    if-eqz p2, :cond_2

    const-string v0, "model="

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 297
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleFastFollowUps()V

    goto :goto_1

    .line 299
    :cond_2
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 301
    :goto_1
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    new-instance p1, La/c;

    const/4 p2, -0x5

    const-string v0, "No reply from game"

    invoke-direct {p1, p2, v0}, La/c;-><init>(ILjava/lang/String;)V

    :goto_2
    return-object p1
.end method

.method public checkStatus(Z)V
    .locals 18

    .line 336
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 346
    :cond_0
    iget-boolean v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    if-nez v1, :cond_1

    .line 347
    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_CONFIG:Le/d;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->toNativeKvString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    .line 348
    iput-boolean v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    .line 350
    :cond_1
    iget-object v11, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v12, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_STATUS:Le/d;

    const-string v16, ""

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    move/from16 v14, p1

    invoke-virtual/range {v11 .. v17}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    .line 351
    if-eqz v1, :cond_3

    iget-boolean v4, v1, La/c;->a:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 359
    :cond_2
    iput-boolean v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    .line 360
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->parseStatusPayload(Ljava/lang/String;)V

    .line 361
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 362
    return-void

    .line 352
    :cond_3
    :goto_0
    iput-boolean v3, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    .line 353
    if-eqz v1, :cond_4

    iget-object v2, v1, La/c;->b:Ljava/lang/String;

    if-eqz v2, :cond_4

    .line 354
    iget-object v1, v1, La/c;->b:Ljava/lang/String;

    iput-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->lastNativeError:Ljava/lang/String;

    .line 356
    :cond_4
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 357
    return-void

    .line 337
    :cond_5
    :goto_1
    iget-boolean v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    if-nez v1, :cond_7

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    iget v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    if-nez v1, :cond_7

    iget v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    move v2, v3

    .line 338
    :cond_7
    :goto_2
    iput-boolean v3, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    .line 339
    iput-boolean v3, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    .line 340
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->clearLocalState()V

    .line 341
    if-eqz v2, :cond_8

    .line 342
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 344
    :cond_8
    return-void
.end method

.method public dismiss(I)La/c;
    .locals 9

    .line 225
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-nez v0, :cond_0

    .line 226
    new-instance p1, La/c;

    const/4 v0, -0x1

    const-string v1, "Game bridge unavailable"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1

    .line 228
    :cond_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_DISMISS_ONE:Le/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 229
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 230
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleNextPollIfNeeded()V

    .line 231
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, La/c;

    const/4 v0, -0x5

    const-string v1, "No reply from game"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method public dismissAll()La/c;
    .locals 10

    .line 235
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 236
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    .line 237
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->clearLocalState()V

    .line 238
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 239
    new-instance v0, La/c;

    const/4 v1, -0x1

    const-string v2, "Game bridge unavailable"

    invoke-direct {v0, v1, v2}, La/c;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 241
    :cond_0
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_DISMISS_ALL:Le/d;

    const-string v8, ""

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v9}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v0

    .line 242
    if-eqz v0, :cond_1

    iget-boolean v2, v0, La/c;->a:Z

    if-eqz v2, :cond_1

    .line 243
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    .line 244
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->clearLocalState()V

    .line 245
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->stopPolling()V

    .line 246
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    goto :goto_0

    .line 248
    :cond_1
    invoke-virtual {p0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 250
    :goto_0
    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, La/c;

    const/4 v1, -0x5

    const-string v2, "No reply from game"

    invoke-direct {v0, v1, v2}, La/c;-><init>(ILjava/lang/String;)V

    :goto_1
    return-object v0
.end method

.method public findEntryById(I)Lcom/d4trainer/bodyguard/BodyguardEntry;
    .locals 2

    .line 139
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 140
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/bodyguard/BodyguardEntry;

    iget v1, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    if-ne v1, p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/d4trainer/bodyguard/BodyguardEntry;

    return-object p1

    .line 139
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 142
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getAliveCount()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    return v0
.end method

.method public getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    return-object v0
.end method

.method public getDeadCount()I
    .locals 1

    .line 146
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->deadCount:I

    return v0
.end method

.method public getEntries()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardEntry;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getLastNativeError()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->lastNativeError:Ljava/lang/String;

    return-object v0
.end method

.method public getMaxBodyguards()I
    .locals 1

    .line 149
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->maxBodyguards:I

    return v0
.end method

.method public getMissingCount()I
    .locals 1

    .line 147
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->missingCount:I

    return v0
.end method

.method public getOrderMode()I
    .locals 1

    .line 150
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->orderMode:I

    return v0
.end method

.method public getPendingCount()I
    .locals 1

    .line 148
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    return v0
.end method

.method public getProfileStore()Lcom/d4trainer/bodyguard/BodyguardProfileStore;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->profileStore:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    return-object v0
.end method

.method public healSingle(I)La/c;
    .locals 9

    .line 314
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-nez v0, :cond_0

    .line 315
    new-instance p1, La/c;

    const/4 v0, -0x1

    const-string v1, "Game bridge unavailable"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1

    .line 317
    :cond_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_HEAL:Le/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 318
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 319
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, La/c;

    const/4 v0, -0x5

    const-string v1, "No reply from game"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method public inspectSlot(I)Ljava/util/Map;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 271
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 272
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-eqz v1, :cond_6

    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 275
    :cond_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_GET:Le/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 276
    if-eqz p1, :cond_5

    iget-boolean v1, p1, La/c;->a:Z

    if-eqz v1, :cond_5

    iget-object v1, p1, La/c;->b:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_2

    .line 279
    :cond_1
    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 280
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_4

    .line 281
    aget-object v3, p1, v2

    .line 282
    if-nez v3, :cond_2

    goto :goto_1

    .line 283
    :cond_2
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 284
    if-lez v4, :cond_3

    .line 285
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 288
    :cond_4
    return-object v0

    .line 277
    :cond_5
    :goto_2
    return-object v0

    .line 273
    :cond_6
    :goto_3
    return-object v0
.end method

.method public isGameConnected()Z
    .locals 1

    .line 152
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    return v0
.end method

.method public loadProfile(Lcom/d4trainer/bodyguard/BodyguardProfile;)La/c;
    .locals 4

    .line 323
    if-nez p1, :cond_0

    .line 324
    new-instance p1, La/c;

    const/4 v0, -0x4

    const-string v1, "Profile not found"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iget-object v1, p1, Lcom/d4trainer/bodyguard/BodyguardProfile;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->copyFrom(Lcom/d4trainer/bodyguard/BodyguardConfig;)V

    .line 327
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    move-result-object v0

    .line 328
    new-instance v1, La/c;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    iget-boolean v0, v0, La/c;->a:Z

    if-eqz v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    const-string v0, " (saved)"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Loaded profile: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {v1, v0, p1}, La/c;-><init>(ILjava/lang/String;)V

    return-object v1
.end method

.method public onGameSessionEnded()V
    .locals 1

    .line 365
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->stopPolling()V

    .line 366
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->gameConnected:Z

    .line 367
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    .line 368
    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    .line 369
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->clearLocalState()V

    .line 370
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 371
    return-void
.end method

.method public onTrainerShutdown()V
    .locals 9

    .line 374
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->stopPolling()V

    .line 375
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->listener:Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;

    .line 376
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->panelVisible:Z

    .line 377
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->aliveCount:I

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->entries:Ljava/util/ArrayList;

    .line 378
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 380
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_DISMISS_ALL:Le/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 383
    goto :goto_0

    .line 381
    :catchall_0
    move-exception v0

    .line 382
    const-string v2, "BodyguardManager.onTrainerShutdown dismissAll failed"

    invoke-static {v2, v0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 385
    :cond_1
    :goto_0
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    .line 386
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->clearLocalState()V

    .line 387
    return-void
.end method

.method public resetToDefaults()La/c;
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->resetToDefaults()V

    .line 189
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    move-result-object v0

    return-object v0
.end method

.method public revertSlotToGlobal(I)La/c;
    .locals 9

    .line 305
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-nez v0, :cond_0

    .line 306
    new-instance p1, La/c;

    const/4 v0, -0x1

    const-string v1, "Game bridge unavailable"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1

    .line 308
    :cond_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SLOT_REVERT:Le/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 309
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 310
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, La/c;

    const/4 v0, -0x5

    const-string v1, "No reply from game"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method public saveConfig()V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->settings:Lf/a;

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->save(Lf/a;)V

    return-void
.end method

.method public sendQuickCommand(I)La/c;
    .locals 9

    .line 258
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-nez v0, :cond_0

    .line 259
    new-instance p1, La/c;

    const/4 v0, -0x1

    const-string v1, "Game bridge unavailable"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    return-object p1

    .line 261
    :cond_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v3, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_QUICK:Le/d;

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object p1

    .line 262
    const/16 v0, 0x8

    if-ne v5, v0, :cond_1

    .line 263
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleFastFollowUps()V

    goto :goto_0

    .line 265
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 267
    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, La/c;

    const/4 v0, -0x5

    const-string v1, "No reply from game"

    invoke-direct {p1, v0, v1}, La/c;-><init>(ILjava/lang/String;)V

    :goto_1
    return-object p1
.end method

.method public setListener(Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->listener:Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;

    .line 156
    return-void
.end method

.method public setPanelVisible(Z)V
    .locals 0

    .line 159
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->panelVisible:Z

    .line 160
    if-eqz p1, :cond_0

    .line 161
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 162
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleNextPollIfNeeded()V

    goto :goto_0

    .line 164
    :cond_0
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->stopPolling()V

    .line 165
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleNextPollIfNeeded()V

    .line 167
    :goto_0
    return-void
.end method

.method public spawn()La/c;
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result v0

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getEffectiveModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->spawn(ILjava/lang/String;)La/c;

    move-result-object v0

    return-object v0
.end method

.method public spawn(ILjava/lang/String;)La/c;
    .locals 16

    .line 197
    move-object/from16 v0, p0

    const/4 v1, 0x7

    move/from16 v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 198
    invoke-static/range {p2 .. p2}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 199
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 200
    new-instance v0, La/c;

    const/4 v1, -0x4

    const-string v2, "Enter a valid ped model name or hash"

    invoke-direct {v0, v1, v2}, La/c;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 202
    :cond_0
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    if-nez v1, :cond_1

    .line 203
    new-instance v0, La/c;

    const/4 v1, -0x1

    const-string v2, "Game bridge unavailable"

    invoke-direct {v0, v1, v2}, La/c;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 206
    :cond_1
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 207
    iget-object v9, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v10, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_CONFIG:Le/d;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->toNativeKvString()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v9 .. v15}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    .line 208
    iput-boolean v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->initialConfigSynced:Z

    .line 210
    :cond_2
    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->bridge:La/d;

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardManager;->CMD_SPAWN:Le/d;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v9}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v1

    .line 211
    if-eqz v1, :cond_4

    iget-boolean v3, v1, La/c;->a:Z

    if-eqz v3, :cond_4

    .line 212
    iput-boolean v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->everSpawnedInSession:Z

    .line 213
    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->settings:Lf/a;

    if-eqz v2, :cond_3

    .line 214
    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->settings:Lf/a;

    const-string v3, "pl_bodyguard"

    invoke-virtual {v2, v3}, Lf/a;->l(Ljava/lang/String;)V

    .line 216
    :cond_3
    iget v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->pendingCount:I

    .line 217
    const-string v2, ""

    iput-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardManager;->lastNativeError:Ljava/lang/String;

    .line 218
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->scheduleFastFollowUps()V

    .line 220
    :cond_4
    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->notifyListener()V

    .line 221
    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    new-instance v1, La/c;

    const/4 v0, -0x5

    const-string v2, "No reply from game"

    invoke-direct {v1, v0, v2}, La/c;-><init>(ILjava/lang/String;)V

    :goto_0
    return-object v1
.end method
