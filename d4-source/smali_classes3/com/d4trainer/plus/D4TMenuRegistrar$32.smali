.class Lcom/d4trainer/plus/D4TMenuRegistrar$32;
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

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$32;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 0

    iget p1, p1, Le/d;->t:I

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setNitroGpButtonIndex(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$32;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateGuideNitroBtnLabel(Lc/v;)V

    return-void
.end method
