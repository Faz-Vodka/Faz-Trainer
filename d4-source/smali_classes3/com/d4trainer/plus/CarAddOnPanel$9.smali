.class Lcom/d4trainer/plus/CarAddOnPanel$9;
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
.field final synthetic val$codeInput:Landroid/widget/EditText;

.field final synthetic val$host:Lc/v;

.field final synthetic val$titleInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$titleInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$codeInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$titleInput:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$9;->val$codeInput:Landroid/widget/EditText;

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smaddCarManual(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method
