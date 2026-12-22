.class public final Lcom/d4trainer/spawner/AddOnCarAction;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final a:I

.field public final b:Lc/v;

.field public final c:Ljava/lang/String;

.field public final d:I

.field public final e:Landroid/widget/EditText;

.field public final f:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(ILc/v;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->a:I

    iput-object p2, p0, Lcom/d4trainer/spawner/AddOnCarAction;->b:Lc/v;

    iput-object p3, p0, Lcom/d4trainer/spawner/AddOnCarAction;->c:Ljava/lang/String;

    iput p4, p0, Lcom/d4trainer/spawner/AddOnCarAction;->d:I

    return-void
.end method

.method public constructor <init>(Lc/v;Landroid/widget/EditText;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/d4trainer/spawner/AddOnCarAction;->a:I

    iput-object p1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->b:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/spawner/AddOnCarAction;->e:Landroid/widget/EditText;

    return-void
.end method

.method public constructor <init>(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcom/d4trainer/spawner/AddOnCarAction;->a:I

    iput-object p1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->b:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/spawner/AddOnCarAction;->e:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/spawner/AddOnCarAction;->f:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/spawner/AddOnCarAction;->b:Lc/v;

    iget v1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->a:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->e:Landroid/widget/EditText;

    invoke-static {v0, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->focusInput(Lc/v;Landroid/widget/EditText;)V

    return-void

    :cond_0
    invoke-virtual {v0}, Lc/v;->o()V

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/v;->j(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/DualVehicleCatalog;->spawnAddOn(Lc/v;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->e:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/d4trainer/spawner/AddOnCarAction;->f:Landroid/widget/EditText;

    invoke-static {v0, v1, v2}, Lcom/d4trainer/spawner/AddOnCarPanel;->addCar(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void

    :cond_3
    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    iget v1, p0, Lcom/d4trainer/spawner/AddOnCarAction;->d:I

    invoke-static {v0, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->deleteCar(Lc/v;I)V

    :cond_4
    return-void
.end method
