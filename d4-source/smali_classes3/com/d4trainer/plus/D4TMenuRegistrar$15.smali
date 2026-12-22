.class Lcom/d4trainer/plus/D4TMenuRegistrar$15;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$rbTpX:Le/d;

.field final synthetic val$rbTpY:Le/d;

.field final synthetic val$rbTpZ:Le/d;


# direct methods
.method constructor <init>(Le/d;Le/d;Le/d;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpX:Le/d;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpY:Le/d;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpZ:Le/d;

    iput-object p4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 10

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpX:Le/d;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpX:Le/d;

    iget-wide v3, v0, Le/d;->s:D

    goto :goto_0

    :cond_0
    move-wide v3, v1

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpY:Le/d;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpY:Le/d;

    iget-wide v1, v0, Le/d;->s:D

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpZ:Le/d;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$rbTpZ:Le/d;

    iget-wide v5, v0, Le/d;->s:D

    goto :goto_1

    :cond_2
    const-wide/high16 v5, 0x403e000000000000L    # 30.0

    :goto_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    filled-new-array {v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "ext_tp_xyz:%.2f:%.2f:%.2f"

    invoke-static {v0, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$15;->val$host:Lc/v;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Teleported to %.1f, %.1f, %.1f"

    invoke-static {v8, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
