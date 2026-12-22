.class Lcom/thegwchr/fuzzy/SaveManagerDialog$36;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->buildBackupCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Landroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$checkBox:Landroid/widget/TextView;

.field final synthetic val$onSelectionChanged:Ljava/lang/Runnable;

.field final synthetic val$pathKey:Ljava/lang/String;

.field final synthetic val$selectedPaths:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;Ljava/lang/String;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$pathKey:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$checkBox:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$box:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$onSelectionChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$pathKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$pathKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$selectedPaths:Ljava/util/LinkedHashSet;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$pathKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$checkBox:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smpaintCheckbox(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$box:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz p1, :cond_1

    const v2, -0x19e3d1b8

    goto :goto_1

    :cond_1
    const v2, -0x19e9e3d9

    :goto_1
    if-eqz p1, :cond_2

    const p1, -0x33a55701    # -5.7320444E7f

    goto :goto_2

    :cond_2
    const p1, 0x28ffffff

    :goto_2
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v1, v2, p1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$onSelectionChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;->val$onSelectionChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_3
    return-void
.end method
