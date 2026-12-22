.class final Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CardSlot"
.end annotation


# instance fields
.field bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

.field final root:Landroid/widget/LinearLayout;

.field final subTv:Landroid/widget/TextView;

.field final thumb:Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;

.field final titleTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->thumb:Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->titleTv:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->subTv:Landroid/widget/TextView;

    return-void
.end method
