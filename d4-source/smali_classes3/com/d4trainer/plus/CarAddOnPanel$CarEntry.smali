.class final Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CarEntry"
.end annotation


# instance fields
.field final detectedCar:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

.field final displayName:Ljava/lang/String;

.field final modelCode:Ljava/lang/String;

.field final searchBlob:Ljava/lang/String;

.field final subtitle:Ljava/lang/String;

.field final unmounted:Z

.field final vehicleType:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->modelCode:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->subtitle:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->searchBlob:Ljava/lang/String;

    iput p5, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->vehicleType:I

    iput-boolean p6, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->unmounted:Z

    iput-object p7, p0, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->detectedCar:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    return-void
.end method
