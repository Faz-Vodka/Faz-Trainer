.class Lcom/d4trainer/plus/D4TMenuRegistrar$34;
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


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 0

    iget-boolean p1, p1, Le/d;->r:Z

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setSpeedoEnabled(Z)V

    return-void
.end method
