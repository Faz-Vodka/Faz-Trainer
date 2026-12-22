.class final Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AddOnGridSession"
.end annotation


# instance fields
.field final allEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;",
            ">;"
        }
    .end annotation
.end field

.field clearBtn:Landroid/widget/TextView;

.field final ctx:Landroid/content/Context;

.field currentPage:I

.field currentQuery:Ljava/lang/String;

.field disposed:Z

.field emptySubTv:Landroid/widget/TextView;

.field emptyTitleTv:Landroid/widget/TextView;

.field emptyWrap:Landroid/widget/LinearLayout;

.field final filterRunnable:Ljava/lang/Runnable;

.field final filteredEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;",
            ">;"
        }
    .end annotation
.end field

.field final gridGapPx:I

.field final gridRows:[Landroid/widget/LinearLayout;

.field final hostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lc/v;",
            ">;"
        }
    .end annotation
.end field

.field manageLabelTv:Landroid/widget/TextView;

.field pagerInfoTv:Landroid/widget/TextView;

.field pagerLabelTv:Landroid/widget/TextView;

.field pagerNextBtn:Landroid/widget/TextView;

.field pagerPrevBtn:Landroid/widget/TextView;

.field pagerWrap:Landroid/widget/LinearLayout;

.field final pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

.field searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

.field searchEt:Landroid/widget/EditText;

.field searchIcon:Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;

.field searchWrap:Landroid/widget/LinearLayout;

.field final slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

.field final svRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ScrollView;",
            ">;"
        }
    .end annotation
.end field

.field totalPages:I

.field unloadedCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mapplySearchBoxBg(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applySearchBoxBg(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbindCurrentPage(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->bindCurrentPage(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissSearchFocus(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->dismissSearchFocus(Lc/v;)V

    return-void
.end method

.method constructor <init>(Lc/v;Landroid/widget/ScrollView;Landroid/content/Context;Lg/a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->unloadedCodes:Ljava/util/Set;

    const/4 v0, 0x6

    new-array v0, v0, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridRows:[Landroid/widget/LinearLayout;

    const/16 v0, 0xc

    new-array v0, v0, [Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    const-string v0, ""

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->disposed:Z

    new-instance v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$1;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$1;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filterRunnable:Ljava/lang/Runnable;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->hostRef:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->svRef:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    new-instance p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    invoke-direct {p1, p3, p4}, Lcom/d4trainer/plus/CarAddOnPanel$Palette;-><init>(Landroid/content/Context;Lg/a;)V

    iput-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p3, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridGapPx:I

    return-void
.end method

.method private applySearchBoxBg(Z)V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->searchBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchBgDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    if-eqz p1, :cond_2

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    goto :goto_0

    :cond_2
    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchIcon:Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchIcon:Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    :goto_1
    invoke-virtual {v0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;->setTintColor(I)V

    :cond_4
    return-void
.end method

.method private bindCurrentPage(Z)V
    .locals 13

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-nez v0, :cond_4

    move p1, v3

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridRows:[Landroid/widget/LinearLayout;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridRows:[Landroid/widget/LinearLayout;

    aget-object v0, v0, p1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_1
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v0, v0, p1

    iput-object v1, v0, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->hasScannedOnce()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->isScanning()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v0, "Scanning add-on cars..."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    const-string v0, "Inspecting active mods & dlcpacks folders."

    const-string v1, "Memeriksa folder mods & dlcpacks yang aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v0, "No matching Add-On Vehicles"

    const-string v1, "Tidak ada Add-On Vehicle yang cocok"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v0, "No Add-On Vehicles Installed"

    const-string v1, "Belum Ada Add-On Vehicle"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    const-string v0, "No add-on cars detected automatically. Install vehicle mods or use Manage Car List."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->syncFooterChrome()V

    return-void

    :cond_4
    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    mul-int/lit8 v4, v4, 0xc

    add-int/lit8 v5, v4, 0xc

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int v6, v5, v4

    nop

    move v7, v3

    :goto_3
    const/4 v8, 0x6

    if-ge v7, v8, :cond_9

    mul-int/lit8 v8, v7, 0x2

    add-int/lit8 v9, v8, 0x1

    if-lt v8, v6, :cond_5

    iget-object v10, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridRows:[Landroid/widget/LinearLayout;

    aget-object v10, v10, v7

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v10, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v10, v8

    iput-object v1, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    iget-object v8, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v8, v9

    iput-object v1, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    goto/16 :goto_4

    :cond_5
    iget-object v10, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridRows:[Landroid/widget/LinearLayout;

    aget-object v10, v10, v7

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v10, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v10, v10, v8

    iget-object v11, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    add-int v12, v4, v8

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    invoke-direct {p0, v10, v11}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->bindSlot(Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;)V

    iget-object v10, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v10, v10, v8

    iget-object v10, v10, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout$LayoutParams;

    if-ge v9, v6, :cond_7

    if-eqz v10, :cond_6

    iget v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget v12, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridGapPx:I

    if-eq v11, v12, :cond_6

    iget v11, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridGapPx:I

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v11, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v11, v8

    iget-object v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    iget-object v8, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v8, v9

    iget-object v10, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    add-int/2addr v9, v4

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    invoke-direct {p0, v8, v9}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->bindSlot(Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;)V

    goto :goto_4

    :cond_7
    if-eqz v10, :cond_8

    iget v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eqz v11, :cond_8

    iput v3, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v11, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v11, v8

    iget-object v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    iget-object v8, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v8, v9

    iput-object v1, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    iget-object v8, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v8, v9

    iget-object v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v8, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v8, v9

    iget-object v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object v8, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aget-object v8, v8, v9

    iget-object v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_9
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    const/4 v6, 0x1

    if-le v1, v6, :cond_e

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    add-int/2addr v4, v6

    const-string v2, "cars"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "\u2013"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    add-int/2addr v1, v6

    iget v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    if-lez v0, :cond_a

    move v0, v6

    goto :goto_5

    :cond_a
    move v0, v3

    :goto_5
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    add-int/2addr v1, v6

    iget v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    if-ge v1, v2, :cond_b

    goto :goto_6

    :cond_b
    move v6, v3

    :goto_6
    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerPrevBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerPrevBtn:Landroid/widget/TextView;

    const/16 v2, 0x60

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    goto :goto_7

    :cond_c
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-static {v0, v2}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    :goto_7
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerNextBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerNextBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    if-eqz v6, :cond_d

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    goto :goto_8

    :cond_d
    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-static {v1, v2}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v1

    :goto_8
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_9

    :cond_e
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_9
    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->svRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    if-eqz p1, :cond_f

    invoke-virtual {p1, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    :cond_f
    invoke-virtual {p0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->syncFooterChrome()V

    return-void
.end method

.method private bindSlot(Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;)V
    .locals 2

    iput-object p2, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->bound:Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->titleTv:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->displayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->subTv:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->subtitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->subTv:Landroid/widget/TextView;

    iget-boolean v1, p2, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->unmounted:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->warnMuted:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;->thumb:Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;

    iget v0, p2, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->vehicleType:I

    iget-boolean p2, p2, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->unmounted:Z

    invoke-virtual {p1, v0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->bind(IZ)V

    return-void
.end method

.method private buildActionStrip(Landroid/widget/LinearLayout;Lc/v;II)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p4

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v5, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v6, 0x42080000    # 34.0f

    invoke-static {v5, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v6, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v7, v6, v4, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v10, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentSoftBg:I

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v11, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v12, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v13, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v14, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v15, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    invoke-static/range {v10 .. v15}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smmakeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;

    iget-object v10, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    iget-object v11, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v11, v11, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    invoke-direct {v9, v10, v4, v11}, Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;-><init>(Landroid/content/Context;II)V

    iget-object v10, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v10, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v12, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v12, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v9, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    const-string v11, "Manage Car List"

    const-string v12, "Kelola Daftar Mobil"

    invoke-static {v11, v12}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move/from16 v12, p3

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ")"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    iget-object v11, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v11, v11, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentFg:I

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v11

    const v12, 0x41333333    # 11.2f

    mul-float/2addr v11, v12

    const/4 v13, 0x1

    invoke-virtual {v9, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v4}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$7;

    invoke-direct {v9, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$7;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v9, v4, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v2, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v7, v6, v4, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v14, v6, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v15, v6, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget-object v8, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v9, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    move/from16 p3, v12

    iget-object v12, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v12, v12, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    move/from16 v16, v6

    move/from16 v17, v8

    move/from16 v18, v9

    move/from16 v19, v12

    invoke-static/range {v14 .. v19}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smmakeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;

    iget-object v8, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v9, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-direct {v6, v8, v13, v9}, Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;-><init>(Landroid/content/Context;II)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v9, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "Rescan"

    const-string v9, "Pindai Ulang"

    invoke-static {v8, v9}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v8, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v8, v8, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    nop

    invoke-static {v1}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v8

    mul-float v8, v8, p3

    invoke-virtual {v6, v13, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v11, v4}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;

    invoke-direct {v4, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$8;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v1, p1

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildEmptyState(Landroid/widget/LinearLayout;I)V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardRadiusPx:I

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    invoke-direct {v0, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;-><init>(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;)V

    invoke-virtual {v0, v1, v1}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->bind(IZ)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x42600000    # 56.0f

    invoke-static {v4, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v5, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyTitleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    const v3, 0x41333333    # 11.2f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptySubTv:Landroid/widget/TextView;

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->emptyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildPaginationBar(Landroid/widget/LinearLayout;Lc/v;)V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-static {v5, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v0, v2, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->searchBg:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    invoke-virtual {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    const/4 v5, 0x2

    invoke-direct {v0, v2, v5, v4}, Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;-><init>(Landroid/content/Context;II)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v2

    const v3, 0x41333333    # 11.2f

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerInfoTv:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    const-string v3, "\u2039"

    invoke-direct {p0, v3, v0, v2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->makePagerArrowBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerPrevBtn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerPrevBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$10;

    invoke-direct {v4, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$10;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerPrevBtn:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    const-string v4, "sans-serif-medium"

    invoke-static {v4, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMinWidth(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerLabelTv:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u203a"

    invoke-direct {p0, v1, v0, v2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->makePagerArrowBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerNextBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerNextBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$11;

    invoke-direct {v3, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$11;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerNextBtn:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pagerWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildRecycledGrid(Landroid/widget/LinearLayout;Lc/v;I)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-static/range {p2 .. p2}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v2

    iget-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v4, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-static {v6, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {v6, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iget-object v7, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v8, 0x42000000    # 32.0f

    invoke-static {v7, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v8, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/4 v11, 0x6

    if-ge v10, v11, :cond_2

    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/16 v12, 0x8

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v12, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->gridRows:[Landroid/widget/LinearLayout;

    aput-object v11, v12, v10

    move v12, v9

    :goto_1
    const/4 v13, 0x2

    if-ge v12, v13, :cond_1

    mul-int/lit8 v13, v10, 0x2

    add-int/2addr v13, v12

    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-virtual {v14, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v9, v9, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget-object v15, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v15, v15, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    move/from16 v22, v2

    iget-object v2, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    move/from16 v18, v2

    iget-object v2, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    move/from16 v19, v2

    iget-object v2, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardRadiusPx:I

    move/from16 v20, v2

    iget-object v2, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    move/from16 v21, v2

    move/from16 v16, v9

    move/from16 v17, v15

    invoke-static/range {v16 .. v21}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smmakeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;

    iget-object v9, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    iget-object v15, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    invoke-direct {v2, v9, v15}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;-><init>(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v8, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v14, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v9, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v15, Landroid/widget/TextView;

    move/from16 v17, v3

    iget-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v15, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, v22

    move/from16 v18, v4

    const/4 v4, 0x1

    invoke-virtual {v15, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v3, "sans-serif"

    move/from16 v19, v5

    invoke-static {v3, v4}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v4, 0x0

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v5, 0x4

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v5, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v5, v5, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const v5, 0x41333333    # 11.2f

    mul-float v5, v5, v22

    move/from16 v21, v6

    const/4 v6, 0x1

    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v3, 0x4

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v6, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v5, 0x40200000    # 2.5f

    invoke-static {v6, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v9, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    move/from16 v16, v7

    const/4 v6, -0x2

    const/4 v7, 0x0

    invoke-direct {v3, v7, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    invoke-direct {v3, v14, v2, v15, v4}, Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;-><init>(Landroid/widget/LinearLayout;Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;

    move-object/from16 v4, p2

    invoke-direct {v2, v0, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$9;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;Lc/v;)V

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->slots:[Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;

    aput-object v3, v2, v13

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, 0x0

    invoke-direct {v2, v7, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v12, :cond_0

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_0
    invoke-virtual {v11, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    move v9, v7

    move/from16 v7, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move/from16 v5, v19

    move/from16 v6, v21

    move/from16 v2, v22

    goto/16 :goto_1

    :cond_1
    move/from16 v22, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move/from16 v19, v5

    move/from16 v21, v6

    move/from16 v16, v7

    move v7, v9

    move-object/from16 v4, p2

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v2, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v3, p1

    invoke-virtual {v3, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    move/from16 v7, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move/from16 v5, v19

    move/from16 v6, v21

    move/from16 v2, v22

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method private buildSearchBar(Landroid/widget/LinearLayout;Lc/v;I)V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v0, v1, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x42180000    # 38.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-direct {p0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applySearchBoxBg(Z)V

    new-instance v0, Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-direct {v0, v2, v3}, Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchIcon:Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchIcon:Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p2}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v0

    new-instance v2, Landroid/widget/EditText;

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const v5, 0x80001

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const v5, 0x10000003

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setImeOptions(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const-string v5, "Search Add-On Vehicle..."

    const-string v6, "Cari Add-On Vehicle..."

    invoke-static {v5, v6}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v5, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v5, v5, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v5, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v5, v5, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v0, v5

    invoke-virtual {v2, v3, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    const-string v2, "sans-serif"

    invoke-static {v2, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;

    invoke-direct {v2, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$2;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$3;

    invoke-direct {v2, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$3;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$4;

    invoke-direct {v2, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$4;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$5;

    invoke-direct {v2, p0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$5;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    const-string v1, "\u2715"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-static {v0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;

    invoke-direct {v2, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession$6;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;Lc/v;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->clearBtn:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private dismissSearchFocus(Lc/v;)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    iget-object v0, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->searchEt:Landroid/widget/EditText;

    invoke-static {v0, v1}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applySearchBoxBg(Z)V

    invoke-virtual {p1, v0}, Lc/v;->u(Z)V

    return-void
.end method

.method private makePagerArrowBtn(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 7

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v2, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v3, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p1, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v6, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smmakeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private rebuildEntryList(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    if-eqz p4, :cond_0

    move-object/from16 v3, p4

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    :goto_0
    iput-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->unloadedCodes:Ljava/util/Set;

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v4, 0x1

    if-eqz p3, :cond_2

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    if-eqz v6, :cond_1

    array-length v7, v6

    const/4 v8, 0x2

    if-lt v7, v8, :cond_1

    aget-object v7, v6, v4

    if-eqz v7, :cond_1

    aget-object v7, v6, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v3, v7}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v3, v7, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    goto :goto_1

    :cond_2
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    const-string v6, ""

    const-string v7, " "

    const/4 v8, 0x0

    if-eqz v1, :cond_5

    move v9, v8

    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_5

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v11, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Ljava/lang/String;

    if-eqz v11, :cond_3

    aget-object v12, v11, v8

    if-eqz v12, :cond_3

    aget-object v12, v11, v8

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_3

    aget-object v11, v11, v8

    goto :goto_3

    :cond_3
    iget-object v11, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    :goto_3
    move-object v12, v11

    iget-object v11, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    iget-object v13, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-static {v11, v13}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smformatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iget-object v11, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    iget-object v13, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    if-eqz v13, :cond_4

    iget-object v13, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object v13, v6

    :goto_4
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    iget-object v11, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    iget-object v13, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    invoke-static {v11, v12, v13}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smclassifyVehicleType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v16

    iget-object v11, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    move-object v13, v11

    new-instance v11, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    move-object/from16 v17, v13

    iget-object v13, v10, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v19, v18

    move-object/from16 v18, v10

    move-object/from16 v10, v19

    invoke-direct/range {v11 .. v18}, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    :cond_5
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v9, " \u2022 "

    if-eqz v3, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v11, v3, v8

    aget-object v12, v3, v4

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_5

    :cond_6
    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v3, "Saved Add-On"

    const-string v10, "Add-On Tersimpan"

    invoke-static {v3, v10}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, " saved custom"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v11, v6}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smclassifyVehicleType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v15

    iget-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    new-instance v10, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v10 .. v17}, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_7
    if-eqz v2, :cond_a

    nop

    :goto_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v8, v1, :cond_a

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v3, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_8

    :cond_8
    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v3, "Not Mounted"

    const-string v4, "Belum Ter-mount"

    invoke-static {v3, v4}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iget-object v3, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    iget-object v4, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    iget-object v10, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    if-eqz v10, :cond_9

    iget-object v10, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    goto :goto_7

    :cond_9
    move-object v10, v6

    :goto_7
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    iget-object v3, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    iget-object v4, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    iget-object v10, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->sourcePack:Ljava/lang/String;

    invoke-static {v3, v4, v10}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smclassifyVehicleType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v15

    iget-object v3, v0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    new-instance v10, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    iget-object v11, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    iget-object v12, v1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    const/16 v16, 0x1

    move-object/from16 v17, v1

    invoke-direct/range {v10 .. v17}, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_8
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_6

    :cond_a
    return-void
.end method


# virtual methods
.method applyFilterAndBind(Z)V
    .locals 5

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_1
    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    iget-object v3, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->allEntries:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;

    iget-object v4, v3, Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;->searchBlob:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0xc

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    if-nez p1, :cond_5

    iget p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    if-lt p1, v0, :cond_6

    :cond_5
    iput v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    :cond_6
    invoke-direct {p0, v2}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->bindCurrentPage(Z)V

    return-void
.end method

.method buildInto(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->hostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/v;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildSearchBar(Landroid/widget/LinearLayout;Lc/v;I)V

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildActionStrip(Landroid/widget/LinearLayout;Lc/v;II)V

    invoke-direct {p0, p1, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildRecycledGrid(Landroid/widget/LinearLayout;Lc/v;I)V

    invoke-direct {p0, p1, v1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildEmptyState(Landroid/widget/LinearLayout;I)V

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, p1, v0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildPaginationBar(Landroid/widget/LinearLayout;Lc/v;)V

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->rebuildEntryList(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V

    invoke-virtual {p0, v5}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applyFilterAndBind(Z)V

    return-void
.end method

.method dispose()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->disposed:Z

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filterRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method isBoundTo(Lc/v;)Z
    .locals 3

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->disposed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->hostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/v;

    iget-object v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->svRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    if-ne v0, p1, :cond_1

    if-eqz v2, :cond_1

    iget-object p1, p1, Lc/v;->B:Landroid/widget/ScrollView;

    if-ne v2, p1, :cond_1

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getChildCount()I

    move-result p1

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v1
.end method

.method syncFooterChrome()V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->hostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/v;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->currentPage:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->totalPages:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " / "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->filteredEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "cars"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v2, "Tap a car to spawn using Spawn Settings."

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smupdateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method updateDataInPlace(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->manageLabelTv:Landroid/widget/TextView;

    const-string v1, "Manage Car List"

    const-string v2, "Kelola Daftar Mobil"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->rebuildEntryList(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->applyFilterAndBind(Z)V

    return-void
.end method
