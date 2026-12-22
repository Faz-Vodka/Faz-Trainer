.class final Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AnimGridSession"
.end annotation


# instance fields
.field final allEntries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;",
            ">;"
        }
    .end annotation
.end field

.field clearBtn:Landroid/widget/TextView;

.field final ctx:Landroid/content/Context;

.field final debouncedFilter:Ljava/lang/Runnable;

.field disposed:Z

.field emptyContainer:Landroid/widget/LinearLayout;

.field emptySubTv:Landroid/widget/TextView;

.field emptyTitleTv:Landroid/widget/TextView;

.field final filteredEntries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;",
            ">;"
        }
    .end annotation
.end field

.field gridContainer:Landroid/widget/LinearLayout;

.field final host:Lc/v;

.field manageBtn:Landroid/widget/TextView;

.field modeBtn:Landroid/widget/TextView;

.field nextBtn:Landroid/widget/TextView;

.field page:I

.field pageLabelTv:Landroid/widget/TextView;

.field pagerRow:Landroid/widget/LinearLayout;

.field final pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

.field prevBtn:Landroid/widget/TextView;

.field query:Ljava/lang/String;

.field final rowContainers:[Landroid/widget/LinearLayout;

.field final scrollView:Landroid/widget/ScrollView;

.field searchEt:Landroid/widget/EditText;

.field final slots:[Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

.field totalPages:I


# direct methods
.method static bridge synthetic -$$Nest$mapplyFilterAndRender(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->applyFilterAndRender(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderPage(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->renderPage(Z)V

    return-void
.end method

.method constructor <init>(Lc/v;Landroid/widget/ScrollView;Landroid/content/Context;Lg/a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    const/16 v0, 0xc

    new-array v0, v0, [Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->slots:[Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    const/4 v0, 0x6

    new-array v0, v0, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->rowContainers:[Landroid/widget/LinearLayout;

    const-string v0, ""

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->disposed:Z

    new-instance v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$1;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$1;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->debouncedFilter:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->scrollView:Landroid/widget/ScrollView;

    iput-object p3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    new-instance p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    invoke-direct {p1, p3, p4}, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;-><init>(Landroid/content/Context;Lg/a;)V

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    return-void
.end method

.method private applyFilterAndRender(Z)V
    .locals 5

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_0
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    iget-object v3, v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->searchKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0xc

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    iget v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    iget v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    if-lt v0, v3, :cond_3

    iget v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    :cond_3
    iget v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    if-gez v0, :cond_4

    iput v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    :cond_4
    invoke-direct {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->renderPage(Z)V

    return-void
.end method

.method private bindSlot(Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;)V
    .locals 2

    iput-object p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    if-nez p2, :cond_0

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    :cond_0
    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    iget-boolean v1, p2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->mounted:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const v1, 0x3f1eb852    # 0.62f

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->titleTv:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->displayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->subTv:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->subtitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->subTv:Landroid/widget/TextView;

    iget-boolean v1, p2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->mounted:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->warnColor:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->thumb:Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;

    iget-boolean p2, p2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->mounted:Z

    invoke-virtual {p1, p2}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->setMounted(Z)V

    return-void
.end method

.method private buildActionRow(I)Landroid/widget/LinearLayout;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v3, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    const-string v3, "STOP"

    invoke-static {v3, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    invoke-direct {p0, v3, v5}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v5, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$5;

    invoke-direct {v5, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$5;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f666666    # 0.9f

    invoke-direct {v5, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    iget-object v3, v3, Lc/v;->c:Lf/a;

    invoke-static {v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->getPlaybackMode(Lf/a;)I

    move-result v3

    invoke-static {v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->shortModeChipLabel(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->modeBtn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->modeBtn:Landroid/widget/TextView;

    new-instance v5, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;

    invoke-direct {v5, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$6;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->modeBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "SCAN"

    invoke-static {v3, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v5, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$7;

    invoke-direct {v5, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$7;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "MANAGE"

    const-string v3, "KELOLA"

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ")"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->manageBtn:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->manageBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$8;

    invoke-direct {v2, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$8;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->manageBtn:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3faccccd    # 1.35f

    invoke-direct {v2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildEmptyState()Landroid/widget/LinearLayout;
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const/high16 v3, 0x41480000    # 12.5f

    const/4 v4, 0x2

    invoke-virtual {v0, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    const/high16 v1, 0x41280000    # 10.5f

    invoke-virtual {v0, v4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private buildPagerRow()Landroid/widget/LinearLayout;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v3, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u25c0"

    invoke-direct {p0, v0, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->prevBtn:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->prevBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;

    invoke-direct {v3, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$10;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->prevBtn:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    const/4 v3, 0x2

    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v2, v3, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    invoke-virtual {v3, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u25b6"

    invoke-direct {p0, v2, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->nextBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->nextBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$11;

    invoke-direct {v2, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$11;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->nextBtn:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private buildSearchBar()Landroid/widget/LinearLayout;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->searchBg:I

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v5, v5, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->pillRadiusPx:I

    invoke-static {v2, v3, v4, v5}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smmakeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\ud83d\udd0d"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v3, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v8, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v8, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/EditText;

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v2, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    const-string v6, "Search Add-On Animation..."

    const-string v8, "Cari Add-On Animasi..."

    invoke-static {v6, v8}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    invoke-virtual {v2, v3, v5}, Landroid/widget/EditText;->setTextSize(IF)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {v6, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {v8, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v1, v6, v1, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    const v4, 0x80001

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    const v4, 0x10000003

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v4, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$2;

    invoke-direct {v4, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$2;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v4, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;

    invoke-direct {v4, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$3;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    const-string v2, "\u2715"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {v2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {v5, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {v6, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$4;

    invoke-direct {v2, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$4;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->clearBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createCardSlot()Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardBg:I

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardPressBg:I

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v5, v5, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardRadiusPx:I

    invoke-static {v2, v3, v4, v5, v6}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smmakeCardBg(IIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {v4, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    invoke-direct {v2, v3, v4}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;-><init>(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;)V

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v3, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v6, 0x41380000    # 11.5f

    const/4 v7, 0x2

    invoke-virtual {v5, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v6, "sans-serif-medium"

    invoke-static {v6, v4}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v8, 0x41180000    # 9.5f

    invoke-virtual {v6, v7, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v7, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v7, v7, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v7, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v7, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v3, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    invoke-direct {v1, v0, v2, v5, v6}, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;-><init>(Landroid/widget/LinearLayout;Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    new-instance v2, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;

    invoke-direct {v2, p0, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession$9;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private makeToolbarPill(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v1, "sans-serif-medium"

    invoke-static {v1, p1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    if-eqz p2, :cond_0

    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accentFg:I

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    if-eqz p2, :cond_1

    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accentSoftBg:I

    goto :goto_1

    :cond_1
    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardBg:I

    :goto_1
    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget p2, p2, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accentBorder:I

    goto :goto_2

    :cond_2
    iget-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget p2, p2, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    :goto_2
    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardPressBg:I

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->pillRadiusPx:I

    invoke-static {p1, v1, p2, v2, v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smmakeCardBg(IIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 p2, 0x40d00000    # 6.5f

    invoke-static {p1, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    iget-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private rebuildEntryList(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const-string v5, "|"

    const/4 v6, 0x0

    if-eqz v1, :cond_3

    move v7, v6

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    if-nez v8, :cond_0

    goto :goto_2

    :cond_0
    iget-object v9, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_2

    :cond_1
    iget-object v9, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    if-eqz v9, :cond_2

    iget-object v9, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    iget-object v9, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Add-On \u2022 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v14, v9

    goto :goto_1

    :cond_2
    iget-object v9, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    move-object v14, v9

    :goto_1
    iget-object v9, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    new-instance v10, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    iget-object v11, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->displayName:Ljava/lang/String;

    iget-object v12, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    iget-object v13, v8, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    const/4 v15, 0x1

    invoke-direct/range {v10 .. v15}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    const-string v1, " \u2022 "

    if-eqz v3, :cond_7

    move v7, v6

    :goto_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    if-eqz v8, :cond_6

    array-length v9, v8

    const/4 v10, 0x3

    if-ge v9, v10, :cond_4

    goto :goto_4

    :cond_4
    const/4 v9, 0x1

    aget-object v10, v8, v9

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    aget-object v12, v8, v11

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_4

    :cond_5
    const-string v10, "Saved"

    const-string v12, "Tersimpan"

    invoke-static {v10, v12}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aget-object v12, v8, v9

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    iget-object v10, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    new-instance v12, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    aget-object v13, v8, v6

    aget-object v14, v8, v9

    aget-object v15, v8, v11

    const/16 v17, 0x1

    invoke-direct/range {v12 .. v17}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_7
    if-eqz v2, :cond_b

    nop

    :goto_5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v6, v3, :cond_b

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    if-nez v3, :cond_8

    goto/16 :goto_7

    :cond_8
    iget-object v7, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    goto :goto_7

    :cond_9
    const-string v7, "Not Mounted"

    const-string v8, "Belum Mount"

    invoke-static {v7, v8}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    if-eqz v8, :cond_a

    iget-object v8, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    iget-object v8, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_6

    :cond_a
    const-string v8, ""

    :goto_6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iget-object v7, v0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->allEntries:Ljava/util/ArrayList;

    new-instance v8, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    iget-object v9, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->displayName:Ljava/lang/String;

    iget-object v10, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    iget-object v11, v3, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    const/4 v13, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_5

    :cond_b
    return-void
.end method

.method private renderPage(Z)V
    .locals 12

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnScanner;->hasScannedOnce()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnScanner;->isScanning()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v1, "Scanning add-on animations..."

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    const-string v1, "Checking mods/ and custom animation DLC packs."

    const-string v3, "Memeriksa mods/ dan DLC animasi kustom."

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_7

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v1, "No matching Add-On Animations"

    const-string v3, "Tidak ada Add-On Animasi yang cocok"

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    const-string v1, "Try a different search term."

    const-string v3, "Coba kata kunci pencarian lain."

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_7

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v1, "No Add-On Animations Installed"

    const-string v3, "Belum Ada Add-On Animasi"

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptySubTv:Landroid/widget/TextView;

    const-string v1, "Install an animation add-on (.ycd DLC pack) into mods/ and tap SCAN, or add manually via MANAGE."

    const-string v3, "Pasang mod add-on animasi (.ycd DLC pack) di mods/ lalu tekan SCAN, atau tambah manual di KELOLA."

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_7

    :cond_2
    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->emptyContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    mul-int/lit8 v3, v3, 0xc

    move v4, v2

    :goto_0
    const/4 v5, 0x6

    const/4 v6, 0x1

    if-ge v4, v5, :cond_8

    mul-int/lit8 v5, v4, 0x2

    add-int v7, v3, v5

    add-int/lit8 v8, v7, 0x1

    if-ge v7, v0, :cond_3

    move v9, v6

    goto :goto_1

    :cond_3
    move v9, v2

    :goto_1
    if-ge v8, v0, :cond_4

    goto :goto_2

    :cond_4
    move v6, v2

    :goto_2
    iget-object v10, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->rowContainers:[Landroid/widget/LinearLayout;

    aget-object v10, v10, v4

    if-eqz v9, :cond_5

    move v11, v2

    goto :goto_3

    :cond_5
    move v11, v1

    :goto_3
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v10, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->slots:[Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    aget-object v10, v10, v5

    const/4 v11, 0x0

    if-eqz v9, :cond_6

    iget-object v9, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    goto :goto_4

    :cond_6
    move-object v7, v11

    :goto_4
    invoke-direct {p0, v10, v7}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->bindSlot(Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;)V

    iget-object v7, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->slots:[Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    add-int/lit8 v5, v5, 0x1

    aget-object v5, v7, v5

    if-eqz v6, :cond_7

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;

    :cond_7
    invoke-direct {p0, v5, v11}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->bindSlot(Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_8
    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pagerRow:Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    if-le v3, v6, :cond_9

    move v1, v2

    :cond_9
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->pageLabelTv:Landroid/widget/TextView;

    iget v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    add-int/2addr v1, v6

    iget v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " / "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->prevBtn:Landroid/widget/TextView;

    iget v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3ec28f5c    # 0.38f

    if-lez v1, :cond_a

    move v1, v3

    goto :goto_5

    :cond_a
    move v1, v4

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->nextBtn:Landroid/widget/TextView;

    iget v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    add-int/2addr v1, v6

    iget v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    if-ge v1, v5, :cond_b

    goto :goto_6

    :cond_b
    move v3, v4

    :goto_6
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    :goto_7
    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->scrollView:Landroid/widget/ScrollView;

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    :cond_c
    invoke-virtual {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->syncFooterChrome()V

    return-void
.end method


# virtual methods
.method buildInto(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p2, p3, p4}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->rebuildEntryList(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V

    invoke-direct {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildSearchBar()Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildActionRow(I)Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 v0, -0x2

    invoke-direct {p2, p4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-static {p2, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, p4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v2, :cond_0

    iput p2, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :cond_0
    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->rowContainers:[Landroid/widget/LinearLayout;

    aput-object v3, v5, v2

    invoke-direct {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->createCardSlot()Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    move-result-object v5

    invoke-direct {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->createCardSlot()Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    move-result-object v6

    iget-object v7, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->slots:[Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    mul-int/lit8 v8, v2, 0x2

    aput-object v5, v7, v8

    iget-object v7, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->slots:[Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;

    add-int/2addr v8, p3

    aput-object v6, v7, v8

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v1, v0, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    div-int/lit8 v9, p2, 0x2

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v1, v0, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    sub-int v8, p2, v9

    iput v8, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v5, v5, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, v6, Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildEmptyState()Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildPagerRow()Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->applyFilterAndRender(Z)V

    return-void
.end method

.method dispose()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->disposed:Z

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->debouncedFilter:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method isBoundTo(Lc/v;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->disposed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->gridContainer:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method syncFooterChrome()V
    .locals 6

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "animations"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    iget v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->page:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->totalPages:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " \u2022 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->host:Lc/v;

    const-string v2, "Tap an Add-On Animation to play immediately."

    const-string v3, "Ketuk Add-On Animasi untuk langsung memutarnya."

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smupdateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method updateDataInPlace(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->rebuildEntryList(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->manageBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->manageBtn:Landroid/widget/TextView;

    const-string p2, "MANAGE"

    const-string v0, "KELOLA"

    invoke-static {p2, v0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " ("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->applyFilterAndRender(Z)V

    return-void
.end method
