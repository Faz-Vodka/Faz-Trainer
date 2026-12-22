.class Lcom/d4trainer/plus/TouchControlHud$10;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Lcom/d4trainer/plus/TouchControlHud$StickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->buildLeftControls()Landroid/view/View;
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

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$10;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMove(FF)V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$10;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputmx(Lcom/d4trainer/plus/TouchControlHud;F)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$10;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    neg-float p2, p2

    invoke-static {p1, p2}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputmy(Lcom/d4trainer/plus/TouchControlHud;F)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$10;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mnudgeStream(Lcom/d4trainer/plus/TouchControlHud;)V

    return-void
.end method
