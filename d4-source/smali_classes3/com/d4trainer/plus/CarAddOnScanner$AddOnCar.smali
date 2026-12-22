.class public final Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;
.super Ljava/lang/Object;
.source "CarAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AddOnCar"
.end annotation


# instance fields
.field public final displayName:Ljava/lang/String;

.field public final fromFallback:Z

.field public final modelCode:Ljava/lang/String;

.field public final sourcePack:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->fromFallback:Z

    return-void
.end method
