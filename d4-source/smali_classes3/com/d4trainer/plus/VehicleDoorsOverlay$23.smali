.class Lcom/d4trainer/plus/VehicleDoorsOverlay$23;
.super Ljava/lang/Object;
.source "VehicleDoorsOverlay.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleDoorsOverlay;->sendDoorCmd(Ljava/lang/String;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$23;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 2

    const-string v0, "NO_VEH"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$23;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetctx(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "Enter a vehicle first"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const-string v0, "NONE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$23;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$fgetctx(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "Not supported on this vehicle"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay$23;->this$0:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->-$$Nest$mparseAndApplyState(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V

    return-void
.end method
