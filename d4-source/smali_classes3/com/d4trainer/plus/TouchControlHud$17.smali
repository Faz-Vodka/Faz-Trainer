.class Lcom/d4trainer/plus/TouchControlHud$17;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Lcom/d4trainer/plus/TouchControlHud$BitSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->buildSpoonerRightCluster()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$17;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBit()I
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$17;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspoonerObjMode(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto :goto_0

    :cond_0
    const/16 v0, 0x100

    :goto_0
    return v0
.end method
