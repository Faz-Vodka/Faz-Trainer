.class Lcom/d4trainer/plus/VehicleDoorsOverlay$24;
.super Ljava/lang/Object;
.source "VehicleDoorsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleDoorsOverlay;->rebuildExtrasStrip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

.field final synthetic val$extraId:I


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$24;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iput p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$24;->val$extraId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$24;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iget v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$24;->val$extraId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_veh_extra_toggle:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$msendDoorCmd(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V

    return-void
.end method
