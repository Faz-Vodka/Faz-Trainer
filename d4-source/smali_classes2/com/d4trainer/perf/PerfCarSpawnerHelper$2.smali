.class Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;
.super Ljava/lang/Object;
.source "PerfCarSpawnerHelper.java"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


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

    .line 72
    iput-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$nextIdx:[I

    iput p2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$total:I

    iput-object p3, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$scrollView:Landroid/widget/ScrollView;

    iput-object p4, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$container:Landroid/widget/LinearLayout;

    iput p5, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$thresholdPx:I

    iput-object p6, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$host:Lc/v;

    iput-object p7, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$ctx:Landroid/content/Context;

    iput-object p8, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$theme:Lg/a;

    iput-object p9, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$items:[Ljava/lang/String;

    iput p10, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$gap:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 9

    .line 75
    iget-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$nextIdx:[I

    const/4 p2, 0x0

    aget p1, p1, p2

    iget p4, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$total:I

    .line 79
    iget-object p5, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$scrollView:Landroid/widget/ScrollView;

    .line 75
    const/4 v0, 0x0

    if-lt p1, p4, :cond_0

    .line 76
    invoke-virtual {p5, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 77
    return-void

    .line 79
    :cond_0
    invoke-virtual {p5}, Landroid/widget/ScrollView;->getChildCount()I

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iget-object p4, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$container:Landroid/widget/LinearLayout;

    if-eq p1, p4, :cond_1

    goto :goto_0

    .line 83
    :cond_1
    iget-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$container:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p1

    iget-object p4, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p4}, Landroid/widget/ScrollView;->getHeight()I

    move-result p4

    sub-int/2addr p1, p4

    sub-int/2addr p1, p3

    .line 84
    iget p3, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$thresholdPx:I

    if-gt p1, p3, :cond_2

    .line 85
    iget-object v1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$host:Lc/v;

    iget-object v2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$container:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$theme:Lg/a;

    iget-object v5, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$items:[Ljava/lang/String;

    iget-object v6, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$nextIdx:[I

    iget v7, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$gap:I

    const/16 v8, 0x18

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->-$$Nest$smappendBatch(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[Ljava/lang/String;[III)V

    .line 86
    iget-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$nextIdx:[I

    aget p1, p1, p2

    iget p2, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$total:I

    if-lt p1, p2, :cond_2

    .line 87
    iget-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 90
    :cond_2
    return-void

    .line 80
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 81
    return-void
.end method
