.class Lcom/d4trainer/plus/CarAddOnPanel$11;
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
.field final synthetic val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

.field final synthetic val$host:Lc/v;

.field final synthetic val$unloadedCodes:Ljava/util/Set;


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$unloadedCodes:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$car:Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$11;->val$unloadedCodes:Ljava/util/Set;

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smspawnDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V

    return-void
.end method
