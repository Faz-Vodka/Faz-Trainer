.class Lcom/d4trainer/plus/CarAddOnPanel$12;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$alreadySaved:Z

.field final synthetic val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;ZLcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$host:Lc/v;

    iput-boolean p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$alreadySaved:Z

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-boolean p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$alreadySaved:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$host:Lc/v;

    const-string v0, "Already in saved list"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v1, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$12;->val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smsaveSingleDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V

    :goto_0
    return-void
.end method
