.class Lcom/d4trainer/plus/VehicleDoorsOverlay$6;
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

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$6;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$6;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetopenMask(Lcom/d4trainer/plus/VehicleDoorsOverlay;)I

    move-result p1

    const/16 v0, 0x3f

    and-int/2addr p1, v0

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$6;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-eqz p1, :cond_1

    const-string p1, "ext_veh_doors_open_all"

    goto :goto_1

    :cond_1
    const-string p1, "ext_veh_doors_close_all"

    :goto_1
    invoke-static {v0, p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$msendDoorCmd(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V

    return-void
.end method
