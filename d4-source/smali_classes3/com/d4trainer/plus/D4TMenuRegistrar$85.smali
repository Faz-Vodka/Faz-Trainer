.class Lcom/d4trainer/plus/D4TMenuRegistrar$85;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->timePresetAction(Lc/v;IILe/d;Le/d;Le/d;Ljava/lang/String;)Le/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$hour:I

.field final synthetic val$hourItem:Le/d;

.field final synthetic val$min:I

.field final synthetic val$minItem:Le/d;

.field final synthetic val$okMsg:Ljava/lang/String;

.field final synthetic val$syncItem:Le/d;


# direct methods
.method constructor <init>(Le/d;Le/d;ILe/d;ILc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$syncItem:Le/d;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$hourItem:Le/d;

    iput p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$hour:I

    iput-object p4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$minItem:Le/d;

    iput p5, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$min:I

    iput-object p6, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$host:Lc/v;

    iput-object p7, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$okMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$syncItem:Le/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$syncItem:Le/d;

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$syncItem:Le/d;

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$hourItem:Le/d;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$hourItem:Le/d;

    iget v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$hour:I

    int-to-double v2, v2

    invoke-virtual {v0, v2, v3, v1}, Le/d;->e(DZ)V

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$minItem:Le/d;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$minItem:Le/d;

    iget v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$min:I

    int-to-double v2, v2

    invoke-virtual {v0, v2, v3, v1}, Le/d;->e(DZ)V

    :cond_2
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    :cond_3
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$host:Lc/v;

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$hour:I

    iget v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$min:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ext_time_set:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;->val$okMsg:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
