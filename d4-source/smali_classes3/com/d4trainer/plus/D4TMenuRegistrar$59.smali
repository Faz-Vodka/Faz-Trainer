.class Lcom/d4trainer/plus/D4TMenuRegistrar$59;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/c;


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


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$59;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$59;->val$host:Lc/v;

    iget-boolean v1, p1, Le/d;->r:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_wth_snow:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-boolean p1, p1, Le/d;->r:Z

    if-eqz p1, :cond_0

    const-string p1, "Snow On Terrain: ON"

    goto :goto_0

    :cond_0
    const-string p1, "Snow On Terrain: OFF"

    :goto_0
    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
