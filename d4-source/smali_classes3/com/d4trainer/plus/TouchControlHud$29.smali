.class Lcom/d4trainer/plus/TouchControlHud$29;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;

.field final synthetic val$bitSupplier:Lcom/d4trainer/plus/TouchControlHud$BitSupplier;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;Lcom/d4trainer/plus/TouchControlHud$BitSupplier;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$29;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iput-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$29;->val$bitSupplier:Lcom/d4trainer/plus/TouchControlHud$BitSupplier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$29;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetattached(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$29;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForMenu(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$29;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethiddenForApp(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$29;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$29;->val$bitSupplier:Lcom/d4trainer/plus/TouchControlHud$BitSupplier;

    invoke-interface {v1}, Lcom/d4trainer/plus/TouchControlHud$BitSupplier;->getBit()I

    move-result v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mfireAction(Lcom/d4trainer/plus/TouchControlHud;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$29;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x37

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method
