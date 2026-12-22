.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;->afterTextChanged(Landroid/text/Editable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;

.field final synthetic val$q:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;->this$0:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;->val$q:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsPendingFilter(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;->val$q:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsQuery(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsCurrentPage(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;->this$0:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;

    iget-object v0, v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smrenderCurrentPage(Lc/v;)V

    return-void
.end method
