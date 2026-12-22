.class Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildRecycledGrid(Landroid/widget/LinearLayout;Lc/v;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

.field final synthetic val$host:Lc/v;

.field final synthetic val$slot:Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$slot:Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$slot:Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->o()V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$host:Lc/v;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->-$$Nest$mdismissSearchFocus(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->detectedCar:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$host:Lc/v;

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->detectedCar:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->this$0:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    iget-object v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->unloadedCodes:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smspawnDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;->val$host:Lc/v;

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->modelCode:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->spawnAddOn(Lc/v;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
