.class Lcom/d4trainer/plus/NitroSpeedoHud$2;
.super Ljava/lang/Object;
.source "NitroSpeedoHud.java"

# interfaces
.implements Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;->ensureNitroViews(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/NitroSpeedoHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$2;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown()V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$2;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$monNosButtonDown(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    return-void
.end method

.method public onUp()V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$2;->this$0:Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$monNosButtonUp(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    return-void
.end method
