.class Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;
.super Ljava/lang/Object;
.source "PerfCarSpawnerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/perf/PerfCarSpawnerHelper;->buildCategoryModelsLazy(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$container:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$gap:I

.field final synthetic val$host:Lc/v;

.field final synthetic val$items:[Ljava/lang/String;

.field final synthetic val$nextIdx:[I

.field final synthetic val$scrollView:Landroid/widget/ScrollView;

.field final synthetic val$theme:Lg/a;

.field final synthetic val$thresholdPx:I

.field final synthetic val$total:I


# direct methods
.method constructor <init>([IILandroid/widget/ScrollView;Landroid/widget/LinearLayout;ILc/v;Landroid/content/Context;Lg/a;[Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$nextIdx:[I

    iput p2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$total:I

    iput-object p3, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$scrollView:Landroid/widget/ScrollView;

    iput-object p4, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$container:Landroid/widget/LinearLayout;

    iput p5, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$thresholdPx:I

    iput-object p6, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$host:Lc/v;

    iput-object p7, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$ctx:Landroid/content/Context;

    iput-object p8, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$theme:Lg/a;

    iput-object p9, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$items:[Ljava/lang/String;

    iput p10, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$gap:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 55
    iget-object v0, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$nextIdx:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$total:I

    .line 59
    iget-object v3, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$scrollView:Landroid/widget/ScrollView;

    .line 55
    const/4 v4, 0x0

    if-lt v0, v2, :cond_0

    .line 56
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 57
    return-void

    .line 59
    :cond_0
    invoke-virtual {v3}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$container:Landroid/widget/LinearLayout;

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 62
    :cond_1
    iget-object v0, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    .line 63
    if-lez v0, :cond_2

    iget-object v2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$container:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, v0

    iget v0, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$thresholdPx:I

    if-gt v2, v0, :cond_2

    .line 64
    iget-object v5, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$host:Lc/v;

    iget-object v6, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$container:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$ctx:Landroid/content/Context;

    iget-object v8, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$theme:Lg/a;

    iget-object v9, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$items:[Ljava/lang/String;

    iget-object v10, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$nextIdx:[I

    iget v11, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$gap:I

    const/16 v12, 0x18

    invoke-static/range {v5 .. v12}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->-$$Nest$smappendBatch(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[Ljava/lang/String;[III)V

    .line 65
    iget-object v0, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$nextIdx:[I

    aget v0, v0, v1

    iget v1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$total:I

    if-lt v0, v1, :cond_2

    .line 66
    iget-object v0, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 69
    :cond_2
    return-void

    .line 60
    :cond_3
    :goto_0
    return-void
.end method
