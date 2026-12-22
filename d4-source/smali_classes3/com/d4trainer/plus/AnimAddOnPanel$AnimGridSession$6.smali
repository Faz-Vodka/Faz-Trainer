.class Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;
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

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    iget-object p1, p1, Lc/v;->c:Lf/a;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->getPlaybackMode(Lf/a;)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    rem-int/lit8 p1, p1, 0x3

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->setPlaybackMode(Lf/a;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->modeBtn:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->shortModeChipLabel(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;->this$0:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    iget-object v0, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    sget-object v1, Lcom/d4trainer/plus/AnimAddOnPanel;->PLAYBACK_MODE_LABELS:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method
