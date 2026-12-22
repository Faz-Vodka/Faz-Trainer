.class Lcom/thegwchr/fuzzy/SaveManagerDialog$11;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->show(Lcom/thegwchr/fuzzy/LauncherActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$backupSelectMode:[Z

.field final synthetic val$currentSaves:Ljava/util/List;

.field final synthetic val$df:Ljava/text/SimpleDateFormat;

.field final synthetic val$listContainer:Landroid/widget/LinearLayout;

.field final synthetic val$normalBar:Landroid/widget/LinearLayout;

.field final synthetic val$refreshRef:[Ljava/lang/Runnable;

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;

.field final synthetic val$updateSelectBarRef:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Ljava/util/List;[ZLjava/util/LinkedHashSet;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;Ljava/text/SimpleDateFormat;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$listContainer:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$currentSaves:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$backupSelectMode:[Z

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$normalBar:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p8, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$updateSelectBarRef:[Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$df:Ljava/text/SimpleDateFormat;

    iput-object p10, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$refreshRef:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$currentSaves:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$backupSelectMode:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$backupSelectMode:[Z

    aput-boolean v1, v0, v1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->clear()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$selectBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$normalBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const v4, 0x28ffffff

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0x19e9e3d9

    invoke-static {v3, v6, v4, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "No save files found in this folder."

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v4, "sans-serif-medium"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "Start a new game or switch to a folder containing SGTA5 save files."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x5d5343

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$backupSelectMode:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$updateSelectBarRef:[Ljava/lang/Runnable;

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$currentSaves:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$listContainer:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$df:Ljava/text/SimpleDateFormat;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$backupSelectMode:[Z

    aget-boolean v6, v6, v1

    iget-object v7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$updateSelectBarRef:[Ljava/lang/Runnable;

    aget-object v8, v8, v1

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;->val$refreshRef:[Ljava/lang/Runnable;

    aget-object v9, v9, v1

    invoke-static/range {v3 .. v9}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smbuildSaveCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_3
    return-void
.end method
