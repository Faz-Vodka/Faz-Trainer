.class Lcom/d4trainer/plus/TouchControlHud$5;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->onAppHiddenChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$hidden:Z

.field final synthetic val$inst:Lcom/d4trainer/plus/TouchControlHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$5;->val$inst:Lcom/d4trainer/plus/TouchControlHud;

    iput-boolean p2, p0, Lcom/d4trainer/plus/TouchControlHud$5;->val$hidden:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$sfgetsInstance()Lcom/d4trainer/plus/TouchControlHud;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$5;->val$inst:Lcom/d4trainer/plus/TouchControlHud;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$5;->val$inst:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetattached(Lcom/d4trainer/plus/TouchControlHud;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$5;->val$inst:Lcom/d4trainer/plus/TouchControlHud;

    iget-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud$5;->val$hidden:Z

    invoke-static {v0, v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$msetHiddenForApp(Lcom/d4trainer/plus/TouchControlHud;Z)V

    :cond_0
    return-void
.end method
