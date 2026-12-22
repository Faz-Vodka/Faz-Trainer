.class Lcom/d4trainer/plus/D4TMenuRegistrar$82;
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


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$82;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$82;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->exitGameFromTrainer(Landroid/content/Context;)V

    return-void
.end method
