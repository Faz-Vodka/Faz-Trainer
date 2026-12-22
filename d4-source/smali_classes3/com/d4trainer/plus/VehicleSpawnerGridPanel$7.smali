.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->renderVehicleGrid(Lc/v;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$curPageSnap:I

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(ILc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;->val$curPageSnap:I

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;->val$curPageSnap:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->o()V

    iget v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;->val$curPageSnap:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsCurrentPage(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smrenderCurrentPage(Lc/v;)V

    :cond_0
    return-void
.end method
