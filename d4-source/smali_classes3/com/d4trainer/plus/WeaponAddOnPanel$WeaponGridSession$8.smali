.class Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->buildActionStrip(Landroid/widget/LinearLayout;Lc/v;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->this$0:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    iget-object v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->-$$Nest$mdismissSearchFocus(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;Lc/v;)V

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    const-string v0, "Scanning add-on weapons..."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    new-instance v0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8$1;-><init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession$8;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;)V

    return-void
.end method
