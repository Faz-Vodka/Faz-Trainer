.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;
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

.field final synthetic val$totPagesSnap:I


# direct methods
.method constructor <init>(IILc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$curPageSnap:I

    iput p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$totPagesSnap:I

    iput-object p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$curPageSnap:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$totPagesSnap:I

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->o()V

    iget v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$curPageSnap:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsCurrentPage(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smrenderCurrentPage(Lc/v;)V

    :cond_0
    return-void
.end method
