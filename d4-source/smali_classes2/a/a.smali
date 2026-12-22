.class public final synthetic La/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, La/a;->a:I

    iput-object p1, p0, La/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, La/a;->a:I

    packed-switch v1, :pswitch_data_0

    iget-object v0, v0, La/a;->b:Ljava/lang/Object;

    check-cast v0, Ld/a;

    iget-boolean v1, v0, Ld/a;->l:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Ld/a;->m:Z

    if-nez v1, :cond_0

    iget-boolean v1, v0, Ld/a;->t:Z

    if-nez v1, :cond_0

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void

    :pswitch_0
    iget-object v0, v0, La/a;->b:Ljava/lang/Object;

    check-cast v0, Lc/C;

    iget-object v1, v0, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :try_start_0
    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void

    :pswitch_1
    iget-object v0, v0, La/a;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, La/d;

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->setBackgroundThreadPriority()V

    invoke-static {v1}, Lcom/d4trainer/perf/PerfRuntime;->tryLoadCachedFingerprint(La/d;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    iget-object v0, v1, La/d;->a:Landroid/content/Context;
    invoke-static {v0}, Lcom/d4trainer/plus/EngineCheck;->check(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v2, "MATCH "
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    iput-boolean v2, v1, La/d;->c:Z
    const/4 v3, 0x1
    iput-object v0, v1, La/d;->d:Ljava/lang/String;

    iput-boolean v3, v1, La/d;->b:Z

    invoke-static {v1}, Lcom/d4trainer/perf/PerfRuntime;->saveCachedFingerprint(La/d;)V

    iget-object v0, v1, La/d;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Game fingerprint: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
