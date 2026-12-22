.class Lcom/d4trainer/plus/VehicleDoorsOverlay$16;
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

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$16;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$16;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    const-string v0, "ext_veh_windscreen_pop"

    invoke-static {p1, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$msendSimpleCmd(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V

    return-void
.end method
