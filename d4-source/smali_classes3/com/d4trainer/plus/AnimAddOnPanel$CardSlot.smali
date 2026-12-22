.class final Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CardSlot"
.end annotation


# instance fields
.field bound:Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

.field final root:Landroid/widget/LinearLayout;

.field final subTv:Landroid/widget/TextView;

.field final thumb:Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;

.field final titleTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->thumb:Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;

    iput-object p3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->titleTv:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->subTv:Landroid/widget/TextView;

    return-void
.end method
