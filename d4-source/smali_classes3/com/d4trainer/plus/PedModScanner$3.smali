.class Lcom/d4trainer/plus/PedModScanner$3;
.super Ljava/lang/Object;
.source "PedModScanner.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/PedModScanner;->applyPacksToMenu(Lc/v;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$model:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/PedModScanner$3;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/PedModScanner$3;->val$model:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/PedModScanner$3;->val$host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/PedModScanner$3;->val$model:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/PedModScanner;->-$$Nest$smapplyModModel(Lc/v;Ljava/lang/String;)V

    return-void
.end method
