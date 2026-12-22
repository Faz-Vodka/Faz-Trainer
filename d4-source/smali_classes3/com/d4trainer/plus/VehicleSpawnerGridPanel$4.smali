.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildInlineSearchBar(Lc/v;Landroid/content/Context;Lg/a;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clearBtn:Landroid/widget/TextView;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$clearBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    const-string p1, ""

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsQuery(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsCurrentPage(I)V

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsSuppressWatcher(Z)V

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$et:Landroid/widget/EditText;

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsSuppressWatcher(Z)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$clearBtn:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smhideKeyboard(Lc/v;)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smrenderCurrentPage(Lc/v;)V

    return-void
.end method
