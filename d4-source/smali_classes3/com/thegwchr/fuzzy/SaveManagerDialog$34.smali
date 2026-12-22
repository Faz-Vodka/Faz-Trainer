.class Lcom/thegwchr/fuzzy/SaveManagerDialog$34;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->showRestoreDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$currentBackups:Ljava/util/List;

.field final synthetic val$df:Ljava/text/SimpleDateFormat;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$list:Landroid/widget/LinearLayout;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$rebuildListRef:[Ljava/lang/Runnable;

.field final synthetic val$selectBar:Landroid/widget/LinearLayout;

.field final synthetic val$selectBtn:Landroid/widget/TextView;

.field final synthetic val$selectMode:[Z

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;

.field final synthetic val$updateSelectBarRef:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Ljava/util/List;[ZLjava/util/LinkedHashSet;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;Ljava/text/SimpleDateFormat;Landroid/app/Dialog;[Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$list:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$currentBackups:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectMode:[Z

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectBar:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectBtn:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p8, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$updateSelectBarRef:[Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$df:Ljava/text/SimpleDateFormat;

    iput-object p10, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$dlg:Landroid/app/Dialog;

    iput-object p11, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$rebuildListRef:[Ljava/lang/Runnable;

    iput-object p12, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$currentBackups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectMode:[Z

    aput-boolean v2, v0, v2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->clear()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const v5, 0x28ffffff

    const/high16 v6, 0x41600000    # 14.0f

    const v7, -0x19e9e3d9

    invoke-static {v4, v7, v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "No backups available in this save folder."

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0xa0806

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41680000    # 14.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "Use Backup Now in Save Manager to select saves, or Start New Game to archive them automatically."

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x5d5343

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectBtn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectMode:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectMode:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$updateSelectBarRef:[Ljava/lang/Runnable;

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$currentBackups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$list:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$df:Ljava/text/SimpleDateFormat;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectMode:[Z

    aget-boolean v6, v6, v2

    iget-object v7, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$updateSelectBarRef:[Ljava/lang/Runnable;

    aget-object v8, v8, v2

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$dlg:Landroid/app/Dialog;

    iget-object v10, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$rebuildListRef:[Ljava/lang/Runnable;

    aget-object v10, v10, v2

    iget-object v11, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;->val$onRefresh:Ljava/lang/Runnable;

    invoke-static/range {v3 .. v11}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smbuildBackupCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Landroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    :cond_3
    return-void
.end method
