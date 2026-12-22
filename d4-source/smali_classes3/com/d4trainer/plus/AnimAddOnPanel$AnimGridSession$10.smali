.class Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildPagerRow()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-static {p1, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->-$$Nest$mrenderPage(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;Z)V

    :cond_0
    return-void
.end method
