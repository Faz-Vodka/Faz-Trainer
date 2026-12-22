.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildVehicleCard(Lc/v;Landroid/content/Context;Lg/a;ZF)Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$vc:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;->val$vc:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;->val$vc:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    iget-object p1, p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->entry:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;->val$host:Lc/v;

    invoke-virtual {v0}, Lc/v;->o()V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;->val$host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smhideKeyboard(Lc/v;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;->val$host:Lc/v;

    iget-object p1, p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->modelCode:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/d4trainer/spawner/AddOnCarPanel;->spawn(Lc/v;Ljava/lang/String;)V

    return-void
.end method
