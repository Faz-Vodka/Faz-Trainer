.class Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$2;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildSearchBar()Landroid/widget/LinearLayout;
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

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$2;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$2;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-boolean p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->disposed:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$2;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    invoke-virtual {p1, p2}, Lc/v;->u(Z)V

    :cond_0
    return-void
.end method
