.class Lcom/d4trainer/plus/VehicleDoorsOverlay$4;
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

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$4;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$4;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fputpartsTab(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$4;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$mupdateTabUi(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$4;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$mpollStateAsync(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    return-void
.end method
