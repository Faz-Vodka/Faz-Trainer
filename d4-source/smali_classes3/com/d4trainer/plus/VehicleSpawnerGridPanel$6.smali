.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildCategoryCard(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;ZF)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cat:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;->val$cat:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smhideKeyboard(Lc/v;)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;->val$cat:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    iget v0, v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->index:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "veh_cat_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->j(Ljava/lang/String;)V

    return-void
.end method
