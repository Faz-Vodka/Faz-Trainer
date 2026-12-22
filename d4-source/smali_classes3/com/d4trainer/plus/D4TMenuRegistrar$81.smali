.class Lcom/d4trainer/plus/D4TMenuRegistrar$81;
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

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$81;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$81;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->resetDefaults(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$81;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateGuideOpenComboLabel(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$81;->val$host:Lc/v;

    const-string v1, "Gamepad triggers reset to defaults"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method
