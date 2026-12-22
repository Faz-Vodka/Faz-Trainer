.class Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$8;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildActionRow(I)Landroid/widget/LinearLayout;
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

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$8;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$8;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    const-string v0, "anim_manage_list"

    iput-object v0, p1, Lc/v;->h:Ljava/lang/String;

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$8;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V

    return-void
.end method
