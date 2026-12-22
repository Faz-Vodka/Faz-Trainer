.class Lcom/d4trainer/plus/VehicleDoorsOverlay$1;
.super Ljava/lang/Object;
.source "VehicleDoorsOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleDoorsOverlay;->onAppHiddenChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$hidden:Z

.field final synthetic val$inst:Lcom/d4trainer/plus/VehicleDoorsOverlay;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;->val$inst:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iput-boolean p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;->val$hidden:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$sfgetsInstance()Lcom/d4trainer/plus/VehicleDoorsOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;->val$inst:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;->val$inst:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetshowing(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;->val$inst:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;->val$hidden:Z

    invoke-static {v0, v1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$msetHiddenForApp(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V

    :cond_0
    return-void
.end method
