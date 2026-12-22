.class Lcom/d4trainer/plus/D4TMenuRegistrar$79;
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

.field final synthetic val$slotIdx:I


# direct methods
.method constructor <init>(Lc/v;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$79;->val$host:Lc/v;

    iput p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$79;->val$slotIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$79;->val$host:Lc/v;

    iget v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$79;->val$slotIdx:I

    iget p1, p1, Le/d;->t:I

    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/GamepadManager;->setSlotInputIndex(Lc/v;II)V

    return-void
.end method
