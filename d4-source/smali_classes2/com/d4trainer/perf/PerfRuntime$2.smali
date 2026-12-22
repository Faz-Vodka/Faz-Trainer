.class Lcom/d4trainer/perf/PerfRuntime$2;
.super Ljava/lang/Object;
.source "PerfRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/perf/PerfRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 75
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->-$$Nest$smflushRecentsInternal(Z)V

    .line 76
    return-void
.end method
