.class Lcom/d4trainer/perf/PerfHudController$1;
.super Ljava/lang/Object;
.source "PerfHudController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/perf/PerfHudController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 47
    invoke-static {}, Lcom/d4trainer/perf/PerfHudController;->-$$Nest$smrunSpeedoTick()V

    .line 48
    return-void
.end method
