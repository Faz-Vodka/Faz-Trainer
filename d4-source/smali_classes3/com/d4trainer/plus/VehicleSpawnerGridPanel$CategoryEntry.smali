.class final Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CategoryEntry"
.end annotation


# instance fields
.field final count:I

.field final index:I

.field final name:Ljava/lang/String;

.field final vehClass:I


# direct methods
.method constructor <init>(ILjava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->index:I

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->name:Ljava/lang/String;

    iput p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->count:I

    const-string p1, ""

    invoke-static {p2, p1}, Lcom/d4trainer/plus/TrainerVectorIcons;->classifyVehicle(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->vehClass:I

    return-void
.end method
