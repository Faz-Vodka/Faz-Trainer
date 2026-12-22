.class Lcom/d4trainer/plus/D4TMenuRegistrar$52;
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

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 4

    iget-boolean v0, p1, Le/d;->r:Z

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-eqz v0, :cond_2

    invoke-static {v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smexitOtherTouchHudMode(I)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsForgeToggleItem()Le/d;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsForgeToggleItem()Le/d;

    move-result-object v0

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$sfgetsForgeToggleItem()Le/d;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3}, Le/d;->b(ZZ)V

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    const-string v3, "ext_weap_gravity_gun:1"

    invoke-static {v0, v3, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->g()V

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$52$1;-><init>(Lcom/d4trainer/plus/D4TMenuRegistrar$52;Le/d;)V

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/TouchControlHud;->show(Lc/v;ILjava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$52;->val$host:Lc/v;

    const-string v0, "ext_weap_gravity_gun:0"

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smdismissTouchHudIfMode(I)V

    :goto_0
    return-void
.end method
