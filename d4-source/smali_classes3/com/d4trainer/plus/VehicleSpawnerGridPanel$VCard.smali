.class final Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VCard"
.end annotation


# instance fields
.field card:Landroid/widget/LinearLayout;

.field catTv:Landroid/widget/TextView;

.field entry:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

.field nameTv:Landroid/widget/TextView;

.field thumb:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/d4trainer/plus/VehicleSpawnerGridPanel-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;-><init>()V

    return-void
.end method
