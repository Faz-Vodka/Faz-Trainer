.class Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;
.super Ljava/lang/Object;
.source "ModsBatchInstaller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsBatchInstaller;->handlePickerResult(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

.field final synthetic val$total:I

.field final synthetic val$uris:Ljava/util/List;


# direct methods
.method constructor <init>(ILandroid/content/Context;Ljava/util/List;Lcom/thegwchr/fuzzy/ModsEngine;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$uris:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    nop

    nop

    const-wide/16 v2, 0x50

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget v6, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    invoke-direct {v0, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v6, v4

    :goto_0
    iget v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    if-ge v6, v7, :cond_0

    iget-object v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    iget-object v8, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$uris:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/Uri;

    add-int/lit8 v6, v6, 0x1

    invoke-static {v7, v8, v6}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smqueryDisplayName(Landroid/content/Context;Landroid/net/Uri;I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->shouldBundleLooseFiles(Ljava/util/List;)Z

    move-result v6

    const-wide/16 v7, 0x78

    if-eqz v6, :cond_e

    iget-object v6, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget v9, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[Batch] Bundling "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " loose mod files into one cohesive pack..."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    iget-object v9, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$uris:Ljava/util/List;

    invoke-static {v6, v9, v0}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->createLooseBundleZip(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/io/File;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    if-nez v6, :cond_5

    :try_start_1
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    const-string v7, "[Batch] Cancelled by user."

    invoke-virtual {v0, v7}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    move v7, v4

    goto :goto_1

    :cond_1
    iget v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    :try_start_2
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    const-string v8, "[Batch] Failed to create loose mod bundle (could not read selected files)."

    invoke-virtual {v0, v8}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :goto_1
    if-eqz v6, :cond_2

    :try_start_3
    invoke-virtual {v6}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :cond_2
    :goto_2
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v8

    monitor-enter v8

    :try_start_4
    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchWorkerThread(Ljava/lang/Thread;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchRunning(Z)V

    monitor-exit v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Batch] Finished: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " installed"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v7, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " failed)"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    iget-object v4, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_4
    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    :try_start_5
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/ModsEngine;->refresh(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :goto_3
    nop

    return-void

    :catchall_2
    move-exception v0

    :try_start_6
    monitor-exit v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0

    :catchall_3
    move-exception v0

    move-wide/from16 v16, v2

    move v9, v7

    move v7, v4

    goto/16 :goto_12

    :cond_5
    :try_start_7
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v9, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v10

    invoke-virtual {v0, v9, v10}, Lcom/thegwchr/fuzzy/ModsEngine;->startImport(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_a

    :goto_4
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/ModsEngine;->isBusy()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/ModsEngine;->requestCancel()V

    :cond_6
    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    goto :goto_4

    :cond_7
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/ModsEngine;->getLastImportError()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_5

    :cond_8
    iget v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :try_start_8
    iget-object v8, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[Batch] Bundled install failed: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move v0, v7

    move v7, v4

    goto :goto_6

    :cond_9
    :goto_5
    :try_start_9
    iget v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :try_start_a
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget v8, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[Batch] Installed bundled pack ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " files): "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move v0, v4

    :goto_6
    move v8, v7

    move v7, v0

    goto :goto_7

    :catchall_4
    move-exception v0

    move-wide/from16 v16, v2

    move v9, v4

    goto/16 :goto_12

    :cond_a
    :try_start_b
    iget v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :try_start_c
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    const-string v8, "[Batch] Skipped bundled pack (engine busy)."

    invoke-virtual {v0, v8}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    move v8, v4

    :goto_7
    if-eqz v6, :cond_b

    :try_start_d
    invoke-virtual {v6}, Ljava/io/File;->delete()Z
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception v0

    :cond_b
    :goto_8
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v9

    monitor-enter v9

    :try_start_e
    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchWorkerThread(Ljava/lang/Thread;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchRunning(Z)V

    monitor-exit v9
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-nez v0, :cond_d

    iget v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[Batch] Finished: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " installed"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v7, :cond_c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " failed)"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_c
    iget-object v4, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_d
    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    :try_start_f
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/ModsEngine;->refresh(Landroid/content/Context;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    goto :goto_9

    :catchall_6
    move-exception v0

    :goto_9
    nop

    return-void

    :catchall_7
    move-exception v0

    :try_start_10
    monitor-exit v9
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    throw v0

    :catchall_8
    move-exception v0

    move-wide/from16 v16, v2

    move v7, v4

    move v9, v7

    goto/16 :goto_12

    :cond_e
    :try_start_11
    iget-object v6, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget v9, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[Batch] Queued "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " mods for sequential installation."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_f

    move v6, v4

    move v9, v6

    move v10, v9

    :goto_a
    :try_start_12
    iget v11, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    if-ge v10, v11, :cond_17

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v11

    if-eqz v11, :cond_f

    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget v7, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[Batch] Cancelled by user ("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "/"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " installed)."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    move-wide/from16 v16, v2

    goto/16 :goto_f

    :cond_f
    iget-object v11, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$uris:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/net/Uri;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    add-int/lit8 v10, v10, 0x1

    iget v13, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[Batch "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "] "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iget-object v14, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_e

    move-wide/from16 v16, v2

    :try_start_13
    const-string v2, "Installing: "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    move v2, v4

    :goto_b
    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/ModsEngine;->isBusy()Z

    move-result v3

    if-eqz v3, :cond_10

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_10

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v3

    if-nez v3, :cond_10

    const-wide/16 v14, 0x64

    invoke-static {v14, v15}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_10
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v2

    if-eqz v2, :cond_11

    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[Batch] Cancelled by user ("

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "/"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " installed)."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    goto/16 :goto_f

    :cond_11
    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v2, v3, v11}, Lcom/thegwchr/fuzzy/ModsEngine;->startImport(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    if-nez v2, :cond_12

    add-int/lit8 v2, v9, 0x1

    :try_start_14
    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "Skipped (engine busy): "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    move v9, v2

    goto/16 :goto_e

    :catchall_9
    move-exception v0

    move v9, v2

    goto/16 :goto_10

    :cond_12
    :goto_c
    :try_start_15
    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/ModsEngine;->isBusy()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v2

    if-eqz v2, :cond_13

    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/ModsEngine;->requestCancel()V

    :cond_13
    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    goto :goto_c

    :cond_14
    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/ModsEngine;->getLastImportError()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    if-eqz v3, :cond_15

    goto :goto_d

    :cond_15
    add-int/lit8 v3, v9, 0x1

    :try_start_16
    iget-object v9, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "Failed: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, ")"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    move v9, v3

    goto :goto_e

    :catchall_a
    move-exception v0

    move v9, v3

    goto/16 :goto_10

    :cond_16
    :goto_d
    add-int/lit8 v2, v6, 0x1

    :try_start_17
    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "Installed: "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    move v6, v2

    :goto_e
    move-wide/from16 v2, v16

    goto/16 :goto_a

    :catchall_b
    move-exception v0

    move v7, v2

    goto/16 :goto_11

    :catchall_c
    move-exception v0

    goto :goto_10

    :cond_17
    move-wide/from16 v16, v2

    :goto_f
    nop

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_18
    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchWorkerThread(Ljava/lang/Thread;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchRunning(Z)V

    monitor-exit v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-nez v0, :cond_19

    iget v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Batch] Finished: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " installed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v9, :cond_18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " failed)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_18
    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v2, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_19
    invoke-static/range {v16 .. v17}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    :try_start_19
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/ModsEngine;->refresh(Landroid/content/Context;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_11

    goto/16 :goto_14

    :catchall_d
    move-exception v0

    :try_start_1a
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    throw v0

    :catchall_e
    move-exception v0

    move-wide/from16 v16, v2

    :goto_10
    move v7, v6

    goto :goto_11

    :catchall_f
    move-exception v0

    move-wide/from16 v16, v2

    move v7, v4

    move v9, v7

    :goto_11
    move-object v6, v5

    :goto_12
    :try_start_1b
    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[Batch] Unexpected error: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_13

    if-eqz v6, :cond_1a

    :try_start_1c
    invoke-virtual {v6}, Ljava/io/File;->delete()Z
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_10

    goto :goto_13

    :catchall_10
    move-exception v0

    :cond_1a
    :goto_13
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_1d
    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchWorkerThread(Ljava/lang/Thread;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchRunning(Z)V

    monitor-exit v2
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_12

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-nez v0, :cond_1c

    iget v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Batch] Finished: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " installed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v9, :cond_1b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " failed)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1b
    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v2, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_1c
    invoke-static/range {v16 .. v17}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    :try_start_1e
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/ModsEngine;->refresh(Landroid/content/Context;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    :goto_14
    goto :goto_15

    :catchall_11
    move-exception v0

    nop

    :goto_15
    return-void

    :catchall_12
    move-exception v0

    :try_start_1f
    monitor-exit v2
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_12

    throw v0

    :catchall_13
    move-exception v0

    move-object v2, v0

    if-eqz v6, :cond_1d

    :try_start_20
    invoke-virtual {v6}, Ljava/io/File;->delete()Z
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_14

    goto :goto_16

    :catchall_14
    move-exception v0

    :cond_1d
    :goto_16
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    :try_start_21
    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchWorkerThread(Ljava/lang/Thread;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfputsBatchRunning(Z)V

    monitor-exit v3
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_16

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$sfgetsCancelRequested()Z

    move-result v0

    if-nez v0, :cond_1f

    iget v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$total:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[Batch] Finished: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " installed"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v9, :cond_1e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " failed)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1e
    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    invoke-virtual {v3, v0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_1f
    invoke-static/range {v16 .. v17}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->-$$Nest$smsleepQuiet(J)V

    :try_start_22
    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$engine:Lcom/thegwchr/fuzzy/ModsEngine;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsBatchInstaller$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/ModsEngine;->refresh(Landroid/content/Context;)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_15

    goto :goto_17

    :catchall_15
    move-exception v0

    :goto_17
    nop

    throw v2

    :catchall_16
    move-exception v0

    :try_start_23
    monitor-exit v3
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_16

    throw v0
.end method
