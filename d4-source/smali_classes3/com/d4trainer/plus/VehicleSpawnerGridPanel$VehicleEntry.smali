.class final Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VehicleEntry"
.end annotation


# instance fields
.field final catLower:Ljava/lang/String;

.field final categoryIdx:I

.field final categoryName:Ljava/lang/String;

.field final codeLower:Ljava/lang/String;

.field final displayLower:Ljava/lang/String;

.field final displayName:Ljava/lang/String;

.field final modelCode:Ljava/lang/String;

.field final vehClass:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->displayName:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->displayLower:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->modelCode:Ljava/lang/String;

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->codeLower:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->categoryName:Ljava/lang/String;

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->catLower:Ljava/lang/String;

    iput p4, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->categoryIdx:I

    invoke-static {p3, p2}, Lcom/d4trainer/plus/TrainerVectorIcons;->classifyVehicle(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->vehClass:I

    return-void
.end method
