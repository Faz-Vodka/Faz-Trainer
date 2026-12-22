.class Lcom/thegwchr/fuzzy/SaveManagerDialog$32;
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

.field final synthetic val$confirmBtn:Landroid/widget/TextView;

.field final synthetic val$currentBackups:Ljava/util/List;

.field final synthetic val$selectAllBtn:Landroid/widget/TextView;

.field final synthetic val$selectHintTv:Landroid/widget/TextView;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$currentBackups:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$selectAllBtn:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$selectHintTv:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$confirmBtn:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$selectedPaths:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$currentBackups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    if-lt v0, v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    iget-object v4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$selectAllBtn:Landroid/widget/TextView;

    if-eqz v3, :cond_1

    const-string v3, "Clear All"

    goto :goto_1

    :cond_1
    const-string v3, "Select All"

    :goto_1
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$selectHintTv:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const-string v1, "Tap backups to select for restore"

    goto :goto_2

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " selected"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$confirmBtn:Landroid/widget/TextView;

    if-lez v0, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Confirm ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_3
    const-string v3, "Confirm"

    :goto_3
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41b00000    # 22.0f

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$confirmBtn:Landroid/widget/TextView;

    const v3, -0xf7f3ee

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$confirmBtn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const v4, -0xa55701

    const v5, -0x813f01

    invoke-static {v3, v4, v5, v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    :cond_4
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$confirmBtn:Landroid/widget/TextView;

    const v2, -0x8d806a

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$confirmBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const v3, -0x19dacab3

    const v4, 0x28ffffff

    const v5, -0x19e9e3d9

    invoke-static {v2, v5, v3, v4, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_4
    return-void
.end method
