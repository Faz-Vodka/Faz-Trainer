.class interface abstract Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;
.super Ljava/lang/Object;
.source "AppExitManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/AppExitManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "TrainerShutdownOps"
.end annotation


# virtual methods
.method public abstract advanceCrashReportSeenAt(J)V
.end method

.method public abstract briefGameReapYield()V
.end method

.method public abstract cancelAllNotifications()V
.end method

.method public abstract exitVm(I)V
.end method

.method public abstract finishAndRemoveAllTasks()V
.end method

.method public abstract flushTrainerPrefsSynchronously()V
.end method

.method public abstract killProcess(I)V
.end method

.method public abstract listAppProcesses()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;",
            ">;"
        }
    .end annotation
.end method

.method public abstract myPid()I
.end method

.method public abstract myUid()I
.end method

.method public abstract nowMs()J
.end method

.method public abstract packageName()Ljava/lang/String;
.end method

.method public abstract recordCleanGameExit(JJLjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract stopDownloadService()V
.end method

.method public abstract teardownTrainerOverlay()V
.end method
