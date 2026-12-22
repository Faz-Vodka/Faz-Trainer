.class Lcom/d4trainer/plus/VehicleDoorsOverlay$20;
.super Ljava/lang/Object;
.source "VehicleDoorsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleDoorsOverlay;->buildRoot()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgethazardsOn(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fputhazardsOn(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgethazardsOn(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_veh_indicators:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$msendSimpleCmd(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V

    return-void
.end method
