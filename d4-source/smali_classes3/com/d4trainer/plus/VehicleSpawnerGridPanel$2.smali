.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;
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
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$host:Lc/v;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lc/v;->u(Z)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    :try_start_0
    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$ctx:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1, v1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    return-void
.end method
